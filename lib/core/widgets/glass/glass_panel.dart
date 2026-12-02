import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../theme/esf_colors.dart';
import '../../theme/esf_radius.dart';
import '../../theme/esf_shadows.dart';
import '../../theme/esf_sizes.dart';

class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.borderRadius = EsfRadius.xlAll,
    this.blurSigma = EsfSizes.glassBlurSigma,
    this.opacity = EsfColors.glassOpacity,
    this.shadows = EsfShadows.modal,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final double blurSigma;
  final double opacity;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final highContrast = MediaQuery.highContrastOf(context);

    final baseColor = isDark
        ? scheme.surfaceContainerHigh
        : scheme.surfaceContainerLowest;
    final fillColor = baseColor.withValues(alpha: highContrast ? 1 : opacity);

    return Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: isDark ? EsfShadows.none : shadows,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: highContrast
              ? ImageFilter.blur(sigmaX: 0, sigmaY: 0)
              : ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: borderRadius,
              border: Border.all(
                color: scheme.outlineVariant,
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}