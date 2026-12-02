import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/finance/domain/models/finance_models.dart';

class FinanceOfficerCard extends StatelessWidget {
  const FinanceOfficerCard({
    super.key,
    required this.officer,
    required this.reserveFundRial,
    required this.totalAssetsValueRial,
  });

  final FinanceOfficer officer;
  final int reserveFundRial;
  final int totalAssetsValueRial;

  Future<void> _callOfficer(BuildContext context, String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('شماره تماس مسئول مالی: ${toPersianDigits(phone)}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final initial = officer.fullName.trim().isEmpty
        ? 'م'
        : officer.fullName.trim().characters.first;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.xlAll,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  initial,
                  style: EsfTypography.h2.copyWith(color: scheme.primary),
                ),
              ),
              const SizedBox(width: EsfSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      officer.fullName,
                      style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      officer.roleTitle,
                      style: EsfTypography.caption.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              if (officer.phone != null && officer.phone!.trim().isNotEmpty)
                IconButton(
                  tooltip: 'تماس با مسئول امور مالی',
                  onPressed: () => _callOfficer(context, officer.phone!),
                  icon: Icon(
                    Icons.call_outlined,
                    size: EsfSizes.iconLg,
                    color: scheme.primary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: EsfSpacing.xs),
          Text(
            officer.bio,
            style: EsfTypography.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const Divider(height: EsfSpacing.lg),

          // ── خلاصه موجودی و دارایی‌ها به ریال و تومان ──
          _FinanceAmountBanner(
            title: 'موجودی صندوق مجمع',
            amountRial: reserveFundRial,
            highlighted: true,
          ),
          const SizedBox(height: EsfSpacing.xs),
          _FinanceAmountBanner(
            title: 'ارزش برآوردی دارایی‌های مجمع',
            amountRial: totalAssetsValueRial,
            highlighted: false,
          ),
        ],
      ),
    );
  }
}

class _FinanceAmountBanner extends StatelessWidget {
  const _FinanceAmountBanner({
    required this.title,
    required this.amountRial,
    required this.highlighted,
  });

  final String title;
  final int amountRial;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.sm),
      decoration: BoxDecoration(
        color: highlighted
            ? scheme.primaryContainer.withValues(alpha: 0.55)
            : scheme.surface,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(
          color: highlighted
              ? scheme.primary.withValues(alpha: 0.35)
              : scheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: amountRial.toDouble()),
            duration: EsfMotion.resolve(context, EsfMotion.emphasized),
            curve: EsfMotion.enter,
            builder: (context, val, _) {
              final rialInt = val.round();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    RialFormatter.formatRial(rialInt),
                    style: EsfTypography.bodySmall.copyWith(
                      color: highlighted ? scheme.primary : scheme.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'معادل ${RialFormatter.formatTomanFromRial(rialInt)}',
                    style: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}