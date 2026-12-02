import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/clubs/domain/models/club_models.dart';
import 'package:esf/features/clubs/presentation/widgets/club_member_tile.dart';

class ClubDetailPage extends StatelessWidget {
  const ClubDetailPage({
    super.key,
    required this.club,
  });

  final PigeonClub club;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(club.name),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            EsfSpacing.pageHorizontal,
            EsfSpacing.md,
            EsfSpacing.pageHorizontal,
            EsfSpacing.xxl,
          ),
          children: [
            // ── کارت معرفی باشگاه، سال تاسیس، مدیریت و بیوگرافی ──
            Container(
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
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: EsfRadius.lgAll,
                        ),
                        child: Icon(
                          Icons.shield_rounded,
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
                              style: EsfTypography.h2.copyWith(
                                color: scheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              club.cityArea,
                              style: EsfTypography.caption.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: EsfSpacing.md),

                  // ── ردیف سال تاسیس و مدیریت باشگاه ──
                  Row(
                    children: [
                      Expanded(
                        child: _ClubMetaBox(
                          icon: Icons.calendar_today_outlined,
                          label: 'سال تاسیس',
                          value: toPersianDigits('${club.foundedYear}'),
                        ),
                      ),
                      const SizedBox(width: EsfSpacing.xs),
                      Expanded(
                        child: _ClubMetaBox(
                          icon: Icons.star_rounded,
                          label: 'مدیریت باشگاه',
                          value: club.managerName,
                          isGoldManager: true,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: EsfSpacing.md),

                  // ── بیوگرافی باشگاه ──
                  Text(
                    'بیوگرافی و معرفی باشگاه',
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: EsfSpacing.xxs),
                  Container(
                    padding: const EdgeInsets.all(EsfSpacing.sm),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      borderRadius: EsfRadius.mdAll,
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: Text(
                      club.bio,
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: EsfSpacing.lg),

            // ── لیست ریز اعضای باشگاه ──
            Row(
              children: [
                Icon(
                  Icons.groups_rounded,
                  size: EsfSizes.iconLg,
                  color: scheme.primary,
                ),
                const SizedBox(width: EsfSpacing.xs),
                Expanded(
                  child: Text(
                    'اعضای باشگاه (${toPersianDigits('${club.membersCount}')} نفر)',
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                ),
                Text(
                  '${toPersianDigits('${club.totalBirdsCount}')} کبوتر',
                  style: EsfTypography.caption.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: EsfSpacing.sm),

            for (var i = 0; i < club.members.length; i++)
              ClubMemberTile(
                member: club.members[i],
                index: i,
              ),
          ],
        ),
      ),
    );
  }
}

class _ClubMetaBox extends StatelessWidget {
  const _ClubMetaBox({
    required this.icon,
    required this.label,
    required this.value,
    this.isGoldManager = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isGoldManager;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.sm),
      decoration: BoxDecoration(
        color: isGoldManager
            ? const Color(0xFFD4A017).withValues(alpha: 0.12)
            : scheme.surface,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(
          color: isGoldManager
              ? const Color(0xFFD4A017).withValues(alpha: 0.45)
              : scheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: EsfSizes.iconSm,
                color: isGoldManager
                    ? const Color(0xFFD4A017)
                    : scheme.primary,
              ),
              const SizedBox(width: EsfSpacing.xxs),
              Text(
                label,
                style: EsfTypography.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: EsfTypography.bodySmall.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}