import 'package:app/ui/core/theme/price_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// The one AutoFinder theme (Docs/design/autofinder_design_system.md).
///
/// There is no dark variant on purpose: the palette is always the same,
/// whatever the device setting.
abstract final class AppTheme {
  static const _red = Color(0xFFD90A1E);
  static const _graphite = Color(0xFF15181D);
  static const _steel = Color(0xFF5B626C);

  /// Hover and pressed state of red buttons, middle of the story gradient.
  static const primaryPressed = Color(0xFFA80616);

  static const _scheme = ColorScheme(
    brightness: Brightness.light,
    primary: _red,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFFDE8EA),
    onPrimaryContainer: Color(0xFF7A0410),
    secondary: _graphite,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFE5E7EB),
    onSecondaryContainer: _graphite,
    tertiary: _steel,
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFF3F4F6),
    onTertiaryContainer: _graphite,
    error: _red,
    onError: Colors.white,
    errorContainer: Color(0xFFFDE8EA),
    onErrorContainer: Color(0xFF7A0410),
    surface: Color(0xFFF3F4F6),
    onSurface: _graphite,
    surfaceDim: Color(0xFFE5E7EB),
    surfaceBright: Colors.white,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFF9FAFB),
    surfaceContainer: Color(0xFFF3F4F6),
    surfaceContainerHigh: Color(0xFFE5E7EB),
    surfaceContainerHighest: Color(0xFFD1D5DB),
    onSurfaceVariant: _steel,
    outline: _steel,
    outlineVariant: Color(0xFFE2E5EA),
    inverseSurface: _graphite,
    onInverseSurface: Color(0xFFF3F4F6),
    inversePrimary: Color(0xFFFF8A93),
    // No tint: raised surfaces stay neutral instead of turning pink.
    surfaceTint: Colors.transparent,
  );

  static final ThemeData theme = _build();

  static ThemeData _build() {
    const scheme = _scheme;
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    final text = _textTheme(base.textTheme);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    final hairline = BorderSide(color: scheme.outlineVariant);

    return base.copyWith(
      textTheme: text,
      extensions: const [PriceColors.standard],
      appBarTheme: AppBarThemeData(
        backgroundColor: scheme.surface,
        scrolledUnderElevation: 0,
        titleTextStyle: text.titleLarge?.copyWith(color: scheme.onSurface),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: hairline,
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: scheme.surfaceContainerLowest,
        selectedColor: scheme.primaryContainer,
        checkmarkColor: scheme.onPrimaryContainer,
        labelStyle: text.labelMedium?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.onPrimaryContainer
                : scheme.onSurface,
          ),
        ),
        side: hairline,
        shape: buttonShape,
      ),
      searchBarTheme: SearchBarThemeData(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(scheme.surfaceContainerHigh),
        hintStyle: WidgetStatePropertyAll(
          text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainer,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelMedium?.copyWith(
            letterSpacing: 0.1,
            color: states.contains(WidgetState.selected)
                ? scheme.onSurface
                : scheme.onSurfaceVariant,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              minimumSize: const Size(0, 48),
              textStyle: text.labelLarge,
              shape: buttonShape,
            ).copyWith(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return scheme.onSurface.withValues(alpha: 0.12);
                }
                return states.contains(WidgetState.pressed) ||
                        states.contains(WidgetState.hovered)
                    ? primaryPressed
                    : scheme.primary;
              }),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          backgroundColor: scheme.surfaceContainerLowest,
          foregroundColor: scheme.onSurface,
          iconColor: scheme.primary,
          disabledIconColor: scheme.onSurface.withValues(alpha: 0.38),
          textStyle: text.labelLarge,
          side: hairline,
          shape: buttonShape,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(textStyle: text.labelLarge),
      ),
    );
  }

  /// Sizes, weights and spacing of the design system's type scale.
  static TextTheme _textTheme(TextTheme base) {
    TextStyle? style(
      TextStyle? from,
      double size,
      double lineHeight,
      FontWeight weight, [
      double spacing = 0,
    ]) => GoogleFonts.inter(
      // Per style: each weight is its own font file, a later copyWith
      // would only thicken the regular one.
      textStyle: from,
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: spacing,
    );
    const w4 = FontWeight.w400;
    const w5 = FontWeight.w500;
    const w6 = FontWeight.w600;
    const w7 = FontWeight.w700;
    return GoogleFonts.interTextTheme(base).copyWith(
      headlineMedium: style(base.headlineMedium, 28, 36, w7, -0.25),
      headlineSmall: style(base.headlineSmall, 24, 32, w6),
      titleLarge: style(base.titleLarge, 22, 28, w7),
      titleMedium: style(base.titleMedium, 16, 24, w6, 0.15),
      titleSmall: style(base.titleSmall, 14, 20, w6, 0.1),
      bodyLarge: style(base.bodyLarge, 16, 24, w4, 0.15),
      bodyMedium: style(base.bodyMedium, 14, 20, w4, 0.25),
      bodySmall: style(base.bodySmall, 12, 16, w4, 0.4),
      labelLarge: style(base.labelLarge, 14, 20, w6, 0.1),
      labelMedium: style(base.labelMedium, 12, 16, w6, 0.5),
      labelSmall: style(base.labelSmall, 12, 16, w5, 0.5),
    );
  }
}
