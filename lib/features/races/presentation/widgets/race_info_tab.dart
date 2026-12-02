import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/races/domain/models/race_models.dart';

class RaceInfoTab extends StatelessWidget {
  const RaceInfoTab({
    super.key,
    required this.race,
  });

  final RaceEvent race;

  Future<void> _openExternalMap(BuildContext context, Uri uri) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('اپلیکیشن نقشه روی دستگاه نصب نیست یا باز نشد.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final lat = race.releaseLat;
    final lng = race.releaseLng;

    final neshanUri = Uri.parse('https://neshan.org/maps/#c$lat-$lng-14z-0p');
    final baladUri = Uri.parse('https://balad.ir/location?latitude=$lat&longitude=$lng&zoom=14');
    final geoUri = Uri.parse('geo:$lat,$lng?q=$lat,$lng(${Uri.encodeComponent(race.releaseOriginName)})');

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      children: [
        // ── کارت مشخصات فنی مسابقه ──
        Container(
          padding: const EdgeInsets.all(EsfSpacing.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLowest,
            borderRadius: EsfRadius.lgAll,
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'جزئیات رسمی مسابقه',
                style: EsfTypography.h3.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: EsfSpacing.md),
              _InfoLine(
                icon: Icons.place_outlined,
                label: 'مبدا رهاسازی',
                value: race.releaseOriginName,
              ),
              _InfoLine(
                icon: Icons.event_outlined,
                label: 'زمان رهاسازی',
                value: race.releaseDateLabel,
              ),
              _InfoLine(
                icon: Icons.south_west_rounded,
                label: 'فاصله حداقلی تا لافت‌ها',
                value:
                    '${toPersianDigits(race.minDistanceKm.toStringAsFixed(1))} کیلومتر',
              ),
              _InfoLine(
                icon: Icons.north_east_rounded,
                label: 'فاصله حداکثری تا لافت‌ها',
                value:
                    '${toPersianDigits(race.maxDistanceKm.toStringAsFixed(1))} کیلومتر',
              ),
              _InfoLine(
                icon: Icons.groups_outlined,
                label: 'تعداد مربی شرکت‌کننده',
                value: '${toPersianDigits('${race.participantsTrainersCount}')} مربی',
              ),
              _InfoLine(
                icon: Icons.flutter_dash_rounded,
                label: 'تعداد پرنده شرکت‌کننده',
                value: '${toPersianDigits('${race.participantsBirdsCount}')} کبوتر',
              ),
            ],
          ),
        ),

        const SizedBox(height: EsfSpacing.md),

        // ── کارت نقشه مبدا رهاسازی (نشان / بلد / نقشه گوشی) ──
        Container(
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
                  Icon(
                    Icons.map_outlined,
                    size: EsfSizes.iconLg,
                    color: scheme.primary,
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  Text(
                    'موقعیت مبدا رهاسازی روی نقشه',
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                ],
              ),
              const SizedBox(height: EsfSpacing.sm),

              // پیش‌نمایش گرافیکی مختصات رهاسازی
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: EsfRadius.mdAll,
                  border: Border.all(
                    color: scheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: EsfSizes.iconHuge,
                      color: scheme.primary,
                    ),
                    const SizedBox(height: EsfSpacing.xxs),
                    Text(
                      race.releaseOriginName,
                      style: EsfTypography.body.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        '${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}',
                        style: EsfTypography.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: EsfSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _openExternalMap(context, neshanUri),
                      icon: const Icon(Icons.navigation_outlined, size: 18),
                      label: const Text('باز کردن در نشان'),
                    ),
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _openExternalMap(context, baladUri),
                      icon: const Icon(Icons.explore_outlined, size: 18),
                      label: const Text('باز کردن در بلد'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: EsfSpacing.xs),
              FilledButton.tonalIcon(
                onPressed: () => _openExternalMap(context, geoUri),
                icon: const Icon(Icons.map_rounded, size: 18),
                label: const Text('مسیریابی با نقشه پیش‌فرض گوشی'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: EsfSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: EsfSizes.iconMd, color: scheme.primary),
          const SizedBox(width: EsfSpacing.xs),
          Text(
            '$label: ',
            style: EsfTypography.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}