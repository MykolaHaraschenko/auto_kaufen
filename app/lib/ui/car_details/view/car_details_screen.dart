import 'dart:async';

import 'package:app/config/app_links.dart';
import 'package:app/config/di.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/price_change.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/car_details/bloc/car_details_cubit.dart';
import 'package:app/ui/car_details/widgets/car_details_skeleton.dart';
import 'package:app/ui/car_details/widgets/details_bottom_bar.dart';
import 'package:app/ui/car_details/widgets/photo_gallery.dart';
import 'package:app/ui/car_details/widgets/price_history_chart.dart';
import 'package:app/ui/car_details/widgets/spec_grid.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/compare/widgets/compare_actions.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:app/ui/watchlist/widgets/watch_actions.dart';
import 'package:app/utils/formatters.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Creates the cubit; the view below only reads it.
class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({required this.carId, super.key});

  final String carId;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) {
          final cubit = CarDetailsCubit(getIt<CarRepository>(), carId);
          unawaited(cubit.load());
          return cubit;
        },
        child: const _CarDetailsView(),
      );
}

class _CarDetailsView extends StatelessWidget {
  const _CarDetailsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<CarDetailsCubit>().state;
    final cubit = context.read<CarDetailsCubit>();

    return switch (state) {
      CarDetailsLoading() => const Scaffold(body: CarDetailsSkeleton()),
      CarDetailsLoaded() => _Loaded(state: state),
      CarDetailsNotFound() => Scaffold(
          appBar: AppBar(),
          body: StateView(
            icon: Icons.search_off_rounded,
            message: l10n.carNotFound,
            actionLabel: l10n.toSearch,
            onAction: () => context.go(Routes.search),
          ),
        ),
      CarDetailsFailure() => Scaffold(
          appBar: AppBar(),
          body: StateView(
            icon: Icons.cloud_off_rounded,
            message: l10n.connectionFailed,
            actionLabel: l10n.retry,
            onAction: cubit.load,
          ),
        ),
    };
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.state});

  final CarDetailsLoaded state;

  Future<void> _share(BuildContext context, Car car) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
      ClipboardData(
        text: l10n.shareText(
          car.title,
          Formatters.price(car.priceEur),
          AppLinks.car(car.id),
        ),
      ),
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.linkCopied)));
  }

  @override
  Widget build(BuildContext context) {
    final car = state.car;
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final galleryHeight = MediaQuery.sizeOf(context).height * 0.4;

    return Scaffold(
      bottomNavigationBar: DetailsBottomBar(
        isInCompare: context.select<CompareCubit, bool>(
          (c) => c.state.contains(car.id),
        ),
        isAlertActive: context.select<WatchlistCubit, bool>(
          (c) => c.state.isWatched(car.id),
        ),
        isSold: car.isSold,
        onCompare: () => toggleCompare(context, car),
        onAlert: () => toggleWatch(context, car),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: galleryHeight,
              child: PhotoGallery(
                imageUrls: car.imageUrls,
                isSold: car.isSold,
                onShare: () => _share(context, car),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            sliver: SliverList.list(
              children: [
                Text(car.title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(
                  Formatters.price(car.priceEur),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    decoration: car.isSold ? TextDecoration.lineThrough : null,
                    color: car.isSold
                        ? theme.colorScheme.onSurfaceVariant
                        : null,
                  ),
                ),
                const SizedBox(height: 4),
                PriceChangeLine(change: state.priceChange),
                const SizedBox(height: 24),
                SpecGrid(car: car),
                if (state.priceHistory.length >= 2) ...[
                  const SizedBox(height: 32),
                  PriceHistoryChart(history: state.priceHistory),
                ],
                const SizedBox(height: 24),
                _Expandable(
                  title: l10n.description,
                  initiallyExpanded: true,
                  child: Text(
                    car.description.isEmpty
                        ? l10n.noDescription
                        : car.description,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                _Expandable(
                  title: l10n.detailsAndSpecs,
                  child: _FullSpecs(car: car),
                ),
                const SizedBox(height: 16),
                _Location(car: car),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// «↓ 1.200 € seit 12.11.» in green, «↑ …» in red or grey «Preis
/// unverändert». The arrow carries the meaning, not only the color.
class PriceChangeLine extends StatelessWidget {
  const PriceChangeLine({required this.change, super.key});

  final PriceChange change;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = context.priceColors;
    final since = change.since;
    final amount = Formatters.price(change.deltaEur.abs());

    final (text, color) = switch (change) {
      PriceChange(isUnchanged: true) => (
          l10n.priceUnchanged,
          theme.colorScheme.onSurfaceVariant,
        ),
      PriceChange(isDrop: true) => (
          since == null
              ? l10n.priceDropShort(amount)
              : l10n.priceDropSince(amount, Formatters.dayMonth(since)),
          colors.drop,
        ),
      _ => (
          since == null
              ? l10n.priceRiseShort(amount)
              : l10n.priceRiseSince(amount, Formatters.dayMonth(since)),
          colors.rise,
        ),
    };

    return Text(
      text,
      style: theme.textTheme.titleSmall?.copyWith(color: color),
    );
  }
}

class _Expandable extends StatelessWidget {
  const _Expandable({
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
  });

  final String title;
  final Widget child;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) => ExpansionTile(
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        initiallyExpanded: initiallyExpanded,
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        shape: const Border(),
        collapsedShape: const Border(),
        children: [child],
      );
}

class _FullSpecs extends StatelessWidget {
  const _FullSpecs({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    String orDash(String v) => v.isEmpty ? l10n.valueMissing : v;
    final consumption = car.consumptionL100km;

    final rows = [
      (l10n.make, car.make),
      (l10n.model, car.model),
      (l10n.variant, orDash(car.variant)),
      (l10n.firstRegistration, '${car.firstRegistrationYear}'),
      (l10n.mileage, Formatters.mileage(car.mileageKm)),
      (l10n.fuel, car.fuel.label(l10n)),
      (l10n.transmission, car.transmission.label(l10n)),
      (l10n.power, Formatters.powerWithKw(car.powerPs)),
      (
        l10n.consumption,
        consumption == null
            ? l10n.valueMissing
            : Formatters.consumption(consumption),
      ),
      (l10n.color, orDash(car.color)),
      (l10n.listedAt, Formatters.date(car.listedAt)),
    ];

    return Column(
      children: [
        for (final (label, value) in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    value,
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Location extends StatelessWidget {
  const _Location({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final distance = car.distanceKm;
    if (car.city.isEmpty) return const SizedBox.shrink();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Icon(Icons.location_on_outlined, color: theme.colorScheme.primary),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(car.city, style: theme.textTheme.titleSmall),
              if (distance != null)
                Text(
                  context.l10n.distanceAway(Formatters.number(distance)),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
