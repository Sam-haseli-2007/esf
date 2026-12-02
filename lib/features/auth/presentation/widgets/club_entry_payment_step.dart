import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';

class ClubEntryPaymentStep extends StatelessWidget {
  const ClubEntryPaymentStep({
    super.key,
    required this.input,
    required this.entryFeeRial,
    required this.isSubmitting,
    required this.errorText,
    required this.onConfirmPaymentAndCreateAccount,
    required this.onBack,
  });

  final TrainerOnboardingInput input;
  final int entryFeeRial;
  final bool isSubmitting;
  final String? errorText;
  final VoidCallback onConfirmPaymentAndCreateAccount;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'پرداخت هزینه ورودی عضویت کلوپ',
          style: EsfTypography.h2.copyWith(color: scheme.onSurface),
        ),
        const SizedBox(height: EsfSpacing.xxs),
        Text(
          'پس از تکمیل پرداخت هزینه ورودی (تنظیم‌شده توسط سودو)، حساب کاربری مربی شما رسماً فعال می‌شود.',
          style: EsfTypography.bodySmall.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: EsfSpacing.md),
        Container(
          padding: const EdgeInsets.all(EsfSpacing.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLowest,
            borderRadius: EsfRadius.lgAll,
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SummaryRow(label: 'مربی', value: input.fullName),
              _SummaryRow(label: 'باشگاه', value: input.clubName),
              _SummaryRow(label: 'نام لافت', value: input.loftName),
              _SummaryRow(
                label: 'شهر و منطقه',
                value: '${input.city} • ${input.loftArea}',
              ),
              const Divider(height: EsfSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'هزینه ورودی کلوپ:',
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        RialFormatter.formatRial(entryFeeRial),
                        style: EsfTypography.h3.copyWith(
                          color: scheme.primary,
                        ),
                      ),
                      Text(
                        'معادل ${RialFormatter.formatTomanFromRial(entryFeeRial)}',
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: EsfSpacing.sm),
        Container(
          padding: const EdgeInsets.all(EsfSpacing.sm),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.45),
            borderRadius: EsfRadius.mdAll,
          ),
          child: Text(
            'درگاه پرداخت زرین‌پال (آماده اتصال در مرحله بک‌اند؛ در نسخه تست فعلی با تایید پرداخت، حساب مربی ساخته می‌شود).',
            style: EsfTypography.caption.copyWith(color: scheme.onSurface),
          ),
        ),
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
          child: FilledButton.icon(
            onPressed: isSubmitting ? null : onConfirmPaymentAndCreateAccount,
            icon: const Icon(
              Icons.verified_user_outlined,
              size: EsfSizes.iconMd,
            ),
            label: Text(
              isSubmitting
                  ? 'در حال ثبت و فعال‌سازی حساب...'
                  : 'پرداخت ورودی و ساخت حساب مربی',
              style: EsfTypography.button,
            ),
          ),
        ),
        const SizedBox(height: EsfSpacing.xs),
        TextButton(
          onPressed: isSubmitting ? null : onBack,
          child: const Text('ویرایش اطلاعات پروفایل'),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: EsfSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: EsfTypography.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}