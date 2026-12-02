import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auth/presentation/widgets/swipe_go_button.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({
    super.key,
    required this.onGetStarted,
  });

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: EsfColors.primary900,
          body: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: _EsfWelcomePainter(isDark: isDark),
                size: Size.infinite,
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.0, 0.45, 1.0],
                    colors: [
                      EsfColors.primary900.withValues(alpha: 0.35),
                      EsfColors.primary900.withValues(alpha: 0.22),
                      EsfColors.primary900.withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(EsfSpacing.pageHorizontal),
                  child: Column(
                    children: [
                      const SizedBox(height: EsfSpacing.xl),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: EsfSpacing.md,
                          vertical: EsfSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: EsfColors.primary900.withValues(alpha: 0.45),
                          borderRadius: EsfRadius.capsuleAll,
                          border: Border.all(
                            color: EsfColors.neutral0.withValues(alpha: 0.24),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: EsfSizes.iconXl,
                              height: EsfSizes.iconXl,
                              decoration: const BoxDecoration(
                                color: EsfColors.primary500,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.flutter_dash_rounded,
                                size: EsfSizes.iconSm,
                                color: EsfColors.neutral0,
                              ),
                            ),
                            const SizedBox(width: EsfSpacing.xs),
                            Text(
                              'مجمع اصفهان',
                              style: EsfTypography.h3.copyWith(
                                color: EsfColors.neutral0,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(flex: 3),
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: EsfSizes.dialogMaxWidth,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'به مجمع کبوتران مسافتی اصفهان خوش آمدید',
                              textAlign: TextAlign.center,
                              style: EsfTypography.h1.copyWith(
                                color: EsfColors.neutral0,
                              ),
                            ),
                            const SizedBox(height: EsfSpacing.sm),
                            Text(
                              'مدیریت لافت، مسابقات، استعلام پلاک و کلوپ‌های مسافتی',
                              textAlign: TextAlign.center,
                              style: EsfTypography.body.copyWith(
                                color: EsfColors.primary100,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(flex: 2),
                      SwipeGoButton(onCompleted: onGetStarted),
                      const SizedBox(height: EsfSpacing.lg),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EsfWelcomePainter extends CustomPainter {
  const _EsfWelcomePainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final sky = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? const [
                EsfColors.primary800,
                EsfColors.primary600,
                EsfColors.primary900,
              ]
            : const [
                EsfColors.primary400,
                EsfColors.primary600,
                EsfColors.primary900,
              ],
      ).createShader(rect);
    canvas.drawRect(rect, sky);

    final horizon = Path()
      ..moveTo(0, size.height * 0.56)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.44,
        size.width * 0.65,
        size.height * 0.53,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.58,
        size.width,
        size.height * 0.49,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      horizon,
      Paint()..color = EsfColors.primary900.withValues(alpha: 0.78),
    );
  }

  @override
  bool shouldRepaint(covariant _EsfWelcomePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}