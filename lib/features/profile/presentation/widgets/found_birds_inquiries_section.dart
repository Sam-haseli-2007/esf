import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class FoundBirdsInquiriesSection extends StatelessWidget {
  const FoundBirdsInquiriesSection({
    super.key,
    required this.inquiries,
  });

  final List<PigeonInquiryRecord> inquiries;

  Future<void> _callInquirer(BuildContext context, String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('شماره تماس استعلام‌گیرنده: ${toPersianDigits(phone)}'),
        ),
      );
    }
  }

  String _relativeTimeLabel(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) {
      return '${toPersianDigits('${diff.inMinutes.clamp(1, 59)}')} دقیقه پیش';
    }
    if (diff.inHours < 24) {
      return '${toPersianDigits('${diff.inHours}')} ساعت پیش';
    }
    return '${toPersianDigits('${diff.inDays}')} روز پیش';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              Icons.radar_rounded,
              size: EsfSizes.iconLg,
              color: scheme.primary,
            ),
            const SizedBox(width: EsfSpacing.xs),
            Expanded(
              child: Text(
                'پرنده‌های پیدا شده (استعلام‌ها)',
                style: EsfTypography.h3.copyWith(color: scheme.onSurface),
              ),
            ),
            if (inquiries.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: EsfSpacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: EsfRadius.capsuleAll,
                ),
                child: Text(
                  '${toPersianDigits('${inquiries.length}')} مورد',
                  style: EsfTypography.caption.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: EsfSpacing.xxs),
        Text(
          'لیست مربیان و مدیران کلوپی که پلاک کبوترهای شما را استعلام گرفته‌اند.',
          style: EsfTypography.caption.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: EsfSpacing.sm),

        if (inquiries.isEmpty)
          Container(
            padding: const EdgeInsets.all(EsfSpacing.md),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLowest,
              borderRadius: EsfRadius.lgAll,
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Text(
              'تاکنون استعلامی برای پلاک کبوترهای شما ثبت نشده است.',
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          )
        else
          for (final item in inquiries)
            Container(
              margin: const EdgeInsets.only(bottom: EsfSpacing.listItemGap),
              padding: const EdgeInsets.all(EsfSpacing.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.lgAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.pigeonName != null
                              ? '${item.pigeonName!} • ${item.plateCode}'
                              : item.plateCode,
                          style: EsfTypography.h3.copyWith(
                            color: scheme.primary,
                          ),
                        ),
                      ),
                      Text(
                        _relativeTimeLabel(item.createdAt),
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: EsfSpacing.xs),
                  Text(
                    'استعلام‌گیرنده: ${item.inquirerName}',
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (item.locationNote != null &&
                      item.locationNote!.trim().isNotEmpty) ...[
                    const SizedBox(height: EsfSpacing.xxs),
                    Text(
                      'توضیح محل: ${item.locationNote!}',
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: EsfSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          _callInquirer(context, item.inquirerPhone),
                      icon: const Icon(Icons.call_outlined, size: 18),
                      label: Text(
                        'تماس با ${toPersianDigits(item.inquirerPhone)}',
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}