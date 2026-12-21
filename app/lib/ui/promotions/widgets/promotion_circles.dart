import 'dart:async';

import 'package:app/domain/models/promotion.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:app/ui/promotions/bloc/promotions_cubit.dart';
import 'package:app/ui/promotions/widgets/promotion_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Row of campaign circles above the results. Takes no space without
/// promotions: the search works the same if they can't be loaded.
class PromotionCircles extends StatelessWidget {
  const PromotionCircles({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.select<PromotionsCubit, List<Promotion>>(
      (c) => c.state.items,
    );
    if (items.isEmpty) return const SizedBox.shrink();
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: context.l10n.promotions,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [for (final p in items) _Circle(promotion: p)],
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.promotion});

  final Promotion promotion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.priceColors;
    final p = promotion;
    final ring = switch (p.accent) {
      PromotionAccent.red => scheme.primary,
      PromotionAccent.green => colors.drop,
      PromotionAccent.neutral => scheme.surfaceContainerHighest,
    };
    final (badgeColor, onBadge) = p.accent == PromotionAccent.green
        ? (colors.drop, colors.onDrop)
        : (scheme.inverseSurface, scheme.onInverseSurface);

    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => unawaited(context.push(Routes.promotion(p.id))),
        child: SizedBox(
          width: 80,
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: ring, width: 2),
                    ),
                    child: ClipOval(
                      child: p.icon.isEmpty
                          ? CarImage(url: p.car?.coverImageUrl)
                          : ColoredBox(
                              color: scheme.primary,
                              child: Center(
                                child: Icon(
                                  promotionIcon(p.icon),
                                  size: 26,
                                  color: scheme.onPrimary,
                                ),
                              ),
                            ),
                    ),
                  ),
                  if (p.circleBadge.isNotEmpty)
                    Positioned(
                      bottom: -4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          p.circleBadge,
                          maxLines: 1,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: onBadge,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                p.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
