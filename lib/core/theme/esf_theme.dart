import 'package:flutter/material.dart';
import 'esf_colors.dart';
import 'esf_typography.dart';

class EsfTheme {
  EsfTheme._();

  // تم روشن (Light Mode)
  static ThemeData light() {
    final colorScheme = EsfColors.lightScheme;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: EsfTypography.fontFamily,
      textTheme: EsfTypography.textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      dividerColor: colorScheme.outlineVariant,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
    );
  }

  // تم تاریک (Dark Mode)
  static ThemeData dark() {
    final colorScheme = EsfColors.darkScheme;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: EsfTypography.fontFamily,
      textTheme: EsfTypography.textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      dividerColor: colorScheme.outlineVariant,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
    );
  }
}