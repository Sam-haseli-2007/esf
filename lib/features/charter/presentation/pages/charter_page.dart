import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/charter/data/mock_charter_repository.dart';
import 'package:esf/features/charter/domain/models/charter_models.dart';
import 'package:esf/features/charter/domain/repositories/charter_repository.dart';
import 'package:esf/features/charter/presentation/widgets/charter_article_card.dart';
import 'package:esf/features/charter/presentation/widgets/charter_audio_card.dart';

class CharterPage extends StatefulWidget {
  const CharterPage({
    super.key,
    this.repository,
  });

  final CharterRepository? repository;

  @override
  State<CharterPage> createState() => _CharterPageState();
}

class _CharterPageState extends State<CharterPage> {
  late final CharterRepository _repository =
      widget.repository ?? MockCharterRepository();

  ClubCharterData? _charter;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCharter();
  }

  Future<void> _loadCharter() async {
    setState(() => _isLoading = true);
    final data = await _repository.getCharter();
    if (!mounted) return;
    setState(() {
      _charter = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final charter = _charter;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('اساس‌نامه کلوپ و مجمع'),
        ),
        body: _isLoading || charter == null
            ? const Center(
                child: EsfBirdLoader(label: 'در حال بارگذاری اساس‌نامه...'),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  EsfSpacing.pageHorizontal,
                  EsfSpacing.md,
                  EsfSpacing.pageHorizontal,
                  EsfSpacing.xxl,
                ),
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: EsfSpacing.sm,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: EsfRadius.capsuleAll,
                        ),
                        child: Text(
                          charter.versionLabel,
                          style: EsfTypography.caption.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: EsfSpacing.xs),
                      Expanded(
                        child: Text(
                          charter.lastUpdatedLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: EsfTypography.caption.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: EsfSpacing.md),

                  // ── ویس چنددقیقه‌ای اساس‌نامه ──
                  CharterAudioCard(track: charter.audioTrack),

                  const SizedBox(height: EsfSpacing.lg),

                  Text(
                    'مواد اساس‌نامه',
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: EsfSpacing.sm),

                  for (var i = 0; i < charter.articles.length; i++)
                    CharterArticleCard(
                      article: charter.articles[i],
                      index: i,
                    ),
                ],
              ),
      ),
    );
  }
}