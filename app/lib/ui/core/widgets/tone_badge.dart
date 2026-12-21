import 'package:app/ui/core/theme/price_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Small rounded label: «↓ 500 €», «Verkauft», «Top».
class ToneBadge extends StatelessWidget {
  const ToneBadge({
    required this.text,
    required this.background,
    required this.foreground,
    this.radius = 8,
    super.key,
  });

  /// Green for a cheaper price, red for a higher one. [text] carries the
  /// arrow, so the meaning does not depend on the color.
  factory ToneBadge.price(
    BuildContext context, {
    required String text,
    required bool isDrop,
  }) {
    final colors = context.priceColors;
    return ToneBadge(
      text: text,
      background: isDrop ? colors.dropContainer : colors.riseContainer,
      foreground: isDrop ? colors.onDropContainer : colors.onRiseContainer,
    );
  }

  final String text;
  final Color background;
  final Color foreground;
  final double radius;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(radius),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: foreground,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ),
  );
}
