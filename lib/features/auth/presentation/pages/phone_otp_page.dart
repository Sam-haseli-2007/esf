import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';
import 'package:esf/features/auth/presentation/widgets/otp_boxes_input.dart';

class PhoneOtpPage extends StatelessWidget {
  const PhoneOtpPage({
    super.key,
    required this.mode,
    required this.phoneController,
    required this.otpKey,
    required this.codeSent,
    required this.isLoading,
    required this.resendSeconds,
    required this.testPhoneHint,
    required this.testCodeHint,
    required this.errorText,
    required this.onOtpChanged,
    required this.onSendOtp,
    required this.onVerifyOtp,
    required this.onEditPhone,
    required this.onBack,
  });

  final AuthMode mode;
  final TextEditingController phoneController;
  final GlobalKey<OtpBoxesInputState> otpKey;
  final bool codeSent;
  final bool isLoading;
  final int resendSeconds;
  final String testPhoneHint;
  final String testCodeHint;
  final String? errorText;
  final ValueChanged<String> onOtpChanged;
  final VoidCallback onSendOtp;
  final VoidCallback onVerifyOtp;
  final VoidCallback onEditPhone;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final title = mode == AuthMode.login
        ? 'ورود با شماره موبایل'
        : 'ثبت‌نام مربی با شماره موبایل';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          leading: IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_forward_rounded),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            EsfSpacing.pageHorizontal,
            EsfSpacing.md,
            EsfSpacing.pageHorizontal,
            EsfSpacing.xxl,
          ),
          children: [
            Container(
              padding: const EdgeInsets.all(EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.55),
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.primary.withValues(alpha: 0.3)),
              ),
              child: Text(
                'حالت تست: شماره ${toPersianDigits(testPhoneHint)} با کد ${toPersianDigits(testCodeHint)} وارد حساب تستی می‌شود؛ سایر شماره‌ها وارد تکمیل پروفایل و پرداخت ورودی می‌شوند.',
                style: EsfTypography.caption.copyWith(color: scheme.onSurface),
              ),
            ),
            const SizedBox(height: EsfSpacing.lg),
            Text(
              codeSent
                  ? 'کد تایید ارسال‌شده را در باکس‌های زیر وارد کنید'
                  : 'شماره موبایل خود را وارد کنید',
              style: EsfTypography.h2.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(height: EsfSpacing.xs),
            Text(
              codeSent
                  ? 'ارسال‌شده به ${toPersianDigits(phoneController.text.trim())}'
                  : 'کد تایید پیامکی برای شما ارسال خواهد شد.',
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: EsfSpacing.lg),

            // ── فیلد شماره تلفن ──
            Container(
              height: EsfSizes.inputHeight,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              alignment: Alignment.center,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: TextField(
                  controller: phoneController,
                  enabled: !isLoading && !codeSent,
                  keyboardType: TextInputType.phone,
                  maxLength: 11,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: EsfTypography.body.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: '09130001122',
                    prefixIcon: Icon(
                      Icons.phone_android_rounded,
                      size: EsfSizes.iconMd,
                      color: scheme.onSurfaceVariant,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: EsfSpacing.md,
                    ),
                  ),
                ),
              ),
            ),

            // ── باکس‌های جداگانه کد تایید ──
            if (codeSent) ...[
              const SizedBox(height: EsfSpacing.lg),
              OtpBoxesInput(
                key: otpKey,
                length: 5,
                onChanged: onOtpChanged,
                onCompleted: (_) => onVerifyOtp(),
              ),
              const SizedBox(height: EsfSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: isLoading ? null : onEditPhone,
                    child: const Text('تغییر شماره موبایل'),
                  ),
                  TextButton(
                    onPressed:
                        (!isLoading && resendSeconds == 0) ? onSendOtp : null,
                    child: Text(
                      resendSeconds > 0
                          ? 'ارسال مجدد تا ${toPersianDigits('$resendSeconds')} ثانیه'
                          : 'ارسال مجدد کد',
                    ),
                  ),
                ],
              ),
            ],

            if (errorText != null) ...[
              const SizedBox(height: EsfSpacing.xs),
              Text(
                errorText!,
                style: EsfTypography.bodySmall.copyWith(color: scheme.error),
              ),
            ],

            const SizedBox(height: EsfSpacing.lg),

            SizedBox(
              height: EsfSizes.buttonLargeHeight,
              child: FilledButton(
                onPressed: isLoading ? null : (codeSent ? onVerifyOtp : onSendOtp),
                child: Text(
                  isLoading
                      ? 'در حال پردازش...'
                      : (codeSent ? 'تایید کد و ادامه' : 'ارسال کد تایید'),
                  style: EsfTypography.button,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}