import 'dart:async';

import 'package:app/config/di.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/compare/widgets/compare_actions.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:app/ui/promotions/bloc/promotions_cubit.dart';
import 'package:app/ui/promotions/widgets/promotion_circles.dart';
import 'package:app/ui/search/bloc/search_bloc.dart';
import 'package:app/ui/search/widgets/active_filter_chips.dart';
import 'package:app/ui/search/widgets/car_card.dart';
import 'package:app/ui/search/widgets/car_card_skeleton.dart';
import 'package:app/ui/search/widgets/filter_sheet.dart';
import 'package:app/ui/search/widgets/sort_menu.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:app/ui/watchlist/widgets/watch_actions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Creates the bloc; the view below only reads it.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        SearchBloc(getIt<CarRepository>())..add(const SearchRequested()),
    child: const _SearchView(),
  );
}

class _SearchView extends StatelessWidget {
  const _SearchView();

  Future<void> _openFilters(BuildContext context) async {
    final bloc = context.read<SearchBloc>(); // read before the await
    final result = await showFilterSheet(context, bloc.state.filter);
    if (result != null) bloc.add(SearchFilterChanged(result));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      // Refresh failed while a list is on screen: keep the list, show
      // a SnackBar instead of the full-screen error.
      child: BlocListener<SearchBloc, SearchState>(
        listenWhen: (prev, curr) =>
            prev.status != curr.status &&
            curr.status == SearchStatus.failure &&
            curr.cars.isNotEmpty,
        listener: (context, _) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.connectionFailed)),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: SearchBar(
                hintText: context.l10n.searchHint,
                leading: const Icon(Icons.search_rounded),
                onChanged: (q) =>
                    context.read<SearchBloc>().add(SearchQueryChanged(q)),
              ),
            ),
            ActiveFilterChips(onOpenFilters: () => _openFilters(context)),
            const _Header(),
            const Divider(height: 1),
            const Expanded(child: _Results()),
          ],
        ),
      ),
    ),
  );
}

class _Results extends StatelessWidget {
  const _Results();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<SearchBloc>().state;
    final bloc = context.read<SearchBloc>();

    // While there are cars on screen we always show the list: during
    // pull-to-refresh and after a failed refresh.
    if (state.cars.isNotEmpty) return _List(state: state);

    return switch (state.status) {
      SearchStatus.initial || SearchStatus.loading => ListView.separated(
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: 4,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (_, i) => i == 0
            ? const PromotionCircles()
            : const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: CarCardSkeleton(),
              ),
      ),
      SearchStatus.failure => StateView(
        icon: Icons.cloud_off_rounded,
        message: l10n.connectionFailed,
        actionLabel: l10n.retry,
        onAction: () => bloc.add(const SearchRequested()),
      ),
      SearchStatus.success => StateView(
        icon: Icons.search_off_rounded,
        message: l10n.noResults,
        actionLabel: state.filter.activeCount > 0 ? l10n.resetFilters : null,
        // Query and sort are kept by the bloc, only the filters are cleared.
        onAction: () => bloc.add(const SearchFilterChanged(SearchFilter())),
      ),
    };
  }
}

class _List extends StatelessWidget {
  const _List({required this.state});
  final SearchState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<SearchBloc>();
    final compare = context.watch<CompareCubit>().state;
    final watchlist = context.watch<WatchlistCubit>().state;

    // ≥ 600 dp: two columns (the shell switches to a NavigationRail too).
    final columns = MediaQuery.sizeOf(context).width >= 600 ? 2 : 1;
    final rowCount = (state.cars.length / columns).ceil();

    Widget card(Car car) => CarCard(
          car: car,
          onTap: () => context.push(Routes.carDetails(car.id)),
          isInCompare: compare.contains(car.id),
          onCompareToggle: () => toggleCompare(context, car),
          isWatched: watchlist.isWatched(car.id),
          // A sold car can't get cheaper: no new alert for it.
          onWatchToggle: car.isSold && !watchlist.isWatched(car.id)
              ? null
              : () => toggleWatch(context, car),
        );

    return RefreshIndicator(
      onRefresh: () async {
        unawaited(context.read<PromotionsCubit>().load());
        bloc.add(const SearchRequested());
        await bloc.stream.firstWhere((s) => s.status != SearchStatus.loading);
      },
      child: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 500 &&
              state.status == SearchStatus.success &&
              state.hasMore &&
              !state.isLoadingMore &&
              !state.loadMoreFailed) {
            bloc.add(const SearchNextPageRequested());
          }
          return false;
        },
        child: ListView.separated(
          padding: const EdgeInsets.only(bottom: 16),
          itemCount: rowCount + 2, // promotions + footer
          separatorBuilder: (_, _) => const SizedBox(height: 16),
          itemBuilder: (context, i) {
            if (i == 0) return const PromotionCircles();
            if (i == rowCount + 1) return _Footer(state: state);
            final row = i - 1;
            final cars = state.cars.skip(row * columns).take(columns).toList();
            // A row of cards instead of a GridView: cards keep their natural
            // height, so large text never gets clipped.
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: [
                    for (var c = 0; c < columns; c++)
                      Expanded(
                        child: c < cars.length
                            ? card(cars[c])
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// «128 Fahrzeuge» on the left, sort button on the right. Stays on top
/// while the list scrolls.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = context.watch<SearchBloc>().state;
    // While a new result loads the old number would be wrong.
    final isKnown =
        state.cars.isNotEmpty || state.status == SearchStatus.success;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
      child: Row(
        children: [
          Text(
            isKnown ? context.l10n.resultsCount(state.total) : '',
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          // Long labels («Kilometerstand aufsteigend») shrink with «…».
          const Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: SortButton(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.state});
  final SearchState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (state.isLoadingMore) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.loadMoreFailed) {
      return TextButton(
        onPressed: () =>
            context.read<SearchBloc>().add(const SearchNextPageRequested()),
        child: Text('${l10n.loadMoreFailed} · ${l10n.retry}'),
      );
    }
    return const SizedBox.shrink();
  }
}
