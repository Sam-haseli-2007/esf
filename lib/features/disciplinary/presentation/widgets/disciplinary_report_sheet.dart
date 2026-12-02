import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/disciplinary/domain/models/disciplinary_models.dart';

class DisciplinaryReportSheet extends StatefulWidget {
  const DisciplinaryReportSheet({
    super.key,
    required this.onSubmit,
  });

  final Future<void> Function(NewDisciplinaryCaseInput input) onSubmit;

  static Future<void> show(
    BuildContext context, {
    required Future<void> Function(NewDisciplinaryCaseInput input) onSubmit,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DisciplinaryReportSheet(onSubmit: onSubmit),
    );
  }

  @override
  State<DisciplinaryReportSheet> createState() => _DisciplinaryReportSheetState();
}

class _DisciplinaryReportSheetState extends State<DisciplinaryReportSheet> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _partyController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _evidenceController = TextEditingController();

  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _subjectController.dispose();
    _partyController.dispose();
    _plateController.dispose();
    _descController.dispose();
    _evidenceController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final subject = _subjectController.text.trim();
    final party = _partyController.text.trim();
    final desc = _descController.text.trim();

    if (subject.isEmpty || party.isEmpty || desc.isEmpty) {
      setState(() {
        _errorText = 'عنوان مورد، فرد یا مرجع مرتبط و شرح واقعه را وارد کنید.';
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await widget.onSubmit(
        NewDisciplinaryCaseInput(
          subjectTitle: subject,
          involvedParty: party,
          description: desc,
          plateCode: _plateController.text.trim(),
          evidenceNote: _evidenceController.text.trim(),
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorText = 'خطا در ثبت گزارش انضباطی.';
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
                'ثبت مورد انضباطی جدید',
                style: EsfTypography.h2.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: EsfSpacing.xxs),
              Text(
                'گزارش شما ثبت می‌شود و بررسی نهایی، صدور رای و مدیریت آن با سودو است.',
                style: EsfTypography.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: EsfSpacing.md),

              _InputTile(
                controller: _subjectController,
                hint: 'عنوان مورد انضباطی (مثلاً: مغایرت در ثبت زمان)',
                icon: Icons.report_problem_outlined,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),
              _InputTile(
                controller: _partyController,
                hint: 'نام فرد، لافت یا باشگاه مرتبط',
                icon: Icons.person_outline_rounded,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),
              _InputTile(
                controller: _plateController,
                hint: 'شماره پلاک مرتبط (اختیاری، مثلاً IR-2026-1234567)',
                icon: Icons.tag_rounded,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),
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
                    hintText: 'شرح کامل واقعه و دلایل گزارش...',
                    hintStyle: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(EsfSpacing.sm),
                  ),
                ),
              ),
              const SizedBox(height: EsfSpacing.sm),
              _InputTile(
                controller: _evidenceController,
                hint: 'توضیح مستندات یا شاهدان (اختیاری)',
                icon: Icons.fact_check_outlined,
                enabled: !_isSaving,
              ),

              if (_errorText != null) ...[
                const SizedBox(height: EsfSpacing.xs),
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
                    _isSaving ? 'در حال ثبت...' : 'ثبت مورد انضباطی',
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

class _InputTile extends StatelessWidget {
  const _InputTile({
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