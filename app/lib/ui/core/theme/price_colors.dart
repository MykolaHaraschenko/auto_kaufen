import 'package:material_ui/material_ui.dart';

/// Colors outside ColorScheme: price drop / rise and "best value" cell.
@immutable
class PriceColors extends ThemeExtension<PriceColors> {
  const PriceColors({
    required this.drop,
    required this.onDrop,
    required this.dropContainer,
    required this.onDropContainer,
    required this.rise,
    required this.riseContainer,
    required this.onRiseContainer,
  });

  final Color drop;
  final Color onDrop;

  /// Badge «↓ 500 €» and the best value in the comparison.
  final Color dropContainer;
  final Color onDropContainer;

  final Color rise;
  final Color riseContainer;
  final Color onRiseContainer;

  static const standard = PriceColors(
    drop: Color(0xFF0B7A4B),
    onDrop: Colors.white,
    dropContainer: Color(0xFFE6F4EE),
    onDropContainer: Color(0xFF095C38),
    rise: Color(0xFFD90A1E),
    riseContainer: Color(0xFFFDE8EA),
    onRiseContainer: Color(0xFF7A0410),
  );

  @override
  PriceColors copyWith({
    Color? drop,
    Color? onDrop,
    Color? dropContainer,
    Color? onDropContainer,
    Color? rise,
    Color? riseContainer,
    Color? onRiseContainer,
  }) => PriceColors(
    drop: drop ?? this.drop,
    onDrop: onDrop ?? this.onDrop,
    dropContainer: dropContainer ?? this.dropContainer,
    onDropContainer: onDropContainer ?? this.onDropContainer,
    rise: rise ?? this.rise,
    riseContainer: riseContainer ?? this.riseContainer,
    onRiseContainer: onRiseContainer ?? this.onRiseContainer,
  );

  @override
  PriceColors lerp(PriceColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return PriceColors(
      drop: mix(drop, other.drop),
      onDrop: mix(onDrop, other.onDrop),
      dropContainer: mix(dropContainer, other.dropContainer),
      onDropContainer: mix(onDropContainer, other.onDropContainer),
      rise: mix(rise, other.rise),
      riseContainer: mix(riseContainer, other.riseContainer),
      onRiseContainer: mix(onRiseContainer, other.onRiseContainer),
    );
  }
}

/// `context.priceColors.drop`
extension PriceColorsX on BuildContext {
  PriceColors get priceColors => Theme.of(this).extension<PriceColors>()!;
}
