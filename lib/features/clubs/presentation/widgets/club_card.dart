import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_shadows.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/clubs/domain/models/club_models.dart';

class ClubCard extends StatelessWidget {
  const ClubCard({
    super.key,
    required this.club,
    required this.index,
    required this.onTap,
  });

  final PigeonClub club;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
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
            offset: Offset(0, (1 - t) * 14),
            child: child,
          ),
        );
      },
      child: Container(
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
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: EsfRadius.mdAll,
                        ),
                        child: Icon(
                          Icons.shield_outlined,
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
                              club.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: EsfTypography.h3.copyWith(
                                color: scheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Text(
                                  'مدیریت: ${club.managerName}',
                                  style: EsfTypography.caption.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: EsfSpacing.xxs),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFF6D365),
                                        Color(0xFFD4A017),
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.star_rounded,
                                    size: 11,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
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
                          'تاسیس ${toPersianDigits('${club.foundedYear}')}',
                          style: EsfTypography.caption.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: EsfSpacing.sm),

                  Text(
                    club.bio,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),

                  const Divider(height: EsfSpacing.lg),

                  Row(
                    children: [
                      Icon(
                        Icons.groups_outlined,
                        size: EsfSizes.iconSm,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: EsfSpacing.xxs),
                      Text(
                        '${toPersianDigits('${club.membersCount}')} عضو فعال',
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: EsfSpacing.md),
                      Icon(
                        Icons.flutter_dash_rounded,
                        size: EsfSizes.iconSm,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: EsfSpacing.xxs),
                      Text(
                        '${toPersianDigits('${club.totalBirdsCount}')} کبوتر ثبت‌شده',
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.chevron_left_rounded,
                        size: EsfSizes.iconMd,
                        color: scheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}