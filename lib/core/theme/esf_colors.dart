import 'package:flutter/material.dart';

/// Central place for every color in ESF (Isfahan Racing Pigeon Association).
/// Widgets should read colors from `Theme.of(context).colorScheme`
/// and only use these constants for semantic colors (success, warning...).
class EsfColors {
  EsfColors._();

  /// Opacity of the glass tint on the navigation bar.
  static const double glassOpacity = 0.72;

  /// Opacity of ColorScheme.scrim behind dialogs and sheets.
  static const double scrimOpacity = 0.45;

  // ── Primary palette (Crimson / Burgundy anchored around #561C24 & #6D2932) ──
  static const Color primary50 = Color(0xFFF9ECEE);
  static const Color primary100 = Color(0xFFF0D2D6);
  static const Color primary200 = Color(0xFFDEA5AE);
  static const Color primary300 = Color(0xFFC57582);
  static const Color primary400 = Color(0xFF9C4754);
  static const Color primary500 = Color(0xFF6D2932); // Secondary swatch from palette
  static const Color primary600 = Color(0xFF561C24); // Deep brand swatch from palette
  static const Color primary700 = Color(0xFF45151C);
  static const Color primary800 = Color(0xFF330F14);
  static const Color primary900 = Color(0xFF22090D);

  // ── Warm Cream & Beige palette (anchored around #E8D8C4 & #C7B7A3) ──
  static const Color warmCreamBase = Color(0xFFE8D8C4); // Main swatch from palette
  static const Color warmPaperLight = Color(0xFFF3E9DC);
  static const Color warmCardSurface = Color(0xFFFAF5EE);

  static const Color neutral0 = Color(0xFFFFFFFF);
  static const Color neutral50 = Color(0xFFF8F3EC);
  static const Color neutral100 = Color(0xFFF1E6D8);
  static const Color neutral200 = Color(0xFFE8D8C4); // Base cream
  static const Color neutral300 = Color(0xFFC7B7A3); // Taupe/Beige swatch from palette
  static const Color neutral400 = Color(0xFFAA9984);
  static const Color neutral500 = Color(0xFF877663);
  static const Color neutral600 = Color(0xFF665747);
  static const Color neutral700 = Color(0xFF4B3F33);
  static const Color neutral800 = Color(0xFF322920);
  static const Color neutral900 = Color(0xFF1D1712);

  // ── Semantic colors (harmonized with warm burgundy/cream) ──
  static const Color success = Color(0xFF2E7D5B);
  static const Color warning = Color(0xFFC07A1C);
  static const Color error = Color(0xFFC63D3D);
  static const Color info = Color(0xFF336B9E);

  // ── Dark theme (Deep Espresso-Burgundy undertone) ──
  static const Color darkBackground = Color(0xFF140D0E);
  static const Color darkSurface = Color(0xFF1D1315);
  static const Color darkElevated = Color(0xFF291B1E);
  static const Color darkBorder = Color(0xFF422D31);
  static const Color darkTextPrimary = Color(0xFFF4EBE2);
  static const Color darkTextSecondary = Color(0xFFC7B7A3); // Palette swatch reused naturally
  static const Color darkTextDisabled = Color(0xFF85746B);
  static const Color darkPrimary = Color(0xFFD98A95); // Accessible luminous rose-crimson on dark

  // ── Small derived values for dark contrast ──
  static const Color _darkError = Color(0xFFE87C7C);
  static const Color _darkInfo = Color(0xFF82B3E0);

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary600,
    onPrimary: neutral0,
    primaryContainer: primary100,
    onPrimaryContainer: primary900,
    secondary: primary500,
    onSecondary: neutral0,
    secondaryContainer: warmPaperLight,
    onSecondaryContainer: primary800,
    tertiary: info,
    onTertiary: neutral0,
    error: error,
    onError: neutral0,
    errorContainer: Color(0xFFFBEAEA),
    onErrorContainer: Color(0xFF5C1F1F),
    surface: warmCreamBase,
    onSurface: neutral900,
    onSurfaceVariant: neutral600,
    outline: neutral300,
    outlineVariant: neutral300,
    shadow: Color(0xFF1D1712),
    scrim: Color(0xFF000000),
    inverseSurface: neutral800,
    onInverseSurface: warmPaperLight,
    inversePrimary: darkPrimary,
    surfaceContainerLowest: warmCardSurface,
    surfaceContainerLow: warmPaperLight,
    surfaceContainer: warmCreamBase,
    surfaceContainerHigh: Color(0xFFDCCAB4),
    surfaceContainerHighest: neutral300,
  );

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: darkPrimary,
    onPrimary: primary900,
    primaryContainer: primary600,
    onPrimaryContainer: primary100,
    secondary: darkTextSecondary,
    onSecondary: darkBackground,
    secondaryContainer: darkElevated,
    onSecondaryContainer: darkTextPrimary,
    tertiary: _darkInfo,
    onTertiary: darkBackground,
    error: _darkError,
    onError: darkBackground,
    errorContainer: Color(0xFF421C1E),
    onErrorContainer: Color(0xFFF7C6C6),
    surface: darkSurface,
    onSurface: darkTextPrimary,
    onSurfaceVariant: darkTextSecondary,
    outline: darkBorder,
    outlineVariant: darkBorder,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: neutral100,
    onInverseSurface: neutral900,
    inversePrimary: primary600,
    surfaceContainerLowest: darkBackground,
    surfaceContainerLow: darkSurface,
    surfaceContainer: darkSurface,
    surfaceContainerHigh: darkElevated,
    surfaceContainerHighest: darkElevated,
  );
}