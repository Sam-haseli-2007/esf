import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/esf_colors.dart';
import '../../theme/esf_motion.dart';
import '../../theme/esf_spacing.dart';
import '../../theme/esf_typography.dart';

/// مینیمال‌ترین و سبک‌ترین لودینگ پرنده با پالت اختصاصی ESF.
class EsfBirdLoader extends StatefulWidget {
  const EsfBirdLoader({
    super.key,
    this.size = 76,
    this.label,
  });

  final double size;
  final String? label;

  @override
  State<EsfBirdLoader> createState() => _EsfBirdLoaderState();
}

class _EsfBirdLoaderState extends State<EsfBirdLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1350),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduced = EsfMotion.resolve(context, _controller.duration!) == Duration.zero;

    if (reduced && _controller.isAnimating) {
      _controller.stop();
    } else if (!reduced && !_controller.isAnimating) {
      _controller.repeat();
    }

    final birdColor = scheme.primary;
    final accentColor = EsfColors.neutral300;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: widget.size,
          height: widget.size * 0.85,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = reduced ? 0.25 : _controller.value;
              final phase = t * 2 * math.pi;
              // حرکت نرم بال به بالا و پایین
              final wingLift = math.sin(phase);
              // اوج‌گیری بسیار ظریف کل پرنده
              final floatOffset = math.sin(phase) * (widget.size * 0.045);

              return CustomPaint(
                painter: _MinimalBirdPainter(
                  wingLift: wingLift,
                  floatOffset: floatOffset,
                  primaryColor: birdColor,
                  secondaryColor: accentColor,
                ),
              );
            },
          ),
        ),
        if (widget.label != null) ...[
          const SizedBox(height: EsfSpacing.xs),
          Text(
            widget.label!,
            style: EsfTypography.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _MinimalBirdPainter extends CustomPainter {
  _MinimalBirdPainter({
    required this.wingLift,
    required this.floatOffset,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final double wingLift;
  final double floatOffset;
  final Color primaryColor;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.save();
    canvas.translate(0, floatOffset);

    // بدن و سر ساده و روان پرنده (از چپ به راست)
    final bodyPath = Path()
      ..moveTo(w * 0.16, h * 0.62)
      ..quadraticBezierTo(w * 0.44, h * 0.66, w * 0.72, h * 0.44)
      ..quadraticBezierTo(w * 0.80, h * 0.36, w * 0.86, h * 0.38)
      ..lineTo(w * 0.92, h * 0.41) // منقار ظریف
      ..lineTo(w * 0.85, h * 0.44)
      ..quadraticBezierTo(w * 0.76, h * 0.56, w * 0.54, h * 0.68)
      ..quadraticBezierTo(w * 0.34, h * 0.72, w * 0.16, h * 0.62)
      ..close();

    // دم جمع‌وجور
    final tailPath = Path()
      ..moveTo(w * 0.18, h * 0.61)
      ..lineTo(w * 0.06, h * 0.53)
      ..lineTo(w * 0.10, h * 0.68)
      ..close();

    // بال متحرک حول لولای شانه
    final pivotX = w * 0.52;
    final pivotY = h * 0.54;
    final wingAngle = -wingLift * 0.55;

    canvas.save();
    canvas.translate(pivotX, pivotY);
    canvas.rotate(wingAngle);

    final wingPath = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(-w * 0.16, -h * 0.34, -w * 0.34, -h * 0.42)
      ..quadraticBezierTo(-w * 0.18, -h * 0.14, -w * 0.06, h * 0.04)
      ..close();

    canvas.drawPath(
      wingPath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );
    canvas.restore();

    // خط ظریف زیر پرنده به نشانه مسیر پرواز
    final trailPaint = Paint()
      ..color = secondaryColor.withValues(alpha: 0.75)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(w * 0.24, h * 0.84),
      Offset(w * 0.76, h * 0.84),
      trailPaint,
    );

    canvas.drawPath(
      bodyPath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      tailPath,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.85)
        ..style = PaintingStyle.fill,
    );

    // چشم ریز
    canvas.drawCircle(
      Offset(w * 0.81, h * 0.40),
      w * 0.022,
      Paint()..color = EsfColors.neutral0,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MinimalBirdPainter oldDelegate) {
    return oldDelegate.wingLift != wingLift ||
        oldDelegate.floatOffset != floatOffset ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor;
  }
}