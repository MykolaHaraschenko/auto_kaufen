import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:app/ui/core/widgets/tone_badge.dart';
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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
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
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    specs,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Wrap: at large text the drop badge moves below.
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          Formatters.price(car.priceEur),
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            decoration: car.isSold
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        if (car.isSold)
                          ToneBadge(
                            text: l10n.sold,
                            background: theme.colorScheme.error,
                            foreground: theme.colorScheme.onError,
                          )
                        else if (car.priceDropEur case final drop?)
                          ToneBadge.price(
                            context,
                            text: l10n.priceDropShort(Formatters.price(drop)),
                            isDrop: true,
                          ),
                      ],
                    ),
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
