import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';

class TrainerStarsCard extends StatelessWidget {
  const TrainerStarsCard({
    super.key,
    required this.championshipsCount,
    required this.titles,
  });

  final int championshipsCount;
  final List<TrainerChampionshipTitle> titles;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final visibleStars = championshipsCount.clamp(0, 10);

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.lgAll,
        border: Border.all(
          color: championshipsCount > 0
              ? scheme.primary.withValues(alpha: 0.4)
              : scheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.stars_rounded,
                size: EsfSizes.iconLg,
                color: Color(0xFFD4A017),
              ),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ستاره‌های قهرمانی مربی (${toPersianDigits('$championshipsCount')} قهرمانی)',
                      style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                    ),
                    Text(
                      'افتخارات فردی مربی در جدول مربیان (مجزا از مقام پرنده‌ها)',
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

          if (championshipsCount == 0)
            Text(
              'هنوز قهرمانی فردی برای این مربی ثبت نشده است.',
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else ...[
            // ── ردیف ستاره‌های انیمیشنی قهرمانی مربی ──
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: EsfSpacing.md,
                vertical: EsfSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.45),
                borderRadius: EsfRadius.mdAll,
              ),
              child: Wrap(
                spacing: EsfSpacing.xs,
                runSpacing: EsfSpacing.xs,
                alignment: WrapAlignment.center,
                children: [
                  for (var i = 0; i < visibleStars; i++)
                    _AnimatedChampionStar(index: i),
                ],
              ),
            ),

            if (titles.isNotEmpty) ...[
              const SizedBox(height: EsfSpacing.md),
              for (final item in titles)
                Padding(
                  padding: const EdgeInsets.only(bottom: EsfSpacing.xs),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: EsfSizes.iconMd,
                        color: Color(0xFFD4A017),
                      ),
                      const SizedBox(width: EsfSpacing.xs),
                      Expanded(
                        child: Text(
                          item.title,
                          style: EsfTypography.bodySmall.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: EsfSpacing.xs,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: EsfColors.warning.withValues(alpha: 0.14),
                          borderRadius: EsfRadius.capsuleAll,
                        ),
                        child: Text(
                          '${item.rankLabel} • ${item.yearLabel}',
                          style: EsfTypography.caption.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ],
      ),
    );
  }
}

class _AnimatedChampionStar extends StatelessWidget {
  const _AnimatedChampionStar({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final duration = EsfMotion.resolve(
      context,
      Duration(milliseconds: 260 + (index * 90)),
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutBack,
      builder: (context, t, child) {
        return Transform.scale(
          scale: t.clamp(0.0, 1.2),
          child: Opacity(
            opacity: t.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFD4A017).withValues(alpha: 0.16),
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFD4A017),
            width: 1.4,
          ),
        ),
        child: const Icon(
          Icons.star_rounded,
          size: EsfSizes.iconLg,
          color: Color(0xFFD4A017),
        ),
      ),
    );
  }
}