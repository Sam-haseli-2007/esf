import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';

class ClubEntryPaymentPage extends StatelessWidget {
  const ClubEntryPaymentPage({
    super.key,
    required this.input,
    required this.entryFeeRial,
    required this.isLoading,
    required this.errorText,
    required this.onConfirmPayment,
    required this.onBack,
  });

  final TrainerOnboardingInput input;
  final int entryFeeRial;
  final bool isLoading;
  final String? errorText;
  final VoidCallback onConfirmPayment;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('پرداخت هزینه ورودی کلوپ'),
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
              padding: const EdgeInsets.all(EsfSpacing.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.lgAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _RowItem(label: 'مربی', value: input.fullName),
                  _RowItem(label: 'باشگاه عضو', value: input.clubName),
                  _RowItem(label: 'نام لافت', value: input.loftName),
                  _RowItem(
                    label: 'شهر و منطقه لافت',
                    value: '${input.city} • ${input.loftArea}',
                  ),
                  const Divider(height: EsfSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'مبلغ ورودی (تنظیم‌شده توسط سودو):',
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
                'پس از تایید پرداخت (درگاه زرین‌پال در مرحله بک‌اند متصل می‌شود)، حساب مربی رسماً ساخته و وارد اپ می‌شوید.',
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
                onPressed: isLoading ? null : onConfirmPayment,
                icon: const Icon(Icons.payments_rounded, size: EsfSizes.iconMd),
                label: Text(
                  isLoading
                      ? 'در حال ثبت حساب...'
                      : 'تایید پرداخت و ساخت حساب کاربری',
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

class _RowItem extends StatelessWidget {
  const _RowItem({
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