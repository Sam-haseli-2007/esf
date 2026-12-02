import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/clubs/domain/models/club_models.dart';

class ClubMemberTile extends StatelessWidget {
  const ClubMemberTile({
    super.key,
    required this.member,
    required this.index,
  });

  final ClubMember member;
  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final initial = member.fullName.trim().isEmpty
        ? 'ع'
        : member.fullName.trim().characters.first;
    final duration = EsfMotion.resolve(
      context,
      Duration(milliseconds: 200 + (index.clamp(0, 8) * 45)),
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: EsfMotion.enter,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 10),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: EsfSpacing.xs),
        padding: const EdgeInsets.all(EsfSpacing.md),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLowest,
          borderRadius: EsfRadius.mdAll,
          border: Border.all(
            color: member.isClubManager
                ? const Color(0xFFD4A017).withValues(alpha: 0.55)
                : scheme.outlineVariant,
            width: member.isClubManager ? 1.3 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                // ── آواتار عضو ──
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.primaryContainer,
                    border: Border.all(
                      color: member.isClubManager
                          ? const Color(0xFFD4A017)
                          : scheme.outlineVariant,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initial,
                    style: EsfTypography.h3.copyWith(color: scheme.primary),
                  ),
                ),
                const SizedBox(width: EsfSpacing.sm),

                // ── نام، بج ستاره طلایی برای مدیر کلوپ و نام لافت ──
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              member.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: EsfTypography.h3.copyWith(
                                color: scheme.onSurface,
                              ),
                            ),
                          ),
                          if (member.isClubManager) ...[
                            const SizedBox(width: EsfSpacing.xxs),
                            Tooltip(
                              message: 'مدیر کلوپ',
                              child: Container(
                                width: 18,
                                height: 18,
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
                                  size: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        member.loftName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: EsfSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: member.isClubManager
                        ? const Color(0xFFD4A017).withValues(alpha: 0.16)
                        : scheme.primaryContainer,
                    borderRadius: EsfRadius.capsuleAll,
                  ),
                  child: Text(
                    member.roleLabel,
                    style: EsfTypography.caption.copyWith(
                      color: member.isClubManager
                          ? const Color(0xFF9E7408)
                          : scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: EsfSpacing.sm),

            // ── جزئیات ریز هر عضو (تعداد کبوتر، قهرمانی مربی، تماس) ──
            Wrap(
              spacing: EsfSpacing.sm,
              runSpacing: EsfSpacing.xxs,
              children: [
                _SmallMemberInfo(
                  icon: Icons.flutter_dash_rounded,
                  text: '${toPersianDigits('${member.birdsCount}')} کبوتر',
                ),
                _SmallMemberInfo(
                  icon: Icons.star_outline_rounded,
                  text:
                      '${toPersianDigits('${member.trainerChampionshipsCount}')} قهرمانی مربی',
                ),
                if (member.phone != null && member.phone!.trim().isNotEmpty)
                  _SmallMemberInfo(
                    icon: Icons.phone_outlined,
                    text: toPersianDigits(member.phone!),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallMemberInfo extends StatelessWidget {
  const _SmallMemberInfo({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: EsfSizes.iconSm, color: scheme.onSurfaceVariant),
        const SizedBox(width: 4),
        Text(
          text,
          style: EsfTypography.caption.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}