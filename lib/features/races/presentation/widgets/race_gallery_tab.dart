import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/races/domain/models/race_models.dart';

class RaceGalleryTab extends StatelessWidget {
  const RaceGalleryTab({
    super.key,
    required this.race,
  });

  final RaceEvent race;

  void _openPhotoDialog(BuildContext context, RaceMediaItem item) {
    final scheme = Theme.of(context).colorScheme;
    showDialog<void>(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          backgroundColor: scheme.surfaceContainerLowest,
          shape: RoundedRectangleBorder(borderRadius: EsfRadius.lgAll),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(EsfRadius.lg),
                ),
                child: Image.network(
                  item.url,
                  height: 260,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => SizedBox(
                    height: 200,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: EsfSizes.iconHuge,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              if (item.caption != null)
                Padding(
                  padding: const EdgeInsets.all(EsfSpacing.md),
                  child: Text(
                    item.caption!,
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final photos = race.photos;
    final videos = race.videos;

    if (photos.isEmpty && videos.isEmpty) {
      return Center(
        child: Text(
          'تصویر یا ویدیویی برای این مسابقه توسط سودو ثبت نشده است.',
          style: EsfTypography.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      children: [
        if (photos.isNotEmpty) ...[
          Text(
            'تصاویر مسابقه (${toPersianDigits('${photos.length}')} از ۵)',
            style: EsfTypography.h3.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.sm),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: photos.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: EsfSpacing.xs,
              crossAxisSpacing: EsfSpacing.xs,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (context, index) {
              final photo = photos[index];
              return GestureDetector(
                onTap: () => _openPhotoDialog(context, photo),
                child: Container(
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerLowest,
                    borderRadius: EsfRadius.mdAll,
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        photo.url,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Icon(
                          Icons.image_outlined,
                          size: EsfSizes.iconXl,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      if (photo.caption != null)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(EsfSpacing.xs),
                            color: Colors.black.withValues(alpha: 0.55),
                            child: Text(
                              photo.caption!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: EsfTypography.caption.copyWith(
                                color: EsfColors.neutral0,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],

        if (videos.isNotEmpty) ...[
          const SizedBox(height: EsfSpacing.lg),
          Text(
            'ویدیوهای کوتاه رهاسازی و گزارش (${toPersianDigits('${videos.length}')} از ۲)',
            style: EsfTypography.h3.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.sm),
          for (final video in videos)
            Container(
              margin: const EdgeInsets.only(bottom: EsfSpacing.listItemGap),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.lgAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'پخش ویدیو: ${video.caption ?? 'کلیپ رسمی مسابقه'}',
                      ),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 165,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (video.thumbnailUrl != null)
                            Image.network(
                              video.thumbnailUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: scheme.primaryContainer,
                              ),
                            )
                          else
                            Container(color: scheme.primaryContainer),
                          Container(
                            color: Colors.black.withValues(alpha: 0.35),
                          ),
                          Center(
                            child: Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                size: EsfSizes.iconXl,
                                color: scheme.onPrimary,
                              ),
                            ),
                          ),
                          if (video.durationLabel != null)
                            Positioned(
                              left: EsfSpacing.sm,
                              bottom: EsfSpacing.sm,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: EsfSpacing.xs,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.7),
                                  borderRadius: EsfRadius.smAll,
                                ),
                                child: Text(
                                  video.durationLabel!,
                                  style: EsfTypography.caption.copyWith(
                                    color: EsfColors.neutral0,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (video.caption != null)
                      Padding(
                        padding: const EdgeInsets.all(EsfSpacing.md),
                        child: Text(
                          video.caption!,
                          style: EsfTypography.bodySmall.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}