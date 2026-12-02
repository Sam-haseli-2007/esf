import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';

class AuthOtpStep extends StatelessWidget {
  const AuthOtpStep({
    super.key,
    required this.phoneController,
    required this.otpController,
    required this.codeSent,
    required this.isLoading,
    required this.resendSeconds,
    required this.testHintPhone,
    required this.testHintCode,
    required this.errorText,
    required this.onSendOtp,
    required this.onVerifyOtp,
    required this.onEditPhone,
    required this.onContinueAsGuest,
  });

  final TextEditingController phoneController;
  final TextEditingController otpController;
  final bool codeSent;
  final bool isLoading;
  final int resendSeconds;
  final String testHintPhone;
  final String testHintCode;
  final String? errorText;
  final VoidCallback onSendOtp;
  final VoidCallback onVerifyOtp;
  final VoidCallback onEditPhone;
  final VoidCallback onContinueAsGuest;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(EsfSpacing.sm),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.55),
            borderRadius: EsfRadius.mdAll,
            border: Border.all(color: scheme.primary.withValues(alpha: 0.3)),
          ),
          child: Text(
            'حالت تست: شماره ${toPersianDigits(testHintPhone)} با کد ${toPersianDigits(testHintCode)} وارد حساب تستی می‌شود؛ هر شماره دیگر وارد مرحله تکمیل پروفایل و پرداخت ورودی می‌شود.',
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: EsfSpacing.md),
        Text(
          codeSent
              ? 'تایید کد پیامکی (OTP)'
              : 'ورود یا ثبت‌نام مربیان با شماره موبایل',
          style: EsfTypography.h2.copyWith(color: scheme.onSurface),
        ),
        const SizedBox(height: EsfSpacing.xxs),
        Text(
          codeSent
              ? 'کد تایید ارسال‌شده به ${toPersianDigits(phoneController.text.trim())} را وارد کنید.'
              : 'شماره موبایل خود را وارد کنید تا کد تایید ارسال شود.',
          style: EsfTypography.bodySmall.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: EsfSpacing.md),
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
        if (codeSent) ...[
          const SizedBox(height: EsfSpacing.sm),
          Container(
            height: EsfSizes.inputHeight,
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLowest,
              borderRadius: EsfRadius.mdAll,
              border: Border.all(color: scheme.primary),
            ),
            alignment: Alignment.center,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: TextField(
                controller: otpController,
                enabled: !isLoading,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                style: EsfTypography.h2.copyWith(
                  color: scheme.primary,
                  letterSpacing: 6,
                ),
                decoration: const InputDecoration(
                  counterText: '',
                  hintText: '12345',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: EsfSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: isLoading ? null : onEditPhone,
                child: const Text('تغییر شماره موبایل'),
              ),
              TextButton(
                onPressed: (!isLoading && resendSeconds == 0) ? onSendOtp : null,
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
        const SizedBox(height: EsfSpacing.md),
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
        const SizedBox(height: EsfSpacing.md),
        const Divider(),
        const SizedBox(height: EsfSpacing.xs),
        OutlinedButton.icon(
          onPressed: isLoading ? null : onContinueAsGuest,
          icon: const Icon(Icons.visibility_outlined, size: 18),
          label: const Text('ورود مهمان (مشاهده محدود)'),
        ),
      ],
    );
  }
}