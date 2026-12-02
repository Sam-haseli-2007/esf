import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_shadows.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';

class AuctionCard extends StatelessWidget {
  const AuctionCard({
    super.key,
    required this.auction,
    required this.onTap,
  });

  final AuctionListing auction;
  final VoidCallback onTap;

  String _remainingTimeLabel() {
    final diff = auction.endsAt.difference(DateTime.now());
    if (diff.isNegative) return 'پایان یافته';
    if (diff.inDays > 0) {
      return '${toPersianDigits('${diff.inDays}')} روز و ${toPersianDigits('${diff.inHours % 24}')} ساعت مانده';
    }
    if (diff.inHours > 0) {
      return '${toPersianDigits('${diff.inHours}')} ساعت و ${toPersianDigits('${diff.inMinutes % 60}')} دقیقه مانده';
    }
    return '${toPersianDigits('${diff.inMinutes}')} دقیقه مانده';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final coverUrl =
        auction.galleryUrls.isNotEmpty ? auction.galleryUrls.first : null;

    return Container(
      margin: const EdgeInsets.only(bottom: EsfSpacing.listItemGap),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.lgAll,
        border: Border.all(color: scheme.outlineVariant),
        boxShadow: isDark ? EsfShadows.none : EsfShadows.subtle,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: EsfRadius.lgAll,
        child: InkWell(
          onTap: onTap,
          borderRadius: EsfRadius.lgAll,
          child: Padding(
            padding: const EdgeInsets.all(EsfSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── تصویر بندانگشتی پرنده ──
                    Container(
                      width: 74,
                      height: 74,
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: EsfRadius.mdAll,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: coverUrl != null
                          ? Image.network(
                              coverUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Icon(
                                Icons.flutter_dash_rounded,
                                size: EsfSizes.iconXl,
                                color: scheme.primary,
                              ),
                            )
                          : Icon(
                              Icons.flutter_dash_rounded,
                              size: EsfSizes.iconXl,
                              color: scheme.primary,
                            ),
                    ),
                    const SizedBox(width: EsfSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            auction.pigeonName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: EsfTypography.h3.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              auction.plateCode,
                              style: EsfTypography.bodySmall.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: EsfSpacing.xxs),
                          Text(
                            'مربی: ${auction.trainerName} (${auction.clubName})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: EsfSpacing.sm),

                // ── زمان باقی‌مانده و تعداد قهرمانی ──
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: EsfSpacing.xs,
                        vertical: EsfSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: EsfRadius.capsuleAll,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            size: EsfSizes.iconSm,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: EsfSpacing.xxs),
                          Text(
                            _remainingTimeLabel(),
                            style: EsfTypography.caption.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    if (auction.titlesCount > 0)
                      Row(
                        children: [
                          const Icon(
                            Icons.emoji_events_rounded,
                            size: EsfSizes.iconSm,
                            color: EsfColors.warning,
                          ),
                          const SizedBox(width: EsfSpacing.xxs),
                          Text(
                            '${toPersianDigits('${auction.titlesCount}')} قهرمانی',
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),

                const Divider(height: EsfSpacing.lg),

                // ── قیمت پایه و بالاترین پیشنهاد ──
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'پیشنهاد پایه',
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            RialFormatter.formatRial(auction.basePriceRial),
                            style: EsfTypography.bodySmall.copyWith(
                              color: scheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'بالاترین پیشنهاد فعلی',
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            RialFormatter.formatRial(auction.highestBidRial),
                            style: EsfTypography.body.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'معادل ${RialFormatter.formatTomanFromRial(auction.highestBidRial)}',
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}