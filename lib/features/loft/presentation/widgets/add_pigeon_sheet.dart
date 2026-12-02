import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/loft/presentation/pages/qr_plate_scanner_page.dart';

class AddPigeonSheet extends StatefulWidget {
  const AddPigeonSheet({
    super.key,
    required this.onSubmit,
  });

  final Future<void> Function(NewPigeonInput input) onSubmit;

  static Future<void> show(
    BuildContext context, {
    required Future<void> Function(NewPigeonInput input) onSubmit,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddPigeonSheet(onSubmit: onSubmit),
    );
  }

  @override
  State<AddPigeonSheet> createState() => _AddPigeonSheetState();
}

class _AddPigeonSheetState extends State<AddPigeonSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _breedController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _countryController =
      TextEditingController(text: 'IR');
  final TextEditingController _yearController =
      TextEditingController(text: '2026');
  final TextEditingController _serialController = TextEditingController();

  PigeonGender _selectedGender = PigeonGender.male;
  PigeonCategory _selectedCategory = PigeonCategory.racer;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _colorController.dispose();
    _countryController.dispose();
    _yearController.dispose();
    _serialController.dispose();
    super.dispose();
  }

  Future<void> _openQrScanner() async {
    final scannedValue = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => const QrPlateScannerPage(),
      ),
    );

    if (!mounted || scannedValue == null || scannedValue.trim().isEmpty) {
      return;
    }

    final parsed = PigeonPlateValidator.parse(scannedValue);
    setState(() {
      _errorText = null;
      if (parsed != null) {
        _countryController.text = parsed.countryCode;
        _yearController.text = '${parsed.year}';
        _serialController.text = parsed.serialNumber;
      } else {
        final digitsOnly = scannedValue.replaceAll(RegExp(r'\D'), '');
        if (digitsOnly.length >= 7) {
          _serialController.text = digitsOnly.substring(digitsOnly.length - 7);
        } else {
          _serialController.text = scannedValue.trim();
        }
      }
    });
  }

  Future<void> _handleSave() async {
    final name = _nameController.text.trim();
    final breed = _breedController.text.trim();
    final color = _colorController.text.trim();

    if (name.isEmpty || breed.isEmpty || color.isEmpty) {
      setState(() {
        _errorText = 'نام، نژاد و رنگ پرنده را کامل وارد کنید.';
      });
      return;
    }

    final rawPlate =
        '${_countryController.text.trim()}-${_yearController.text.trim()}-${_serialController.text.trim()}';
    final parsedPlate = PigeonPlateValidator.parse(rawPlate);

    if (parsedPlate == null) {
      setState(() {
        _errorText =
            'پلاک معتبر نیست. کد کشور، سال ۴ رقمی و شماره دقیقاً ۷ رقمی را وارد کنید.';
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await widget.onSubmit(
        NewPigeonInput(
          name: name,
          breed: breed,
          color: color,
          plate: parsedPlate,
          gender: _selectedGender,
          category: _selectedCategory,
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorText = 'خطا در ذخیره کبوتر. دوباره تلاش کنید.';
      });
    }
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
              // ── دستگیره بالای شیت ──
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
                'افزودن پرنده جدید به لافت',
                style: EsfTypography.h2.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: EsfSpacing.md),

              // ── نام، نژاد و رنگ ──
              _InputBox(
                controller: _nameController,
                hint: 'نام کبوتر (مثلاً: عقاب زاینده‌رود)',
                icon: Icons.badge_outlined,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _InputBox(
                      controller: _breedController,
                      hint: 'نژاد (مثلاً: جانسن)',
                      icon: Icons.pets_rounded,
                      enabled: !_isSaving,
                    ),
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  Expanded(
                    child: _InputBox(
                      controller: _colorController,
                      hint: 'رنگ (مثلاً: سبز پولکی)',
                      icon: Icons.palette_outlined,
                      enabled: !_isSaving,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: EsfSpacing.md),

              // ── پلاک کبوتر + دکمه اسکن QR پیگو ──
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'شماره پلاک (کشور • سال • عدد ۷ رقمی)',
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _isSaving ? null : _openQrScanner,
                    icon: const Icon(
                      Icons.qr_code_scanner_rounded,
                      size: EsfSizes.iconMd,
                    ),
                    label: Text(
                      'اسکن QR',
                      style: EsfTypography.caption.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: EsfSpacing.xxs),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  children: [
                    SizedBox(
                      width: 66,
                      child: _PlateBox(
                        controller: _countryController,
                        hint: 'IR',
                        maxLength: 3,
                        enabled: !_isSaving,
                        textCapitalization: TextCapitalization.characters,
                        formatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                        ],
                      ),
                    ),
                    const SizedBox(width: EsfSpacing.xs),
                    SizedBox(
                      width: 80,
                      child: _PlateBox(
                        controller: _yearController,
                        hint: '2026',
                        maxLength: 4,
                        enabled: !_isSaving,
                        keyboardType: TextInputType.number,
                        formatters: [FilteringTextInputFormatter.digitsOnly],
                      ),
                    ),
                    const SizedBox(width: EsfSpacing.xs),
                    Expanded(
                      child: _PlateBox(
                        controller: _serialController,
                        hint: '1234567',
                        maxLength: 7,
                        enabled: !_isSaving,
                        keyboardType: TextInputType.number,
                        formatters: [FilteringTextInputFormatter.digitsOnly],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: EsfSpacing.md),

              // ── انتخاب جنسیت (نر / ماده / نامشخص) ──
              Text(
                'جنسیت پرنده',
                style: EsfTypography.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: EsfSpacing.xs),
              Row(
                children: [
                  for (final gender in PigeonGender.values)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          end: gender == PigeonGender.unknown
                              ? 0
                              : EsfSpacing.xs,
                        ),
                        child: _SelectableOptionCard(
                          label: gender.label,
                          icon: gender == PigeonGender.male
                              ? Icons.male_rounded
                              : (gender == PigeonGender.female
                                  ? Icons.female_rounded
                                  : Icons.help_outline_rounded),
                          selected: _selectedGender == gender,
                          onTap: _isSaving
                              ? null
                              : () {
                                  HapticFeedback.selectionClick()
                                      .catchError((Object _) {});
                                  setState(() => _selectedGender = gender);
                                },
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: EsfSpacing.md),

              // ── انتخاب وضعیت (مسابقه‌دهنده / مولد / جوجه) ──
              Text(
                'نقش و وضعیت در لافت',
                style: EsfTypography.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: EsfSpacing.xs),
              Row(
                children: [
                  for (final category in PigeonCategory.values)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          end: category == PigeonCategory.squab
                              ? 0
                              : EsfSpacing.xs,
                        ),
                        child: _SelectableOptionCard(
                          label: category.label,
                          icon: category == PigeonCategory.racer
                              ? Icons.flight_takeoff_rounded
                              : (category == PigeonCategory.breeder
                                  ? Icons.favorite_border_rounded
                                  : Icons.egg_alt_outlined),
                          selected: _selectedCategory == category,
                          onTap: _isSaving
                              ? null
                              : () {
                                  HapticFeedback.selectionClick()
                                      .catchError((Object _) {});
                                  setState(() => _selectedCategory = category);
                                },
                        ),
                      ),
                    ),
                ],
              ),

              if (_errorText != null) ...[
                const SizedBox(height: EsfSpacing.sm),
                Text(
                  _errorText!,
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.error,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],

              const SizedBox(height: EsfSpacing.lg),

              SizedBox(
                height: EsfSizes.buttonLargeHeight,
                child: FilledButton.icon(
                  onPressed: _isSaving ? null : _handleSave,
                  icon: const Icon(Icons.check_rounded, size: EsfSizes.iconMd),
                  label: Text(
                    _isSaving ? 'در حال ثبت...' : 'ثبت پرنده در لافت',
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

class _InputBox extends StatelessWidget {
  const _InputBox({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.enabled,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool enabled;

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
        style: EsfTypography.bodySmall.copyWith(color: scheme.onSurface),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: EsfTypography.caption.copyWith(
            color: scheme.onSurfaceVariant,
          ),
          prefixIcon: Icon(
            icon,
            size: EsfSizes.iconMd,
            color: scheme.onSurfaceVariant,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: EsfSpacing.sm),
        ),
      ),
    );
  }
}

class _PlateBox extends StatelessWidget {
  const _PlateBox({
    required this.controller,
    required this.hint,
    required this.maxLength,
    required this.enabled,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.formatters = const [],
  });

  final TextEditingController controller;
  final String hint;
  final int maxLength;
  final bool enabled;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter> formatters;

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
        inputFormatters: formatters,
        textAlign: TextAlign.center,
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
        ),
      ),
    );
  }
}

class _SelectableOptionCard extends StatelessWidget {
  const _SelectableOptionCard({
    required this.label,
    required this.icon,
    required this.selected,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = EsfMotion.resolve(context, EsfMotion.fast);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: duration,
        curve: EsfMotion.curve,
        padding: const EdgeInsets.symmetric(
          vertical: EsfSpacing.sm,
          horizontal: EsfSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: selected ? scheme.primaryContainer : scheme.surface,
          borderRadius: EsfRadius.mdAll,
          border: Border.all(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: EsfSizes.iconMd,
              color: selected ? scheme.primary : scheme.onSurfaceVariant,
            ),
            const SizedBox(height: EsfSpacing.xxs),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: EsfTypography.caption.copyWith(
                color: selected ? scheme.primary : scheme.onSurface,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}