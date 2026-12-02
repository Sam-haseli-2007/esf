import 'package:flutter/widgets.dart';

/// Spacing scale (multiples of 4).
class EsfSpacing {
  EsfSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double huge = 48;

  // Layout tokens
  static const double pageHorizontal = 20;
  static const double sectionGap = 24;
  static const double listItemGap = 12;

  /// Symmetric horizontal padding is direction-neutral, so it is RTL-safe.
  static const EdgeInsets pagePadding =
      EdgeInsets.symmetric(horizontal: pageHorizontal);
}
