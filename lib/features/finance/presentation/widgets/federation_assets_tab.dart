import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/finance/domain/models/finance_models.dart';

class FederationAssetsTab extends StatelessWidget {
  const FederationAssetsTab({
    super.key,
    required this.assets,
  });

  final List<FederationAsset> assets;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (assets.isEmpty) {
      return Center(
        child: Text(
          'دارایی ثبت‌شده‌ای برای مجمع وجود ندارد.',
          style: EsfTypography.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      itemCount: assets.length,
      itemBuilder: (context, index) {
        final asset = assets[index];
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
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: EsfRadius.mdAll,
                      ),
                      child: Icon(
                        Icons.inventory_2_outlined,
                        size: EsfSizes.iconLg,
                        color: scheme.primary,
                      ),
                    ),
                    const SizedBox(width: EsfSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            asset.title,
                            style: EsfTypography.h3.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${asset.category} • وضعیت: ${asset.conditionLabel}${asset.acquiredYearLabel != null ? ' • سال ${toPersianDigits(asset.acquiredYearLabel!)}' : ''}',
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: EsfSpacing.xs),
                Text(
                  asset.description,
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const Divider(height: EsfSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ارزش دارایی:',
                      style: EsfTypography.caption.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          RialFormatter.formatRial(asset.estimatedValueRial),
                          style: EsfTypography.bodySmall.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          RialFormatter.formatTomanFromRial(
                            asset.estimatedValueRial,
                          ),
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
      },
    );
  }
}