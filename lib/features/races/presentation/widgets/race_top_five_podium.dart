import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_shadows.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/races/domain/models/race_models.dart';

class RaceTopFivePodium extends StatelessWidget {
  const RaceTopFivePodium({
    super.key,
    required this.topFive,
  });

  final List<RaceBirdResult> topFive;

  Color _rankAccent(BuildContext context, int rank) {
    final scheme = Theme.of(context).colorScheme;
    switch (rank) {
      case 1:
        return const Color(0xFFD4A017); // طلایی
      case 2:
        return const Color(0xFF8E9AAF); // نقره‌ای
      case 3:
        return const Color(0xFFB87333); // برنزی
      default:
        return scheme.primary;
    }
  }

  String _rankTitle(int rank) {
    switch (rank) {
      case 1:
        return 'مقام اول';
      case 2:
        return 'مقام دوم';
      case 3:
        return 'مقام سوم';
      case 4:
        return 'مقام چهارم';
      case 5:
        return 'مقام پنجم';
      default:
        return 'رتبه ${toPersianDigits('$rank')}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;

    if (topFive.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(
              Icons.workspace_premium_rounded,
              size: EsfSizes.iconLg,
              color: EsfColors.warning,
            ),
            const SizedBox(width: EsfSpacing.xs),
            Text(
              'پنج کبوتر برتر مسابقه',
              style: EsfTypography.h3.copyWith(color: scheme.onSurface),
            ),
          ],
        ),
        const SizedBox(height: EsfSpacing.sm),
        for (var i = 0; i < topFive.length; i++)
          _AnimatedTopBirdCard(
            bird: topFive[i],
            index: i,
            accentColor: _rankAccent(context, topFive[i].rank),
            rankLabel: _rankTitle(topFive[i].rank),
            isDark: isDark,
          ),
      ],
    );
  }
}

class _AnimatedTopBirdCard extends StatelessWidget {
  const _AnimatedTopBirdCard({
    required this.bird,
    required this.index,
    required this.accentColor,
    required this.rankLabel,
    required this.isDark,
  });

  final RaceBirdResult bird;
  final int index;
  final Color accentColor;
  final String rankLabel;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = EsfMotion.resolve(
      context,
      Duration(milliseconds: 280 + (index * 80)),
    );
    final isChampion = bird.rank == 1;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: EsfMotion.enter,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset((1 - t) * 18, 0),
            child: Transform.scale(
              scale: 0.96 + (0.04 * t),
              child: child,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: EsfSpacing.sm),
        padding: const EdgeInsets.all(EsfSpacing.md),
        decoration: BoxDecoration(
          color: isChampion
              ? scheme.primaryContainer.withValues(alpha: 0.55)
              : scheme.surfaceContainerLowest,
          borderRadius: EsfRadius.lgAll,
          border: Border.all(
            color: accentColor.withValues(alpha: isChampion ? 0.75 : 0.45),
            width: isChampion ? 1.6 : 1.2,
          ),
          boxShadow: isDark ? EsfShadows.none : EsfShadows.subtle,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                // ── مدال رتبه ۱ تا ۵ ──
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.16),
                    borderRadius: EsfRadius.mdAll,
                    border: Border.all(color: accentColor),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        bird.rank <= 3
                            ? Icons.emoji_events_rounded
                            : Icons.military_tech_rounded,
                        size: EsfSizes.iconMd,
                        color: accentColor,
                      ),
                      Text(
                        toPersianDigits('${bird.rank}'),
                        style: EsfTypography.caption.copyWith(
                          color: accentColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: EsfSpacing.sm),

                // ── نام کبوتر و مربی ──
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: EsfSpacing.xs,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: accentColor.withValues(alpha: 0.16),
                              borderRadius: EsfRadius.capsuleAll,
                            ),
                            child: Text(
                              rankLabel,
                              style: EsfTypography.caption.copyWith(
                                color: accentColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: EsfSpacing.xs),
                          Expanded(
                            child: Text(
                              bird.pigeonName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: EsfTypography.h3.copyWith(
                                color: scheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'مربی: ${bird.trainerName} (${bird.clubName})',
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

            // ── سرعت متوسط، پلاک و ساعت ثبت ──
            Wrap(
              spacing: EsfSpacing.xs,
              runSpacing: EsfSpacing.xs,
              children: [
                _BadgeDetail(
                  icon: Icons.speed_rounded,
                  label:
                      'سرعت: ${toPersianDigits(bird.averageSpeedMpm.toStringAsFixed(1))} m/min',
                  highlighted: true,
                ),
                _BadgeDetail(
                  icon: Icons.tag_rounded,
                  label: bird.plateCode,
                ),
                _BadgeDetail(
                  icon: Icons.schedule_rounded,
                  label: 'ثبت: ${toPersianDigits(bird.arrivalTimeLabel)}',
                ),
                _BadgeDetail(
                  icon: Icons.straighten_rounded,
                  label:
                      'مسافت: ${toPersianDigits(bird.distanceKm.toStringAsFixed(1))} کم',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeDetail extends StatelessWidget {
  const _BadgeDetail({
    required this.icon,
    required this.label,
    this.highlighted = false,
  });

  final IconData icon;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: EsfSpacing.xs,
        vertical: EsfSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: highlighted ? scheme.primaryContainer : scheme.surface,
        borderRadius: EsfRadius.smAll,
        border: Border.all(
          color: highlighted
              ? scheme.primary.withValues(alpha: 0.35)
              : scheme.outlineVariant,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: EsfSizes.iconSm,
            color: highlighted ? scheme.primary : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: EsfSpacing.xxs),
          Text(
            label,
            style: EsfTypography.caption.copyWith(
              color: highlighted ? scheme.primary : scheme.onSurface,
              fontWeight: highlighted ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}