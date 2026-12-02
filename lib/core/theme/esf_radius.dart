import 'package:flutter/widgets.dart';

/// Radius tokens + a tiny helper for concentric (nested) shapes.
class EsfRadius {
  EsfRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double capsule = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius capsuleAll =
      BorderRadius.all(Radius.circular(capsule));

  /// Concentric radius: child ≈ parent radius − inner padding.
  /// Example: concentric(parent: 24, padding: 8) == 16.
  /// Use it only where nested surfaces should visually relate.
  static double concentric({required double parent, required double padding}) {
    final value = parent - padding;
    return value < 0 ? 0 : value;
  }
}
