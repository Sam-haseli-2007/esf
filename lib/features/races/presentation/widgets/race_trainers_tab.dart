import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/races/domain/models/race_models.dart';

class RaceTrainersTab extends StatelessWidget {
  const RaceTrainersTab({
    super.key,
    required this.trainers,
  });

  final List<RaceTrainerResult> trainers;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (trainers.isEmpty) {
      return Center(
        child: Text(
          'جدول رتبه‌بندی مربی‌ها هنوز ثبت نشده است.',
          style: EsfTypography.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      itemCount: trainers.length,
      itemBuilder: (context, index) {
        final item = trainers[index];
        final isTopThree = item.rank <= 3;
        final duration = EsfMotion.resolve(
          context,
          Duration(milliseconds: 200 + (index.clamp(0, 6) * 50)),
        );

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: 1),
          duration: duration,
          curve: EsfMotion.enter,
          builder: (context, t, child) {
            return Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, (1 - t) * 12),
                child: child,
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: EsfSpacing.listItemGap),
            padding: const EdgeInsets.all(EsfSpacing.md),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLowest,
              borderRadius: EsfRadius.lgAll,
              border: Border.all(
                color: isTopThree
                    ? scheme.primary.withValues(alpha: 0.45)
                    : scheme.outlineVariant,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: isTopThree
                            ? scheme.primary
                            : scheme.primaryContainer,
                        borderRadius: EsfRadius.mdAll,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        toPersianDigits('${item.rank}'),
                        style: EsfTypography.h3.copyWith(
                          color: isTopThree ? scheme.onPrimary : scheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: EsfSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.trainerName,
                            style: EsfTypography.h3.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                          Text(
                            item.clubName,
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
                        vertical: EsfSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: EsfRadius.capsuleAll,
                      ),
                      child: Text(
                        'امتیاز: ${toPersianDigits(item.totalScore.toStringAsFixed(1))}',
                        style: EsfTypography.caption.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: EsfSpacing.sm),
                Row(
                  children: [
                    Icon(
                      Icons.flutter_dash_rounded,
                      size: EsfSizes.iconSm,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: EsfSpacing.xxs),
                    Text(
                      'برگشتی: ${toPersianDigits('${item.returnedBirdsCount}')} از ${toPersianDigits('${item.enteredBirdsCount}')} کبوتر',
                      style: EsfTypography.caption.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'بهترین سرعت: ${toPersianDigits(item.bestSpeedMpm.toStringAsFixed(1))} m/min',
                      style: EsfTypography.caption.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}