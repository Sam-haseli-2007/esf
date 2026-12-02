import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';

class OtpBoxesInput extends StatefulWidget {
  const OtpBoxesInput({
    super.key,
    this.length = 5,
    required this.onChanged,
    this.onCompleted,
  });

  final int length;
  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpBoxesInput> createState() => OtpBoxesInputState();
}

class OtpBoxesInputState extends State<OtpBoxesInput> {
  late final List<TextEditingController> _controllers = List.generate(
    widget.length,
    (_) => TextEditingController(),
  );
  late final List<FocusNode> _focusNodes = List.generate(
    widget.length,
    (_) => FocusNode(),
  );

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get code => _controllers.map((c) => c.text).join();

  void setCode(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    for (var i = 0; i < widget.length; i++) {
      _controllers[i].text = i < digits.length ? digits[i] : '';
    }
    widget.onChanged(code);
    if (code.length == widget.length) {
      widget.onCompleted?.call(code);
    }
  }

  void clearAll() {
    for (final c in _controllers) {
      c.clear();
    }
    widget.onChanged('');
    if (widget.length > 0) {
      _focusNodes.first.requestFocus();
    }
  }

  void _handleBoxChanged(int index, String value) {
    final digit = value.replaceAll(RegExp(r'\D'), '');
    if (digit.length > 1) {
      setCode(digit);
      return;
    }

    _controllers[index].text = digit;
    _controllers[index].selection = TextSelection.collapsed(
      offset: _controllers[index].text.length,
    );

    if (digit.isNotEmpty && index + 1 < widget.length) {
      _focusNodes[index + 1].requestFocus();
    }

    final current = code;
    widget.onChanged(current);
    if (current.length == widget.length) {
      widget.onCompleted?.call(current);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < widget.length; i++) ...[
            SizedBox(
              width: 50,
              height: 56,
              child: KeyboardListener(
                focusNode: FocusNode(skipTraversal: true),
                onKeyEvent: (event) {
                  if (event is KeyDownEvent &&
                      event.logicalKey == LogicalKeyboardKey.backspace &&
                      _controllers[i].text.isEmpty &&
                      i > 0) {
                    _controllers[i - 1].clear();
                    _focusNodes[i - 1].requestFocus();
                    widget.onChanged(code);
                  }
                },
                child: TextField(
                  controller: _controllers[i],
                  focusNode: _focusNodes[i],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: EsfTypography.h2.copyWith(color: scheme.onSurface),
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: scheme.surfaceContainerLowest,
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: EsfRadius.mdAll,
                      borderSide: BorderSide(color: scheme.outlineVariant),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: EsfRadius.mdAll,
                      borderSide: BorderSide(color: scheme.primary, width: 2),
                    ),
                  ),
                  onChanged: (val) => _handleBoxChanged(i, val),
                ),
              ),
            ),
            if (i < widget.length - 1) const SizedBox(width: EsfSpacing.xs),
          ],
        ],
      ),
    );
  }
}