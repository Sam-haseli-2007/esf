import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/esf_radius.dart';
import '../../../../core/theme/esf_sizes.dart';
import '../../../../core/theme/esf_spacing.dart';
import '../../../../core/theme/esf_typography.dart';

class InquiryPlateCard extends StatelessWidget {
  const InquiryPlateCard({
    super.key,
    required this.countryController,
    required this.yearController,
    required this.serialController,
    required this.noteController,
    required this.enabled,
    required this.isLoading,
    required this.onSubmit,
    this.errorText,
  });

  final TextEditingController countryController;
  final TextEditingController yearController;
  final TextEditingController serialController;
  final TextEditingController noteController;
  final bool enabled;
  final bool isLoading;
  final VoidCallback onSubmit;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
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
            'مشخصات پلاک کبوتر',
            style: EsfTypography.h3.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.xxs),
          Text(
            'فرمت استاندارد: کد کشور (IR) + سال (مثلاً 2026) + عدد ۷ رقمی',
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: EsfSpacing.md),

          // ── ردیف پلاک: کشور + سال + عدد ۷ رقمی ──
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                SizedBox(
                  width: 68,
                  child: _PlateSegmentField(
                    controller: countryController,
                    hint: 'IR',
                    enabled: enabled && !isLoading,
                    maxLength: 3,
                    textCapitalization: TextCapitalization.characters,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                    ],
                  ),
                ),
                const SizedBox(width: EsfSpacing.xs),
                SizedBox(
                  width: 82,
                  child: _PlateSegmentField(
                    controller: yearController,
                    hint: '2026',
                    enabled: enabled && !isLoading,
                    maxLength: 4,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                  ),
                ),
                const SizedBox(width: EsfSpacing.xs),
                Expanded(
                  child: _PlateSegmentField(
                    controller: serialController,
                    hint: '1234567',
                    enabled: enabled && !isLoading,
                    maxLength: 7,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    onSubmitted: (_) => onSubmit(),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: EsfSpacing.sm),

          // ── محل یا توضیح کوتاه یافت شدن پرنده (اختیاری) ──
          Container(
            height: EsfSizes.inputHeight,
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: EsfRadius.mdAll,
              border: Border.all(color: scheme.outlineVariant),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: noteController,
              enabled: enabled && !isLoading,
              style: EsfTypography.bodySmall.copyWith(color: scheme.onSurface),
              decoration: InputDecoration(
                hintText: 'محل یا توضیح کوتاه (اختیاری، مثلاً: خمینی‌شهر)',
                hintStyle: EsfTypography.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                prefixIcon: Icon(
                  Icons.place_outlined,
                  size: EsfSizes.iconMd,
                  color: scheme.onSurfaceVariant,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: EsfSpacing.sm,
                ),
              ),
            ),
          ),

          if (errorText != null) ...[
            const SizedBox(height: EsfSpacing.xs),
            Text(
              errorText!,
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.error,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],

          const SizedBox(height: EsfSpacing.md),

          SizedBox(
            height: EsfSizes.buttonLargeHeight,
            child: FilledButton.icon(
              onPressed: (!enabled || isLoading) ? null : onSubmit,
              icon: const Icon(Icons.radar_rounded, size: EsfSizes.iconMd),
              label: Text(
                isLoading ? 'در حال استعلام...' : 'ثبت و استعلام پلاک',
                style: EsfTypography.button,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlateSegmentField extends StatelessWidget {
  const _PlateSegmentField({
    required this.controller,
    required this.hint,
    required this.enabled,
    required this.maxLength,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters = const [],
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String hint;
  final bool enabled;
  final int maxLength;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter> inputFormatters;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: EsfSizes.inputHeight,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(color: scheme.outlineVariant),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        enabled: enabled,
        maxLength: maxLength,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        textAlign: TextAlign.center,
        onSubmitted: onSubmitted,
        style: EsfTypography.body.copyWith(
          color: scheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          counterText: '',
          hintText: hint,
          hintStyle: EsfTypography.bodySmall.copyWith(
            color: scheme.onSurfaceVariant,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: EsfSpacing.xxs),
        ),
      ),
    );
  }
}