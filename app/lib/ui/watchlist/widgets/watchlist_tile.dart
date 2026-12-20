import 'dart:async';

import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:app/ui/core/widgets/skeleton.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:app/utils/formatters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Compact alert card. Swipe left → «Abo beenden» with «Rückgängig».
class WatchlistTile extends StatelessWidget {
  const WatchlistTile({required this.item, super.key});

  final WatchlistItem item;

  Future<void> _unsubscribe(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<WatchlistCubit>();
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final removed = await cubit.unsubscribe(item.car.id);
    if (removed == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.actionFailed)));
      return;
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.priceAlertEnded),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () => cubit.restore(removed, car: item.car),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final car = item.car;

    return Dismissible(
      key: ValueKey('dismiss-${car.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _unsubscribe(context),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Text(
              l10n.unsubscribe,
              style: theme.textTheme.labelLarge?.copyWith(
                color: scheme.onErrorContainer,
              ),
            ),
            Icon(Icons.delete_outline_rounded, color: scheme.onErrorContainer),
          ],
        ),
      ),
      child: Opacity(
        opacity: car.isSold ? 0.6 : 1,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              final cubit = context.read<WatchlistCubit>();
              unawaited(context.push(Routes.carDetails(car.id)));
              unawaited(cubit.markSeen(car.id));
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 4, 12),
              child: Row(
                spacing: 8,
                children: [
                  // Space is kept even without the dot, so rows line up.
                  SizedBox(
                    width: 10,
                    child: item.isUnread
                        ? Semantics(
                            label: l10n.priceChanged,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                        : null,
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 88,
                      height: 66,
                      child: CarImage(url: car.coverImageUrl),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: [
                        Text(
                          car.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          Formatters.price(car.priceEur),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            decoration:
                                car.isSold ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        if (car.isSold)
                          _SoldBadge(label: l10n.sold)
                        else
                          _ChangeLine(item: item),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.priceAlertDeactivate,
                    onPressed: () => _unsubscribe(context),
                    icon: Icon(
                      car.isSold
                          ? Icons.delete_outline_rounded
                          : Icons.notifications_off_outlined,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChangeLine extends StatelessWidget {
  const _ChangeLine({required this.item});

  final WatchlistItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final delta = item.changeSinceSubscribeEur;
    final amount = Formatters.price(delta.abs());
    final (text, color) = switch (delta) {
      < 0 => (l10n.dropSinceSubscribe(amount), context.priceColors.drop),
      > 0 => (l10n.riseSinceSubscribe(amount), context.priceColors.rise),
      _ => (l10n.priceUnchanged, theme.colorScheme.onSurfaceVariant),
    };
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(color: color),
    );
  }
}

class _SoldBadge extends StatelessWidget {
  const _SoldBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onErrorContainer,
          ),
        ),
      ),
    );
  }
}

class WatchlistTileSkeleton extends StatelessWidget {
  const WatchlistTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) => const Skeleton(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              spacing: 12,
              children: [
                SkeletonBox(width: 88, height: 66, radius: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      SkeletonBox(width: 160),
                      SkeletonBox(width: 90, height: 18),
                      SkeletonBox(width: 120),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
