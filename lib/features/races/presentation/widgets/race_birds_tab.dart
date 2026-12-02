import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/races/domain/models/race_models.dart';
import 'package:esf/features/races/presentation/widgets/race_top_five_podium.dart';

class RaceBirdsTab extends StatelessWidget {
  const RaceBirdsTab({
    super.key,
    required this.results,
  });

  final List<RaceBirdResult> results;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (results.isEmpty) {
      return Center(
        child: Text(
          'هنوز رتبه‌بندی پرنده‌ها توسط سودو ثبت نشده است.',
          style: EsfTypography.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      );
    }

    final topFive = results.where((r) => r.rank <= 5).toList();
    final remaining = results.where((r) => r.rank > 5).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      children: [
        RaceTopFivePodium(topFive: topFive),

        if (remaining.isNotEmpty) ...[
          const SizedBox(height: EsfSpacing.md),
          Text(
            'سایر رتبه‌های ثبت‌شده',
            style: EsfTypography.h3.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.sm),
          for (final bird in remaining)
            Container(
              margin: const EdgeInsets.only(bottom: EsfSpacing.xs),
              padding: const EdgeInsets.all(EsfSpacing.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: EsfRadius.smAll,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      toPersianDigits('${bird.rank}'),
                      style: EsfTypography.body.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: EsfSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${bird.pigeonName} (${bird.plateCode})',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: EsfTypography.body.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'مربی: ${bird.trainerName}',
                          style: EsfTypography.caption.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.speed_rounded,
                            size: EsfSizes.iconSm,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            toPersianDigits(
                              bird.averageSpeedMpm.toStringAsFixed(1),
                            ),
                            style: EsfTypography.bodySmall.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'm/min',
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}