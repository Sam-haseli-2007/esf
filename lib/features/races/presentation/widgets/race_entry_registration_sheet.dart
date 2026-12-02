import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/races/domain/models/race_entry_models.dart';

class RaceEntryRegistrationSheet extends StatefulWidget {
  const RaceEntryRegistrationSheet({
    super.key,
    required this.availableBirds,
    required this.initialSelectedIds,
    required this.feePerBirdRial,
    required this.onSave,
  });

  final List<LoftPigeon> availableBirds;
  final Set<String> initialSelectedIds;
  final int feePerBirdRial;
  final Future<void> Function(List<LoftPigeon> selectedBirds) onSave;

  static Future<void> show(
    BuildContext context, {
    required List<LoftPigeon> availableBirds,
    required Set<String> initialSelectedIds,
    required int feePerBirdRial,
    required Future<void> Function(List<LoftPigeon> selectedBirds) onSave,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RaceEntryRegistrationSheet(
        availableBirds: availableBirds,
        initialSelectedIds: initialSelectedIds,
        feePerBirdRial: feePerBirdRial,
        onSave: onSave,
      ),
    );
  }

  @override
  State<RaceEntryRegistrationSheet> createState() =>
      _RaceEntryRegistrationSheetState();
}

class _RaceEntryRegistrationSheetState
    extends State<RaceEntryRegistrationSheet> {
  late final Set<String> _selectedIds = {...widget.initialSelectedIds};
  bool _isSaving = false;

  int get _totalRial => _selectedIds.length * widget.feePerBirdRial;

  Future<void> _handleConfirm() async {
    final chosen = widget.availableBirds
        .where((b) => _selectedIds.contains(b.id))
        .toList();

    setState(() => _isSaving = true);
    try {
      await widget.onSave(chosen);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Widget _buildBirdTile(BuildContext context, LoftPigeon bird) {
    final scheme = Theme.of(context).colorScheme;
    final isChecked = _selectedIds.contains(bird.id);

    return Container(
      margin: const EdgeInsets.only(bottom: EsfSpacing.xs),
      decoration: BoxDecoration(
        color: isChecked
            ? scheme.primaryContainer.withValues(alpha: 0.45)
            : scheme.surface,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(
          color: isChecked ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      child: CheckboxListTile(
        value: isChecked,
        onChanged: _isSaving
            ? null
            : (checked) {
                setState(() {
                  if (checked == true) {
                    _selectedIds.add(bird.id);
                  } else {
                    _selectedIds.remove(bird.id);
                  }
                });
              },
        title: Text(
          bird.name,
          style: EsfTypography.bodySmall.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          '${bird.plateCode} • ${bird.breed}',
          style: EsfTypography.caption.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final viewInsets = MediaQuery.viewInsetsOf(context).bottom;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        margin: const EdgeInsets.all(EsfSpacing.sm),
        padding: EdgeInsets.fromLTRB(
          EsfSpacing.lg,
          EsfSpacing.md,
          EsfSpacing.lg,
          EsfSpacing.lg + viewInsets,
        ),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLowest,
          borderRadius: EsfRadius.xlAll,
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: scheme.outline,
                    borderRadius: EsfRadius.capsuleAll,
                  ),
                ),
              ),
              const SizedBox(height: EsfSpacing.md),
              Text(
                'ثبت کبوترهای شرکت‌کننده در مسابقه',
                style: EsfTypography.h2.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: EsfSpacing.xxs),
              Text(
                'کبوترانی که قصد اعزام دارید انتخاب کنید تا تعداد و پلاک آن‌ها برای مدیریت سودو ثبت شود.',
                style: EsfTypography.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: EsfSpacing.md),
              for (final bird in widget.availableBirds)
                _buildBirdTile(context, bird),
              const SizedBox(height: EsfSpacing.sm),
              Container(
                padding: const EdgeInsets.all(EsfSpacing.sm),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withValues(alpha: 0.55),
                  borderRadius: EsfRadius.mdAll,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'تعداد کبوتر انتخاب‌شده: ${toPersianDigits('${_selectedIds.length}')} کبوتر',
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'جمع هزینه بر اساس تعداد کبوتر: ${RaceEntryPricing.formatTotalRial(_totalRial)} (${RaceEntryPricing.formatTotalToman(_totalRial)})',
                      style: EsfTypography.caption.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: EsfSpacing.lg),
              SizedBox(
                height: EsfSizes.buttonLargeHeight,
                child: FilledButton.icon(
                  onPressed: _isSaving ? null : _handleConfirm,
                  icon: const Icon(Icons.check_rounded, size: EsfSizes.iconMd),
                  label: Text(
                    _isSaving ? 'در حال ثبت...' : 'ثبت لیست کبوترها',
                    style: EsfTypography.button,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}