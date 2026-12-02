import 'package:flutter/widgets.dart';

/// Animation tokens. Keep animations short and functional.
class EsfMotion {
  EsfMotion._();

  /// How long the receipt paper takes to come out of the printer.
  static const Duration receiptPrint = Duration(milliseconds: 1600);

  /// Slight overshoot, used for the selected tab icon.
  static const Curve spring = Curves.easeOutBack;
  

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration standard = Duration(milliseconds: 220);
  static const Duration emphasized = Duration(milliseconds: 300);

  static const Duration toastSuccess = Duration(seconds: 3);
  static const Duration toastInfo = Duration(seconds: 3);

  static const Curve curve = Curves.easeInOut;
  static const Curve enter = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;

  /// Returns Duration.zero when the user enabled "reduce motion".
  /// Usage: duration: FactorinoMotion.resolve(context, FactorinoMotion.standard)
  static Duration resolve(BuildContext context, Duration duration) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
  }
}

