import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_shadows.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({
    super.key,
    required this.profile,
    this.onEditPressed,
  });

  final UserProfileData profile;
  final VoidCallback? onEditPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final isClubManager = profile.role == AppUserRole.clubManager;
    final initial = profile.fullName.trim().isEmpty
        ? 'ک'
        : profile.fullName.trim().characters.first;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.xlAll,
        border: Border.all(
          color: isClubManager
              ? const Color(0xFFD4A017).withValues(alpha: 0.55)
              : scheme.outlineVariant,
          width: isClubManager ? 1.4 : 1,
        ),
        boxShadow: isDark ? EsfShadows.none : EsfShadows.subtle,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── عکس پروفایل + نشان ستاره طلایی گوشه آواتار برای مدیر کلوپ ──
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: scheme.primaryContainer,
                      border: Border.all(
                        color: isClubManager
                            ? const Color(0xFFD4A017)
                            : scheme.primary.withValues(alpha: 0.45),
                        width: 2,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: profile.avatarUrl != null &&
                            profile.avatarUrl!.trim().isNotEmpty
                        ? Image.network(
                            profile.avatarUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Center(
                              child: Text(
                                initial,
                                style: EsfTypography.h1.copyWith(
                                  color: scheme.primary,
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Text(
                              initial,
                              style: EsfTypography.h1.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ),
                  ),
                  if (isClubManager)
                    Positioned(
                      bottom: -2,
                      left: -2,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFF6D365), Color(0xFFD4A017)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: scheme.surfaceContainerLowest,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: EsfSpacing.md),

              // ── نام، بج ستاره طلایی مدیر کلوپ، شماره تلفن و باشگاه عضو ──
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profile.fullName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: EsfTypography.h2.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                        if (isClubManager) ...[
                          const SizedBox(width: EsfSpacing.xxs),
                          const _GoldVerifiedStarBadge(),
                        ],
                        if (onEditPressed != null) ...[
                          const Spacer(),
                          IconButton(
                            tooltip: 'ویرایش پروفایل',
                            onPressed: onEditPressed,
                            icon: Icon(
                              Icons.edit_outlined,
                              size: EsfSizes.iconMd,
                              color: scheme.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: EsfSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isClubManager
                            ? const Color(0xFFD4A017).withValues(alpha: 0.16)
                            : scheme.primaryContainer,
                        borderRadius: EsfRadius.capsuleAll,
                      ),
                      child: Text(
                        profile.roleLabel,
                        style: EsfTypography.caption.copyWith(
                          color: isClubManager
                              ? const Color(0xFF9E7408)
                              : scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: EsfSpacing.xs),
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: EsfSizes.iconSm,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: EsfSpacing.xxs),
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            toPersianDigits(profile.phone),
                            style: EsfTypography.bodySmall.copyWith(
                              color: scheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (profile.clubName != null &&
                        profile.clubName!.trim().isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            Icons.groups_outlined,
                            size: EsfSizes.iconSm,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: EsfSpacing.xxs),
                          Expanded(
                            child: Text(
                              'عضو ${profile.clubName!}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: EsfTypography.caption.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          if (profile.bio.trim().isNotEmpty) ...[
            const SizedBox(height: EsfSpacing.md),
            Container(
              padding: const EdgeInsets.all(EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Text(
                profile.bio,
                style: EsfTypography.bodySmall.copyWith(
                  color: scheme.onSurface,
                ),
              ),
            ),
          ],

          const SizedBox(height: EsfSpacing.md),

          // ── مقایسه شفاف: قهرمانی مربی در برابر مقام‌های پرنده‌ها ──
          Row(
            children: [
              Expanded(
                child: _CounterPill(
                  label: 'قهرمانی مربی',
                  value: profile.trainerChampionshipsCount,
                  icon: Icons.star_rounded,
                  isPrimary: true,
                ),
              ),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: _CounterPill(
                  label: 'مقام پرنده‌ها',
                  value: profile.birdsChampionshipsCount,
                  icon: Icons.emoji_events_outlined,
                  isPrimary: false,
                ),
              ),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: _CounterPill(
                  label: 'کل پرنده‌ها',
                  value: profile.registeredBirdsCount,
                  icon: Icons.flutter_dash_rounded,
                  isPrimary: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoldVerifiedStarBadge extends StatelessWidget {
  const _GoldVerifiedStarBadge();

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'مدیر کلوپ تاییدشده',
      child: Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6D365), Color(0xFFD4A017)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.star_rounded,
          size: 14,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _CounterPill extends StatelessWidget {
  const _CounterPill({
    required this.label,
    required this.value,
    required this.icon,
    required this.isPrimary,
  });

  final String label;
  final int value;
  final IconData icon;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: EsfSpacing.xs,
        vertical: EsfSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isPrimary
            ? scheme.primaryContainer.withValues(alpha: 0.6)
            : scheme.surface,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(
          color: isPrimary
              ? scheme.primary.withValues(alpha: 0.35)
              : scheme.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: EsfSizes.iconMd,
            color: isPrimary ? scheme.primary : scheme.onSurfaceVariant,
          ),
          const SizedBox(height: 2),
          Text(
            toPersianDigits('$value'),
            style: EsfTypography.h3.copyWith(
              color: isPrimary ? scheme.primary : scheme.onSurface,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}