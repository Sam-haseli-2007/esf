import 'package:flutter/material.dart';

/// Typography for Factorino (Vazirmatn).
/// Line heights are generous because Persian script has tall ascenders/dots.
/// letterSpacing is explicitly 0: Flutter's default text theme adds spacing
/// (e.g. 0.25) which creates gaps between connected Persian letters.
class EsfTypography {
  EsfTypography._();

  static const String fontFamily = 'Vazirmatn';

  static const TextStyle display = TextStyle(
    fontFamily: fontFamily, fontSize: 32, fontWeight: FontWeight.w700, height: 1.4, letterSpacing: 0);
  static const TextStyle h1 = TextStyle(
    fontFamily: fontFamily, fontSize: 24, fontWeight: FontWeight.w700, height: 1.5, letterSpacing: 0);
  static const TextStyle h2 = TextStyle(
    fontFamily: fontFamily, fontSize: 20, fontWeight: FontWeight.w600, height: 1.5, letterSpacing: 0);
  static const TextStyle h3 = TextStyle(
    fontFamily: fontFamily, fontSize: 17, fontWeight: FontWeight.w600, height: 1.6, letterSpacing: 0);
  static const TextStyle body = TextStyle(
    fontFamily: fontFamily, fontSize: 15, fontWeight: FontWeight.w400, height: 1.7, letterSpacing: 0);
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily, fontSize: 13, fontWeight: FontWeight.w400, height: 1.7, letterSpacing: 0);
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily, fontSize: 11, fontWeight: FontWeight.w400, height: 1.6, letterSpacing: 0);
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily, fontSize: 15, fontWeight: FontWeight.w600, height: 1.4, letterSpacing: 0);

  /// Maps our scale onto Material's TextTheme.
  /// Colors are NOT set here; the theme applies them per Light/Dark.
  static const TextTheme textTheme = TextTheme(
    displayLarge: display,
    displayMedium: display,
    displaySmall: display,
    headlineLarge: h1,
    headlineMedium: h1,
    headlineSmall: h2,
    titleLarge: h2,
    titleMedium: h3,
    titleSmall: TextStyle(
      fontFamily: fontFamily, fontSize: 15, fontWeight: FontWeight.w600, height: 1.6, letterSpacing: 0),
    bodyLarge: body,
    bodyMedium: body, // default style of Text()
    bodySmall: bodySmall,
    labelLarge: button,
    labelMedium: TextStyle(
      fontFamily: fontFamily, fontSize: 13, fontWeight: FontWeight.w500, height: 1.6, letterSpacing: 0),
    labelSmall: caption,
  );
}