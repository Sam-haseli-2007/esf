import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/finance/domain/models/finance_models.dart';
import 'package:esf/features/finance/presentation/widgets/finance_officer_card.dart';

class FinancialTransparencyTab extends StatelessWidget {
  const FinancialTransparencyTab({
    super.key,
    required this.overview,
  });

  final FinanceOverviewData overview;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      children: [
        // ── کارت مسئول امور مالی و موجودی‌ها ──
        FinanceOfficerCard(
          officer: overview.officer,
          reserveFundRial: overview.reserveFundRial,
          totalAssetsValueRial: overview.totalAssetsValueRial,
        ),

        const SizedBox(height: EsfSpacing.lg),

        Row(
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: EsfSizes.iconLg,
              color: scheme.primary,
            ),
            const SizedBox(width: EsfSpacing.xs),
            Expanded(
              child: Text(
                'شفاف‌سازی مالی و توضیح خریدهای انجام‌شده',
                style: EsfTypography.h3.copyWith(color: scheme.onSurface),
              ),
            ),
          ],
        ),
        const SizedBox(height: EsfSpacing.xxs),
        Text(
          'شرح علت، ضرورت و جزئیات هر خرید جهت شفافیت کامل در برابر اعضا:',
          style: EsfTypography.caption.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: EsfSpacing.sm),

        for (var i = 0; i < overview.purchases.length; i++)
          _PurchaseTransparencyCard(
            purchase: overview.purchases[i],
            index: i,
          ),
      ],
    );
  }
}

class _PurchaseTransparencyCard extends StatelessWidget {
  const _PurchaseTransparencyCard({
    required this.purchase,
    required this.index,
  });

  final FinancialPurchaseRecord purchase;
  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = EsfMotion.resolve(
      context,
      Duration(milliseconds: 220 + (index.clamp(0, 6) * 50)),
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: EsfMotion.enter,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 12),
            child: child,
          ),
        );
      },
      child: Container(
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: EsfSpacing.xs,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: EsfRadius.capsuleAll,
                  ),
                  child: Text(
                    purchase.category.label,
                    style: EsfTypography.caption.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  toPersianDigits(purchase.dateLabel),
                  style: EsfTypography.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: EsfSpacing.xs),
            Text(
              purchase.title,
              style: EsfTypography.h3.copyWith(color: scheme.onSurface),
            ),

            // ── باکس توضیح خرید ──
            const SizedBox(height: EsfSpacing.xs),
            Container(
              padding: const EdgeInsets.all(EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'توضیح خرید:',
                    style: EsfTypography.caption.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    purchase.purchaseExplanation,
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurface,
                      height: 1.65,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: EsfSpacing.sm),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (purchase.receiptCode != null)
                  Text(
                    'سند: ${toPersianDigits(purchase.receiptCode!)}',
                    style: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  )
                else
                  const SizedBox.shrink(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      RialFormatter.formatRial(purchase.amountRial),
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'معادل ${RialFormatter.formatTomanFromRial(purchase.amountRial)}',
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
    );
  }
}