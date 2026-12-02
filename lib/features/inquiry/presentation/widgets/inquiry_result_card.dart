import 'package:flutter/material.dart';

import '../../../../core/theme/esf_radius.dart';
import '../../../../core/theme/esf_spacing.dart';
import '../../../../core/theme/esf_typography.dart';
import '../../../../core/utils/persian_digits.dart';
import '../../domain/models/pigeon_inquiry_models.dart';

class InquiryResultCard extends StatelessWidget {
  const InquiryResultCard({
    super.key,
    required this.record,
  });

  final PigeonInquiryRecord record;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.lgAll,
        border: Border.all(color: scheme.primary.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: EsfSpacing.sm,
                  vertical: EsfSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: EsfRadius.capsuleAll,
                ),
                child: Text(
                  'پلاک یافت شد',
                  style: EsfTypography.caption.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                record.plateCode,
                style: EsfTypography.h3.copyWith(color: scheme.onSurface),
              ),
            ],
          ),
          const SizedBox(height: EsfSpacing.md),
          _InfoRow(label: 'صاحب کبوتر', value: record.ownerName),
          _InfoRow(
            label: 'شماره تماس مالک',
            value: toPersianDigits(record.ownerPhone),
          ),
          if (record.ownerClubName != null)
            _InfoRow(label: 'باشگاه', value: record.ownerClubName!),
          if (record.pigeonName != null)
            _InfoRow(label: 'نام کبوتر', value: record.pigeonName!),
          const Divider(height: EsfSpacing.lg),
          Text(
            'این استعلام با مشخصات شما (${record.inquirerName} - ${toPersianDigits(record.inquirerPhone)}) ثبت شد تا در بخش «پرنده‌های پیدا شده» پروفایل مالک قابل مشاهده باشد.',
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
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
        children: [
          Text(
            '$label: ',
            style: EsfTypography.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: EsfTypography.body.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}