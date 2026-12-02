import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/races/domain/models/race_entry_models.dart';
import 'package:esf/features/races/domain/models/race_models.dart';

class RaceEntryPaymentCard extends StatelessWidget {
  const RaceEntryPaymentCard({
    super.key,
    required this.race,
    required this.canParticipate,
    required this.registration,
    required this.isPaying,
    required this.onSelectBirds,
    required this.onPayFee,
  });

  final RaceEvent race;
  final bool canParticipate;
  final RaceTrainerEntryRegistration? registration;
  final bool isPaying;
  final VoidCallback onSelectBirds;
  final VoidCallback onPayFee;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final birdsCount = registration?.birdsCount ?? 0;
    final totalRial = birdsCount * race.feePerBirdRial;
    final isPaid = registration?.isPaid == true && birdsCount > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: EsfSpacing.md),
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.xlAll,
        border: Border.all(
          color: isPaid
              ? EsfColors.success.withValues(alpha: 0.5)
              : scheme.primary.withValues(alpha: 0.45),
          width: 1.3,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.flight_takeoff_rounded,
                size: EsfSizes.iconLg,
                color: scheme.primary,
              ),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: Text(
                  'ثبت کبوتر و پرداخت هزینه مسابقه پیشِ رو',
                  style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                ),
              ),
            ],
          ),
          const SizedBox(height: EsfSpacing.xxs),
          Text(
            'نرخ ورودی: ${RaceEntryPricing.formatPerBirdRial(race.feePerBirdRial)}',
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: EsfSpacing.sm),

          if (!canParticipate)
            Container(
              padding: const EdgeInsets.all(EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.errorContainer.withValues(alpha: 0.45),
                borderRadius: EsfRadius.mdAll,
              ),
              child: Text(
                'کاربر مهمان امکان ثبت کبوتر و پرداخت هزینه مسابقه را ندارد.',
                style: EsfTypography.bodySmall.copyWith(color: scheme.error),
              ),
            )
          else ...[
            Container(
              padding: const EdgeInsets.all(EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'تعداد کبوتر ثبت‌شده شما:',
                        style: EsfTypography.bodySmall.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        '${toPersianDigits('$birdsCount')} کبوتر',
                        style: EsfTypography.bodySmall.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'مبلغ قابل پرداخت:',
                        style: EsfTypography.bodySmall.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            RaceEntryPricing.formatTotalRial(totalRial),
                            style: EsfTypography.bodySmall.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'معادل ${RaceEntryPricing.formatTotalToman(totalRial)}',
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (isPaid && registration?.paymentRefCode != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'وضعیت: ${registration!.status.label} • کد پیگیری: ${toPersianDigits(registration!.paymentRefCode!)}',
                      style: EsfTypography.caption.copyWith(
                        color: EsfColors.success,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            if (registration != null && registration!.birds.isNotEmpty) ...[
              const SizedBox(height: EsfSpacing.xs),
              Wrap(
                spacing: EsfSpacing.xs,
                runSpacing: EsfSpacing.xs,
                children: [
                  for (final bird in registration!.birds)
                    Chip(
                      label: Text(
                        '${bird.pigeonName} (${bird.plateCode})',
                        style: EsfTypography.caption,
                      ),
                    ),
                ],
              ),
            ],

            const SizedBox(height: EsfSpacing.sm),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isPaying ? null : onSelectBirds,
                    icon: const Icon(Icons.playlist_add_rounded, size: 18),
                    label: Text(
                      birdsCount == 0
                          ? 'انتخاب کبوترها'
                          : 'ویرایش کبوترها',
                    ),
                  ),
                ),
                if (birdsCount > 0 && !isPaid) ...[
                  const SizedBox(width: EsfSpacing.xs),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: isPaying ? null : onPayFee,
                      icon: const Icon(Icons.payments_rounded, size: 18),
                      label: Text(
                        isPaying ? 'در حال پرداخت...' : 'پرداخت هزینه',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}