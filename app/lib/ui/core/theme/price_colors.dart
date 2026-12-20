import 'package:material_ui/material_ui.dart';

/// Colors outside ColorScheme: price drop / rise and "best value" cell.
@immutable
class PriceColors extends ThemeExtension<PriceColors> {
  const PriceColors({
    required this.drop,
    required this.rise,
    required this.bestValueBackground,
    required this.onBestValue,
  });

  final Color drop;
  final Color rise;
  final Color bestValueBackground;

  /// Text on [bestValueBackground] («✓ Bestwert»).
  final Color onBestValue;

  static const light = PriceColors(
    drop: Color(0xFF1B8A4B),
    rise: Color(0xFFC62828),
    bestValueBackground: Color(0xFFE8F5EE),
    onBestValue: Color(0xFF0E4F2A),
  );

  static const dark = PriceColors(
    drop: Color(0xFF4CC38A),
    rise: Color(0xFFEF6B6B),
    bestValueBackground: Color(0xFF1F3A2C),
    onBestValue: Color(0xFF91F8AD),
  );

  @override
  PriceColors copyWith({
    Color? drop,
    Color? rise,
    Color? bestValueBackground,
    Color? onBestValue,
  }) =>
      PriceColors(
        drop: drop ?? this.drop,
        rise: rise ?? this.rise,
        bestValueBackground: bestValueBackground ?? this.bestValueBackground,
        onBestValue: onBestValue ?? this.onBestValue,
      );

  @override
  PriceColors lerp(PriceColors? other, double t) {
    if (other == null) return this;
    return PriceColors(
      drop: Color.lerp(drop, other.drop, t)!,
      rise: Color.lerp(rise, other.rise, t)!,
      bestValueBackground:
          Color.lerp(bestValueBackground, other.bestValueBackground, t)!,
      onBestValue: Color.lerp(onBestValue, other.onBestValue, t)!,
    );
  }
}

/// `context.priceColors.drop`
extension PriceColorsX on BuildContext {
  PriceColors get priceColors => Theme.of(this).extension<PriceColors>()!;
}
