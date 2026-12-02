import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({
    super.key,
    required this.profile,
    required this.onSave,
  });

  final UserProfileData profile;
  final Future<void> Function(UpdateProfileInput input) onSave;

  static Future<void> show(
    BuildContext context, {
    required UserProfileData profile,
    required Future<void> Function(UpdateProfileInput input) onSave,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EditProfileSheet(profile: profile, onSave: onSave),
    );
  }

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  late final TextEditingController _nameController =
      TextEditingController(text: widget.profile.fullName);
  late final TextEditingController _loftController =
      TextEditingController(text: widget.profile.loftName ?? '');
  late final TextEditingController _avatarController =
      TextEditingController(text: widget.profile.avatarUrl ?? '');
  late final TextEditingController _bioController =
      TextEditingController(text: widget.profile.bio);

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _loftController.dispose();
    _avatarController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_nameController.text.trim().isEmpty) return;

    setState(() => _isSaving = true);
    await widget.onSave(
      UpdateProfileInput(
        fullName: _nameController.text.trim(),
        bio: _bioController.text.trim(),
        loftName: _loftController.text.trim(),
        avatarUrl: _avatarController.text.trim(),
      ),
    );
    if (mounted) Navigator.of(context).pop();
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
                'ویرایش مشخصات پروفایل',
                style: EsfTypography.h2.copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: EsfSpacing.md),

              _FieldBox(
                controller: _nameController,
                hint: 'نام و نام خانوادگی',
                icon: Icons.person_outline_rounded,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),
              _FieldBox(
                controller: _loftController,
                hint: 'نام لافت',
                icon: Icons.home_work_outlined,
                enabled: !_isSaving,
              ),
              const SizedBox(height: EsfSpacing.sm),
              _FieldBox(
                controller: _avatarController,
                hint: 'لینک عکس پروفایل (اختیاری)',
                icon: Icons.image_outlined,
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
                  controller: _bioController,
                  enabled: !_isSaving,
                  maxLines: 3,
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'توضیحات و سوابق مربیگری...',
                    hintStyle: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(EsfSpacing.sm),
                  ),
                ),
              ),
              const SizedBox(height: EsfSpacing.lg),

              SizedBox(
                height: EsfSizes.buttonLargeHeight,
                child: FilledButton(
                  onPressed: _isSaving ? null : _submit,
                  child: Text(
                    _isSaving ? 'در حال ذخیره...' : 'ذخیره تغییرات',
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

class _FieldBox extends StatelessWidget {
  const _FieldBox({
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