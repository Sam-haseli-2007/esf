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

class RaceCard extends StatelessWidget {
  const RaceCard({
    super.key,
    required this.race,
    required this.index,
    required this.onTap,
  });

  final RaceEvent race;
  final int index;
  final VoidCallback onTap;

  Color _statusColor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    switch (race.status) {
      case RaceStatus.live:
        return EsfColors.success;
      case RaceStatus.upcoming:
        return EsfColors.warning;
      case RaceStatus.finished:
        return scheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final statusTint = _statusColor(context);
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: EsfSpacing.sm,
                          vertical: EsfSpacing.xxs,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: EsfRadius.capsuleAll,
                        ),
                        child: Text(
                          race.clubName ?? race.scope.label,
                          style: EsfTypography.caption.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: EsfSpacing.sm,
                          vertical: EsfSpacing.xxs,
                        ),
                        decoration: BoxDecoration(
                          color: statusTint.withValues(alpha: 0.14),
                          borderRadius: EsfRadius.capsuleAll,
                        ),
                        child: Text(
                          race.status.label,
                          style: EsfTypography.caption.copyWith(
                            color: statusTint,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: EsfSpacing.sm),
                  Text(
                    race.title,
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: EsfSpacing.xxs),
                  Row(
                    children: [
                      Icon(
                        Icons.place_outlined,
                        size: EsfSizes.iconSm,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: EsfSpacing.xxs),
                      Expanded(
                        child: Text(
                          'مبدا رهاسازی: ${race.releaseOriginName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: EsfTypography.bodySmall.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: EsfSpacing.lg),
                  Row(
                    children: [
                      _MiniStat(
                        icon: Icons.straighten_rounded,
                        text:
                            '${toPersianDigits('${race.minDistanceKm.round()}')} تا ${toPersianDigits('${race.maxDistanceKm.round()}')} کم',
                      ),
                      const SizedBox(width: EsfSpacing.md),
                      _MiniStat(
                        icon: Icons.groups_outlined,
                        text:
                            '${toPersianDigits('${race.participantsTrainersCount}')} مربی',
                      ),
                      const SizedBox(width: EsfSpacing.md),
                      _MiniStat(
                        icon: Icons.flutter_dash_rounded,
                        text:
                            '${toPersianDigits('${race.participantsBirdsCount}')} کبوتر',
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

class _MiniStat extends StatelessWidget {
  const _MiniStat({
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
        Icon(icon, size: EsfSizes.iconSm, color: scheme.primary),
        const SizedBox(width: EsfSpacing.xxs),
        Text(
          text,
          style: EsfTypography.caption.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}