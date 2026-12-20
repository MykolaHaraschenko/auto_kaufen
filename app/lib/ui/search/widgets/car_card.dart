import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:app/utils/formatters.dart';
import 'package:material_ui/material_ui.dart';

/// Search result card: photo 4:3, title, specs line, price (+ drop badge).
class CarCard extends StatelessWidget {
  const CarCard({
    required this.car,
    required this.onTap,
    this.isInCompare = false,
    this.onCompareToggle,
    this.isWatched = false,
    this.onWatchToggle,
    super.key,
  });

  final Car car;
  final VoidCallback onTap;

  /// Compare button on the photo; hidden when the callback is `null`.
  final bool isInCompare;
  final VoidCallback? onCompareToggle;

  /// Price alert bell on the photo; hidden when the callback is `null`.
  final bool isWatched;
  final VoidCallback? onWatchToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final specs = [
      '${car.firstRegistrationYear}',
      Formatters.mileage(car.mileageKm),
      car.fuel.label(l10n),
      car.transmission.label(l10n),
    ].join(' · ');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CarImage(url: car.coverImageUrl),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Row(
                      spacing: 8,
                      children: [
                        if (onCompareToggle case final onCompare?)
                          PhotoIconButton(
                            icon: isInCompare
                                ? Icons.check_rounded
                                : Icons.compare_arrows_rounded,
                            tooltip: isInCompare
                                ? l10n.compareRemove
                                : l10n.compareAdd,
                            selected: isInCompare,
                            onPressed: onCompare,
                          ),
                        if (onWatchToggle case final onWatch?)
                          PhotoIconButton(
                            icon: isWatched
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_none_rounded,
                            tooltip: isWatched
                                ? l10n.priceAlertDeactivate
                                : l10n.priceAlertActivate,
                            selected: isWatched,
                            onPressed: onWatch,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.title,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    specs,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 8),
                  // Wrap: at large text the drop badge moves below.
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        Formatters.price(car.priceEur),
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          decoration:
                              car.isSold ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      if (car.isSold)
                        Text(
                          l10n.sold,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        )
                      else if (car.priceDropEur case final drop?)
                        _PriceDropBadge(dropEur: drop),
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

class _PriceDropBadge extends StatelessWidget {
  const _PriceDropBadge({required this.dropEur});
  final int dropEur;

  @override
  Widget build(BuildContext context) {
    final color = context.priceColors.drop;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.arrow_downward_rounded, size: 16, color: color),
        Text(
          Formatters.price(dropEur),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
        ),
      ],
    );
  }
}
