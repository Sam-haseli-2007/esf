import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/charter/domain/models/charter_models.dart';

class CharterArticleCard extends StatelessWidget {
  const CharterArticleCard({
    super.key,
    required this.article,
    required this.index,
  });

  final CharterArticle article;
  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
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
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: EsfSpacing.xs,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: EsfRadius.smAll,
                  ),
                  child: Text(
                    'ماده ${toPersianDigits('${article.articleNumber}')}',
                    style: EsfTypography.caption.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: EsfSpacing.xs),
                Expanded(
                  child: Text(
                    article.chapterTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Icon(
                  Icons.gavel_outlined,
                  size: EsfSizes.iconSm,
                  color: scheme.primary,
                ),
              ],
            ),
            const SizedBox(height: EsfSpacing.xs),
            Text(
              article.title,
              style: EsfTypography.h3.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(height: EsfSpacing.xxs),
            Text(
              article.body,
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurface,
                height: 1.75,
              ),
            ),
          ],
        ),
      ),
    );
  }
}