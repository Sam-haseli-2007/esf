import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';

class AuthEntryPage extends StatelessWidget {
  const AuthEntryPage({
    super.key,
    required this.onSelectMode,
    required this.onContinueAsGuest,
    this.onBack,
  });

  final ValueChanged<AuthMode> onSelectMode;
  final VoidCallback onContinueAsGuest;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: EsfColors.primary900,
          body: Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      EsfColors.primary700,
                      EsfColors.primary900,
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    if (onBack != null)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsets.all(EsfSpacing.sm),
                          child: IconButton(
                            onPressed: onBack,
                            icon: const Icon(
                              Icons.arrow_forward_rounded,
                              color: EsfColors.neutral0,
                            ),
                          ),
                        ),
                      ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: EsfSpacing.pageHorizontal,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: EsfSizes.dialogMaxWidth,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'ورود یا ثبت‌نام در مجمع',
                              style: EsfTypography.h1.copyWith(
                                color: EsfColors.neutral0,
                              ),
                            ),
                            const SizedBox(height: EsfSpacing.xs),
                            Text(
                              'اگر حساب مربی دارید وارد شوید یا برای عضویت جدید و تکمیل اطلاعات لافت ثبت‌نام کنید.',
                              style: EsfTypography.body.copyWith(
                                color: EsfColors.primary100,
                              ),
                            ),
                            const SizedBox(height: EsfSpacing.xxl),
                            SizedBox(
                              height: EsfSizes.buttonLargeHeight,
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: EsfColors.primary500,
                                  foregroundColor: EsfColors.neutral0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: EsfRadius.mdAll,
                                  ),
                                ),
                                onPressed: () => onSelectMode(AuthMode.login),
                                child: Text(
                                  'ورود به حساب کاربری',
                                  style: EsfTypography.button,
                                ),
                              ),
                            ),
                            const SizedBox(height: EsfSpacing.sm),
                            SizedBox(
                              height: EsfSizes.buttonLargeHeight,
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: EsfColors.neutral0,
                                  side: BorderSide(
                                    color: EsfColors.neutral0
                                        .withValues(alpha: 0.45),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: EsfRadius.mdAll,
                                  ),
                                ),
                                onPressed: () =>
                                    onSelectMode(AuthMode.register),
                                child: Text(
                                  'ثبت‌نام مربی جدید',
                                  style: EsfTypography.button,
                                ),
                              ),
                            ),
                            const SizedBox(height: EsfSpacing.md),
                            TextButton(
                              onPressed: onContinueAsGuest,
                              child: Text(
                                'ادامه به‌صورت مهمان (مشاهده خواندنی)',
                                style: EsfTypography.bodySmall.copyWith(
                                  color: EsfColors.primary100,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}