import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/charter/domain/models/charter_models.dart';
import 'package:esf/features/charter/presentation/widgets/charter_article_card.dart';
import 'package:esf/features/charter/presentation/widgets/charter_audio_card.dart';

class DisciplinaryCharterTab extends StatelessWidget {
  const DisciplinaryCharterTab({
    super.key,
    required this.audioTrack,
    required this.articles,
  });

  final CharterAudioTrack audioTrack;
  final List<CharterArticle> articles;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      children: [
        CharterAudioCard(track: audioTrack),
        const SizedBox(height: EsfSpacing.lg),
        Text(
          'مواد اساس‌نامه کمیته انضباطی',
          style: EsfTypography.h3.copyWith(color: scheme.onSurface),
        ),
        const SizedBox(height: EsfSpacing.sm),
        for (var i = 0; i < articles.length; i++)
          CharterArticleCard(
            article: articles[i],
            index: i,
          ),
      ],
    );
  }
}