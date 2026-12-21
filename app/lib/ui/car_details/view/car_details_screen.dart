import 'dart:async';

import 'package:app/config/app_links.dart';
import 'package:app/config/di.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/price_change.dart';
import 'package:app/domain/models/seller_type.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/domain/services/call_service.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/car_details/bloc/car_details_cubit.dart';
import 'package:app/ui/car_details/widgets/car_details_skeleton.dart';
import 'package:app/ui/car_details/widgets/details_bottom_bar.dart';
import 'package:app/ui/car_details/widgets/equipment_section.dart';
import 'package:app/ui/car_details/widgets/inquiry_sheet.dart';
import 'package:app/ui/car_details/widgets/photo_gallery.dart';
import 'package:app/ui/car_details/widgets/price_history_chart.dart';
import 'package:app/ui/car_details/widgets/spec_grid.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/compare/widgets/compare_actions.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:app/ui/core/widgets/tone_badge.dart';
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

  Future<void> _call(BuildContext context, String phone) async {
    final messenger = ScaffoldMessenger.of(context);
    final text = context.l10n.callFailed(phone);
    if (await getIt<CallService>().call(phone)) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _inquire(BuildContext context, Car car) async {
    final messenger = ScaffoldMessenger.of(context);
    final text = context.l10n.inquirySent;
    final sent = await showInquirySheet(
      context,
      car: car,
      onSend: context.read<CarDetailsCubit>().sendInquiry,
    );
    if (sent != true) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final car = state.car;
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final galleryHeight = MediaQuery.sizeOf(context).height * 0.4;

    return Scaffold(
      bottomNavigationBar: DetailsBottomBar(
        onCall: car.isSold || car.sellerPhone.isEmpty
            ? null
            : () => _call(context, car.sellerPhone),
        onInquire: car.isSold ? null : () => _inquire(context, car),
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
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      Formatters.price(car.priceEur),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        decoration: car.isSold
                            ? TextDecoration.lineThrough
                            : null,
                        color: car.isSold
                            ? theme.colorScheme.onSurfaceVariant
                            : null,
                      ),
                    ),
                    PriceChangeLine(change: state.priceChange),
                  ],
                ),
                const SizedBox(height: 12),
                _Actions(car: car),
                const SizedBox(height: 24),
                SpecGrid(car: car),
                if (car.equipment.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  EquipmentSection(equipment: car.equipment),
                ],
                if (state.priceHistory.length >= 2) ...[
                  const SizedBox(height: 24),
                  PriceHistoryChart(history: state.priceHistory),
                ],
                const SizedBox(height: 24),
                _Expandable(
                  title: l10n.description,
                  child: Text(
                    car.description.isEmpty
                        ? l10n.noDescription
                        : car.description,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 24),
                _Location(car: car),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// «Vergleichen» and «Preisalarm aktivieren» under the price.
class _Actions extends StatelessWidget {
  const _Actions({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final isInCompare = context.select<CompareCubit, bool>(
      (c) => c.state.contains(car.id),
    );
    final isWatched = context.select<WatchlistCubit, bool>(
      (c) => c.state.isWatched(car.id),
    );

    Widget button({
      required IconData icon,
      required String label,
      required bool active,
      required VoidCallback? onPressed,
    }) => Expanded(
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          textStyle: Theme.of(context).textTheme.labelMedium,
          backgroundColor: active ? scheme.primaryContainer : null,
          foregroundColor: active ? scheme.onPrimaryContainer : null,
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label, textAlign: TextAlign.center),
      ),
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          button(
            icon: Icons.compare_arrows_rounded,
            label: isInCompare ? l10n.inCompare : l10n.compareAction,
            active: isInCompare,
            onPressed: () => toggleCompare(context, car),
          ),
          button(
            icon: isWatched
                ? Icons.notifications_active_rounded
                : Icons.notifications_active_outlined,
            label: isWatched ? l10n.priceAlertActive : l10n.priceAlertActivate,
            active: isWatched,
            // A sold car can't get cheaper: the alert can still be
            // switched off, but not on.
            onPressed: car.isSold && !isWatched
                ? null
                : () => toggleWatch(context, car),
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
    final since = change.since;
    final amount = Formatters.price(change.deltaEur.abs());

    if (change.isUnchanged) {
      return Text(
        l10n.priceUnchanged,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }
    final day = since == null ? null : Formatters.dayMonth(since);
    return ToneBadge.price(
      context,
      isDrop: change.isDrop,
      text: switch ((change.isDrop, day)) {
        (true, null) => l10n.priceDropShort(amount),
        (true, final day?) => l10n.priceDropSince(amount, day),
        (false, null) => l10n.priceRiseShort(amount),
        (false, final day?) => l10n.priceRiseSince(amount, day),
      },
    );
  }
}

class _Expandable extends StatelessWidget {
  const _Expandable({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: ExpansionTile(
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      shape: const Border(),
      collapsedShape: const Border(),
      children: [child],
    ),
  );
}

class _Location extends StatelessWidget {
  const _Location({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final distance = car.distanceKm;
    if (car.city.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        spacing: 8,
        children: [
          Icon(Icons.location_on_outlined, color: theme.colorScheme.primary),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(car.city, style: theme.textTheme.titleSmall),
                Text(
                  [
                    if (distance != null)
                      l10n.distanceAway(Formatters.number(distance)),
                    switch (car.sellerType) {
                      SellerType.private => l10n.sellerPrivate,
                      SellerType.dealer => l10n.sellerDealer,
                    },
                  ].join(' · '),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
