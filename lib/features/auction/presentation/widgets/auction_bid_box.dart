import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';

class AuctionBidBox extends StatefulWidget {
  const AuctionBidBox({
    super.key,
    required this.canBid,
    required this.isSubmitting,
    required this.minSuggestedRial,
    required this.onSubmitBid,
  });

  final bool canBid;
  final bool isSubmitting;
  final int minSuggestedRial;
  final Future<void> Function(int amountRial) onSubmitBid;

  @override
  State<AuctionBidBox> createState() => _AuctionBidBoxState();
}

class _AuctionBidBoxState extends State<AuctionBidBox> {
  final TextEditingController _amountController = TextEditingController();
  int _parsedRial = 0;
  String? _localError;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onAmountChanged(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    final value = int.tryParse(digits) ?? 0;

    setState(() {
      _parsedRial = value;
      _localError = null;
    });
  }

  Future<void> _handleBid() async {
    if (!widget.canBid) {
      setState(() {
        _localError = 'کاربر مهمان مجاز به ثبت پیشنهاد در مزایده نیست.';
      });
      return;
    }

    if (_parsedRial <= 0) {
      setState(() {
        _localError = 'لطفاً مبلغ پیشنهادی را به ریال وارد کنید.';
      });
      return;
    }

    setState(() => _localError = null);
    await widget.onSubmitBid(_parsedRial);
    if (mounted) {
      _amountController.clear();
      setState(() => _parsedRial = 0);
    }
  }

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
            'ثبت پیشنهاد جدید (ریال)',
            style: EsfTypography.h3.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.xxs),
          Text(
            'حداقل پیشنهاد پیشنهادی: ${RialFormatter.formatRial(widget.minSuggestedRial)}',
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: EsfSpacing.sm),

          if (!widget.canBid)
            Container(
              padding: const EdgeInsets.all(EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.errorContainer.withValues(alpha: 0.45),
                borderRadius: EsfRadius.mdAll,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: EsfSizes.iconMd,
                    color: scheme.error,
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  Expanded(
                    child: Text(
                      'کاربر مهمان امکان ثبت پیشنهاد روی مزایده‌ها را ندارد.',
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.error,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            // ── باکس ورود مبلغ به ریال با جداکننده سه‌رقمی ──
            Container(
              height: EsfSizes.inputHeight,
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              alignment: Alignment.center,
              child: TextField(
                controller: _amountController,
                enabled: !widget.isSubmitting,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  _ThreeDigitGroupingFormatter(),
                ],
                onChanged: _onAmountChanged,
                style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                decoration: InputDecoration(
                  hintText: 'مثلاً ۵۵،۰۰۰،۰۰۰',
                  hintStyle: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  suffixText: 'ریال',
                  suffixStyle: EsfTypography.bodySmall.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: EsfSpacing.md,
                  ),
                ),
              ),
            ),

            const SizedBox(height: EsfSpacing.xs),

            // ── نمایش زنده معادل تومان زیر باکس ──
            Row(
              children: [
                Icon(
                  Icons.currency_exchange_rounded,
                  size: EsfSizes.iconSm,
                  color: scheme.primary,
                ),
                const SizedBox(width: EsfSpacing.xxs),
                Expanded(
                  child: Text(
                    _parsedRial > 0
                        ? 'معادل به تومان: ${RialFormatter.formatTomanFromRial(_parsedRial)}'
                        : 'معادل به تومان: ۰ تومان',
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            if (_localError != null) ...[
              const SizedBox(height: EsfSpacing.xs),
              Text(
                _localError!,
                style: EsfTypography.bodySmall.copyWith(color: scheme.error),
              ),
            ],

            const SizedBox(height: EsfSpacing.md),

            SizedBox(
              height: EsfSizes.buttonLargeHeight,
              child: FilledButton.icon(
                onPressed: widget.isSubmitting ? null : _handleBid,
                icon: const Icon(Icons.gavel_rounded, size: EsfSizes.iconMd),
                label: Text(
                  widget.isSubmitting ? 'در حال ثبت...' : 'ثبت پیشنهاد در مزایده',
                  style: EsfTypography.button,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ThreeDigitGroupingFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      return const TextEditingValue(text: '');
    }

    final parsed = int.tryParse(digits);
    if (parsed == null) return oldValue;

    final formatted = RialFormatter.formatNumber(parsed);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}