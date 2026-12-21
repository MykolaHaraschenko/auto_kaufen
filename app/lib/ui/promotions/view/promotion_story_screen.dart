import 'dart:async';
import 'dart:ui';

import 'package:app/config/app_links.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/promotion.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/core/theme/app_theme.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:app/ui/core/widgets/tone_badge.dart';
import 'package:app/ui/promotions/bloc/promotions_cubit.dart';
import 'package:app/ui/promotions/widgets/promotion_icons.dart';
import 'package:app/utils/formatters.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void _close(BuildContext context) =>
    context.canPop() ? context.pop() : context.go(Routes.search);

/// Promotions as full-screen stories, one page each, opened at
/// [initialId]. Swipe or tap the left / right side to change the page.
class PromotionStoryScreen extends StatelessWidget {
  const PromotionStoryScreen({required this.initialId, super.key});

  final String initialId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<PromotionsCubit>().state;
    final items = state.items;

    if (items.isNotEmpty) {
      final index = items.indexWhere((p) => p.id == initialId);
      return _Stories(items: items, initialPage: index < 0 ? 0 : index);
    }
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.close,
          onPressed: () => _close(context),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: switch (state.status) {
        PromotionsStatus.loading => const Center(
          child: CircularProgressIndicator(),
        ),
        PromotionsStatus.failure => StateView(
          icon: Icons.cloud_off_rounded,
          message: l10n.connectionFailed,
          actionLabel: l10n.retry,
          onAction: context.read<PromotionsCubit>().load,
        ),
        PromotionsStatus.success => StateView(
          icon: Icons.local_offer_outlined,
          message: l10n.promotionsEmpty,
          actionLabel: l10n.toSearch,
          onAction: () => context.go(Routes.search),
        ),
      },
    );
  }
}

class _Stories extends StatefulWidget {
  const _Stories({required this.items, required this.initialPage});

  final List<Promotion> items;
  final int initialPage;

  @override
  State<_Stories> createState() => _StoriesState();
}

class _StoriesState extends State<_Stories> {
  late int _page = widget.initialPage;
  late final _controller = PageController(initialPage: _page);

  @override
  void didUpdateWidget(_Stories old) {
    super.didUpdateWidget(old);
    // A reload may bring fewer promotions.
    _page = _page.clamp(0, widget.items.length - 1);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    if (page < 0) return;
    if (page >= widget.items.length) return _close(context);
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _share(Promotion p) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
      ClipboardData(
        text: l10n.promotionShareText(p.title, AppLinks.promotion(p.id)),
      ),
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.promotionLinkCopied)));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = widget.items;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                scheme.primary,
                AppTheme.primaryPressed,
                scheme.secondary,
              ],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  children: [
                    _Header(
                      items: items,
                      page: _page,
                      onSegment: _goTo,
                      onShare: () => _share(items[_page]),
                    ),
                    Expanded(
                      child: ScrollConfiguration(
                        // Mouse drag too, for the web version.
                        behavior: ScrollConfiguration.of(context).copyWith(
                          dragDevices: PointerDeviceKind.values.toSet(),
                        ),
                        child: PageView.builder(
                          controller: _controller,
                          itemCount: items.length,
                          onPageChanged: (i) => setState(() => _page = i),
                          itemBuilder: (context, i) => LayoutBuilder(
                            builder: (context, constraints) => GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              excludeFromSemantics: true,
                              onTapUp: (d) => _goTo(
                                d.localPosition.dx < constraints.maxWidth / 3
                                    ? i - 1
                                    : i + 1,
                              ),
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.all(16),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minHeight: (constraints.maxHeight - 32)
                                        .clamp(0, double.infinity),
                                  ),
                                  child: _StoryPage(promotion: items[i]),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Progress segments, campaign name, share and close.
class _Header extends StatelessWidget {
  const _Header({
    required this.items,
    required this.page,
    required this.onSegment,
    required this.onShare,
  });

  final List<Promotion> items;
  final int page;
  final ValueChanged<int> onSegment;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final white = theme.colorScheme.onPrimary;
    final current = items[page];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 4, 0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              spacing: 4,
              children: [
                for (final (i, p) in items.indexed)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: i == page,
                      label: p.title,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onSegment(i),
                        // The bar is 4 px, the touch area much taller.
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 100),
                            height: 4,
                            decoration: BoxDecoration(
                              color: i <= page
                                  ? white
                                  : white.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: white,
                child: Icon(
                  promotionIcon(current.icon),
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.promotionSource(current.title),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(color: white),
                    ),
                    if (current.subtitle.isNotEmpty)
                      Text(
                        current.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: white,
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.promotionShare,
                color: white,
                onPressed: onShare,
                icon: const Icon(Icons.share_rounded, size: 22),
              ),
              IconButton(
                tooltip: l10n.close,
                color: white,
                onPressed: () => _close(context),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StoryPage extends StatelessWidget {
  const _StoryPage({required this.promotion});

  final Promotion promotion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final p = promotion;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (p.badge.isNotEmpty) ...[
          ToneBadge(
            text: p.badge,
            background: scheme.surfaceContainerLowest,
            foreground: scheme.primary,
            radius: 999,
          ),
          const SizedBox(height: 4),
        ],
        Text(
          p.headline,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: scheme.onPrimary,
          ),
        ),
        if (p.car case final car?) ...[
          const SizedBox(height: 24),
          _FeaturedCar(car: car, label: p.carLabel),
        ],
        const SizedBox(height: 16),
        for (var i = 0; i < p.benefits.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Expanded(child: _Benefit(benefit: p.benefits[i])),
                  Expanded(
                    child: i + 1 < p.benefits.length
                        ? _Benefit(benefit: p.benefits[i + 1])
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _FeaturedCar extends StatelessWidget {
  const _FeaturedCar({required this.car, required this.label});

  final Car car;
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final specs = [
      '${car.firstRegistrationYear}',
      Formatters.mileage(car.mileageKm),
      car.transmission.label(l10n),
    ].join(' · ');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => unawaited(context.push(Routes.carDetails(car.id))),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CarImage(url: car.coverImageUrl),
                  if (label.isNotEmpty)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: ToneBadge(
                        text: label,
                        background: scheme.primary,
                        foreground: scheme.onPrimary,
                        radius: 12,
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          car.title,
                          style: theme.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          specs,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        Formatters.price(car.priceEur),
                        style: theme.textTheme.titleLarge,
                      ),
                      if (car.priceDropEur case final drop?)
                        ToneBadge.price(
                          context,
                          text: l10n.priceDropShort(Formatters.price(drop)),
                          isDrop: true,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.benefit});

  final PromotionBenefit benefit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.priceColors;
    final highlight = benefit.highlight;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: highlight ? colors.drop : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          spacing: 4,
          children: [
            Icon(
              promotionIcon(benefit.icon),
              size: 18,
              color: highlight ? colors.onDrop : scheme.primary,
            ),
            Expanded(
              child: Text(
                benefit.text,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: highlight ? colors.onDrop : scheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
