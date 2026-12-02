import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class AuctionRequestSheet extends StatefulWidget {
  const AuctionRequestSheet({
    super.key,
    required this.onSubmit,
  });

  final Future<void> Function(NewAuctionRequestInput input) onSubmit;

  static Future<void> show(
    BuildContext context, {
    required Future<void> Function(NewAuctionRequestInput input) onSubmit,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AuctionRequestSheet(onSubmit: onSubmit),
    );
  }

  @override
  State<AuctionRequestSheet> createState() => _AuctionRequestSheetState();
}

class _AuctionRequestSheetState extends State<AuctionRequestSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _countryController =
      TextEditingController(text: 'IR');
  final TextEditingController _yearController =
      TextEditingController(text: '2026');
  final TextEditingController _serialController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  int _basePriceRial = 0;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    _yearController.dispose();
    _serialController.dispose();
    _descController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final name = _nameController.text.trim();
    final desc = _descController.text.trim();

    if (name.isEmpty || desc.isEmpty) {
      setState(() {
        _errorText = 'نام کبوتر و توضیحات مزایده را وارد کنید.';
      });
      return;
    }

    final rawPlate =
        '${_countryController.text.trim()}-${_yearController.text.trim()}-${_serialController.text.trim()}';
    final parsedPlate = PigeonPlateValidator.parse(rawPlate);

    if (parsedPlate == null) {
      setState(() {
        _errorText =
            'پلاک معتبر نیست. کد کشور، سال و عدد ۷ رقمی را وارد کنید.';
      });
      return;
    }

    if (_basePriceRial <= 0) {
      setState(() {
        _errorText = 'قیمت پایه مزایده را به ریال وارد کنید.';
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await widget.onSubmit(
        NewAuctionRequestInput(
          pigeonName: name,
          plate: parsedPlate,
          description: desc,
          basePriceRial: _basePriceRial,
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorText = 'خطا در ارسال درخواست مزایده.';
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
                'درخواست ثبت کبوتر در مزایده',
                style: EsfTypography.h2.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: EsfSpacing.xxs),
              Text(
                'درخواست شما برای سودو ارسال می‌شود و پس از تایید، با زمان‌بندی مشخص در لیست مزایده‌ها قرار می‌گیرد.',
                style: EsfTypography.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: EsfSpacing.md),

              // ── نام کبوتر ──
              _BoxField(
                controller: _nameController,
                hint: 'نام کبوتر',
                icon: Icons.badge_outlined,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),

              // ── پلاک کبوتر ──
              Text(
                'شماره پلاک کبوتر',
                style: EsfTypography.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: EsfSpacing.xs),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  children: [
                    SizedBox(
                      width: 66,
                      child: _SmallPlateField(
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
                      child: _SmallPlateField(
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
                      child: _SmallPlateField(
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

              const SizedBox(height: EsfSpacing.sm),

              // ── قیمت پایه به ریال + نمایش معادل تومان ──
              Container(
                height: EsfSizes.inputHeight,
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: EsfRadius.mdAll,
                  border: Border.all(color: scheme.outlineVariant),
                ),
                alignment: Alignment.center,
                child: TextField(
                  controller: _priceController,
                  enabled: !_isSaving,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    _RialGroupingInputFormatter(),
                  ],
                  onChanged: (raw) {
                    final digits = raw.replaceAll(RegExp(r'\D'), '');
                    setState(() => _basePriceRial = int.tryParse(digits) ?? 0);
                  },
                  style: EsfTypography.body.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: 'قیمت پایه (مثلاً ۳۰،۰۰۰،۰۰۰)',
                    hintStyle: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    prefixIcon: Icon(
                      Icons.payments_outlined,
                      size: EsfSizes.iconMd,
                      color: scheme.onSurfaceVariant,
                    ),
                    suffixText: 'ریال',
                    suffixStyle: EsfTypography.bodySmall.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: EsfSpacing.sm,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: EsfSpacing.xxs),
              Text(
                'معادل قیمت پایه: ${RialFormatter.formatTomanFromRial(_basePriceRial)}',
                style: EsfTypography.caption.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: EsfSpacing.sm),

              // ── توضیحات ──
              Container(
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: EsfRadius.mdAll,
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: TextField(
                  controller: _descController,
                  enabled: !_isSaving,
                  maxLines: 3,
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'توضیحات کبوتر، سوابق و شجره‌نامه...',
                    hintStyle: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(EsfSpacing.sm),
                  ),
                ),
              ),

              if (_errorText != null) ...[
                const SizedBox(height: EsfSpacing.sm),
                Text(
                  _errorText!,
                  style: EsfTypography.bodySmall.copyWith(color: scheme.error),
                ),
              ],

              const SizedBox(height: EsfSpacing.lg),

              SizedBox(
                height: EsfSizes.buttonLargeHeight,
                child: FilledButton.icon(
                  onPressed: _isSaving ? null : _handleSave,
                  icon: const Icon(Icons.send_rounded, size: EsfSizes.iconMd),
                  label: Text(
                    _isSaving ? 'در حال ارسال...' : 'ارسال درخواست به سودو',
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

class _BoxField extends StatelessWidget {
  const _BoxField({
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

class _SmallPlateField extends StatelessWidget {
  const _SmallPlateField({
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

class _RialGroupingInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return const TextEditingValue(text: '');

    final parsed = int.tryParse(digits);
    if (parsed == null) return oldValue;

    final formatted = RialFormatter.formatNumber(parsed);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}