import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_shadows.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';

class LoftSummaryHeader extends StatelessWidget {
  const LoftSummaryHeader({
    super.key,
    required this.owner,
    required this.totalCount,
    required this.titledCount,
    required this.eliteCount,
  });

  final LoftOwnerSummary owner;
  final int totalCount;
  final int titledCount;
  final int eliteCount;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final initial = owner.trainerName.trim().isEmpty
        ? 'م'
        : owner.trainerName.trim().characters.first;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.xlAll,
        border: Border.all(color: scheme.outlineVariant),
        boxShadow: isDark ? EsfShadows.none : EsfShadows.subtle,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── ردیف اطلاعات مربی و آواتار ──
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.primaryContainer,
                  border: Border.all(
                    color: scheme.primary.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: owner.avatarUrl != null &&
                        owner.avatarUrl!.trim().isNotEmpty
                    ? Image.network(
                        owner.avatarUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Center(
                          child: Text(
                            initial,
                            style: EsfTypography.h2.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                        ),
                      )
                    : Center(
                        child: Text(
                          initial,
                          style: EsfTypography.h2.copyWith(
                            color: scheme.primary,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: EsfSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      owner.trainerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EsfTypography.h2.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      owner.clubName != null
                          ? '${owner.loftName} • ${owner.clubName}'
                          : owner.loftName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: EsfSpacing.md),

          // ── ۳ کارت آمار انیمیشنی ──
          Row(
            children: [
              Expanded(
                child: _AnimatedStatBox(
                  label: 'کل پرنده‌ها',
                  value: totalCount,
                  icon: Icons.flutter_dash_rounded,
                  highlight: false,
                ),
              ),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: _AnimatedStatBox(
                  label: 'مقام‌دارها',
                  value: titledCount,
                  icon: Icons.emoji_events_rounded,
                  highlight: true,
                ),
              ),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: _AnimatedStatBox(
                  label: 'بج ۵+ قهرمانی',
                  value: eliteCount,
                  icon: Icons.workspace_premium_rounded,
                  highlight: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedStatBox extends StatelessWidget {
  const _AnimatedStatBox({
    required this.label,
    required this.value,
    required this.icon,
    required this.highlight,
  });

  final String label;
  final int value;
  final IconData icon;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = EsfMotion.resolve(context, EsfMotion.emphasized);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: EsfSpacing.xs,
        vertical: EsfSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: highlight
            ? scheme.primaryContainer.withValues(alpha: 0.55)
            : scheme.surface,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(
          color: highlight
              ? scheme.primary.withValues(alpha: 0.25)
              : scheme.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: EsfSizes.iconMd,
            color: highlight ? scheme.primary : scheme.onSurfaceVariant,
          ),
          const SizedBox(height: EsfSpacing.xxs),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: value.toDouble()),
            duration: duration,
            curve: EsfMotion.enter,
            builder: (context, animatedVal, _) {
              return Text(
                toPersianDigits('${animatedVal.round()}'),
                style: EsfTypography.h2.copyWith(
                  color: highlight ? scheme.primary : scheme.onSurface,
                ),
              );
            },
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