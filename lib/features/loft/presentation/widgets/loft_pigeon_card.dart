import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_shadows.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';

class LoftPigeonCard extends StatelessWidget {
  const LoftPigeonCard({
    super.key,
    required this.pigeon,
    required this.index,
    this.onTap,
  });

  final LoftPigeon pigeon;
  final int index;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final duration = EsfMotion.resolve(
      context,
      Duration(milliseconds: 220 + (index.clamp(0, 6) * 45)),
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
          border: Border.all(
            color: pigeon.hasEliteChampionBadge
                ? scheme.primary.withValues(alpha: 0.5)
                : scheme.outlineVariant,
            width: pigeon.hasEliteChampionBadge ? 1.4 : 1,
          ),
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
                  // ── ردیف بالا: نام پرنده + پلاک ──
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _GenderAvatar(gender: pigeon.gender),
                      const SizedBox(width: EsfSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pigeon.name,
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
                                pigeon.plateCode,
                                style: EsfTypography.bodySmall.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _CategoryBadge(category: pigeon.category),
                    ],
                  ),

                  const SizedBox(height: EsfSpacing.sm),

                  // ── مشخصات نژاد، رنگ و جنسیت ──
                  Wrap(
                    spacing: EsfSpacing.xs,
                    runSpacing: EsfSpacing.xs,
                    children: [
                      _MetaChip(
                        icon: Icons.pets_rounded,
                        label: 'نژاد: ${pigeon.breed}',
                      ),
                      _MetaChip(
                        icon: Icons.palette_outlined,
                        label: 'رنگ: ${pigeon.color}',
                      ),
                      _MetaChip(
                        icon: _genderIcon(pigeon.gender),
                        label: 'جنسیت: ${pigeon.gender.label}',
                      ),
                    ],
                  ),

                  // ── نوار مقام‌ها و بج ویژه بیش از ۵ قهرمانی ──
                  if (pigeon.hasTitle) ...[
                    const SizedBox(height: EsfSpacing.sm),
                    Divider(height: 1, color: scheme.outlineVariant),
                    const SizedBox(height: EsfSpacing.sm),
                    Row(
                      children: [
                        Icon(
                          Icons.emoji_events_rounded,
                          size: EsfSizes.iconMd,
                          color: EsfColors.warning,
                        ),
                        const SizedBox(width: EsfSpacing.xxs),
                        Text(
                          '${toPersianDigits('${pigeon.titlesCount}')} مقام قهرمانی',
                          style: EsfTypography.bodySmall.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        if (pigeon.hasEliteChampionBadge)
                          const _EliteChampionBadge(),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _genderIcon(PigeonGender gender) {
    switch (gender) {
      case PigeonGender.male:
        return Icons.male_rounded;
      case PigeonGender.female:
        return Icons.female_rounded;
      case PigeonGender.unknown:
        return Icons.help_outline_rounded;
    }
  }
}

class _GenderAvatar extends StatelessWidget {
  const _GenderAvatar({required this.gender});

  final PigeonGender gender;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final IconData icon;
    final Color tint;

    switch (gender) {
      case PigeonGender.male:
        icon = Icons.male_rounded;
        tint = EsfColors.info;
      case PigeonGender.female:
        icon = Icons.female_rounded;
        tint = scheme.primary;
      case PigeonGender.unknown:
        icon = Icons.question_mark_rounded;
        tint = scheme.onSurfaceVariant;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.14),
        borderRadius: EsfRadius.mdAll,
        border: Border.all(color: tint.withValues(alpha: 0.35)),
      ),
      child: Icon(icon, size: EsfSizes.iconLg, color: tint),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.category});

  final PigeonCategory category;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: EsfSpacing.sm,
        vertical: EsfSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: EsfRadius.capsuleAll,
      ),
      child: Text(
        category.label,
        style: EsfTypography.caption.copyWith(
          color: scheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: EsfSpacing.xs,
        vertical: EsfSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: EsfRadius.smAll,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: EsfSizes.iconSm, color: scheme.onSurfaceVariant),
          const SizedBox(width: EsfSpacing.xxs),
          Text(
            label,
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _EliteChampionBadge extends StatefulWidget {
  const _EliteChampionBadge();

  @override
  State<_EliteChampionBadge> createState() => _EliteChampionBadgeState();
}

class _EliteChampionBadgeState extends State<_EliteChampionBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduced =
        EsfMotion.resolve(context, _pulseController.duration!) == Duration.zero;

    if (reduced && _pulseController.isAnimating) {
      _pulseController.stop();
    }

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final glowAlpha = reduced ? 0.25 : 0.16 + (_pulseController.value * 0.22);

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: EsfSpacing.sm,
            vertical: EsfSpacing.xxs,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                scheme.primary,
                EsfColors.primary500,
              ],
            ),
            borderRadius: EsfRadius.capsuleAll,
            boxShadow: [
              BoxShadow(
                color: EsfColors.warning.withValues(alpha: glowAlpha),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.workspace_premium_rounded,
                size: EsfSizes.iconSm,
                color: Color(0xFFFFE082),
              ),
              const SizedBox(width: EsfSpacing.xxs),
              Text(
                'قهرمان ۵+ مقام',
                style: EsfTypography.caption.copyWith(
                  color: EsfColors.neutral0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
