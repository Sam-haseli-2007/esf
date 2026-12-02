import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';

class CompleteTrainerProfilePage extends StatelessWidget {
  const CompleteTrainerProfilePage({
    super.key,
    required this.fullNameController,
    required this.loftNameController,
    required this.cityController,
    required this.loftAreaController,
    required this.avatarUrlController,
    required this.bioController,
    required this.clubs,
    required this.selectedClubId,
    required this.errorText,
    required this.onClubChanged,
    required this.onNextToPayment,
    required this.onBack,
  });

  final TextEditingController fullNameController;
  final TextEditingController loftNameController;
  final TextEditingController cityController;
  final TextEditingController loftAreaController;
  final TextEditingController avatarUrlController;
  final TextEditingController bioController;
  final List<ClubOption> clubs;
  final String? selectedClubId;
  final String? errorText;
  final ValueChanged<String?> onClubChanged;
  final VoidCallback onNextToPayment;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final avatarUrl = avatarUrlController.text.trim();
    final initial = fullNameController.text.trim().isEmpty
        ? 'م'
        : fullNameController.text.trim().characters.first;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تکمیل اطلاعات مربی'),
          leading: IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_forward_rounded),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            EsfSpacing.pageHorizontal,
            EsfSpacing.md,
            EsfSpacing.pageHorizontal,
            EsfSpacing.xxl,
          ),
          children: [
            Text(
              'اطلاعات پروفایل و لافت خود را وارد کنید',
              style: EsfTypography.h2.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(height: EsfSpacing.xxs),
            Text(
              'پس از تکمیل اطلاعات و پرداخت ورودی، حساب مربی شما فعال می‌شود.',
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: EsfSpacing.md),

            Row(
              children: [
                Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.primaryContainer,
                    border: Border.all(
                      color: scheme.primary.withValues(alpha: 0.4),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: avatarUrl.isNotEmpty
                      ? Image.network(
                          avatarUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Center(
                            child: Text(
                              initial,
                              style: EsfTypography.h2.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ),
                        )
                      : Center(
                          child: Text(
                            initial,
                            style: EsfTypography.h2.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                        ),
                ),
                const SizedBox(width: EsfSpacing.sm),
                Expanded(
                  child: _ProfileField(
                    controller: avatarUrlController,
                    hint: 'لینک عکس پروفایل (اختیاری)',
                    icon: Icons.camera_alt_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: EsfSpacing.sm),
            _ProfileField(
              controller: fullNameController,
              hint: 'نام و نام خانوادگی',
              icon: Icons.person_outline_rounded,
            ),
            const SizedBox(height: EsfSpacing.sm),

            Container(
              height: EsfSizes.inputHeight,
              padding: const EdgeInsets.symmetric(horizontal: EsfSpacing.sm),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              alignment: Alignment.center,
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedClubId,
                  isExpanded: true,
                  hint: const Text('انتخاب باشگاه عضو'),
                  items: [
                    for (final club in clubs)
                      DropdownMenuItem<String>(
                        value: club.id,
                        child: Text(club.name, style: EsfTypography.bodySmall),
                      ),
                  ],
                  onChanged: onClubChanged,
                ),
              ),
            ),

            const SizedBox(height: EsfSpacing.sm),
            _ProfileField(
              controller: loftNameController,
              hint: 'نام لافت (مثلاً: لافت پرواز نقش‌جهان)',
              icon: Icons.home_work_outlined,
            ),
            const SizedBox(height: EsfSpacing.sm),

            Row(
              children: [
                Expanded(
                  child: _ProfileField(
                    controller: cityController,
                    hint: 'شهر (مثلاً: اصفهان)',
                    icon: Icons.location_city_outlined,
                  ),
                ),
                const SizedBox(width: EsfSpacing.xs),
                Expanded(
                  child: _ProfileField(
                    controller: loftAreaController,
                    hint: 'منطقه لافت',
                    icon: Icons.place_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: EsfSpacing.sm),
            Container(
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.mdAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: TextField(
                controller: bioController,
                maxLines: 3,
                style: EsfTypography.bodySmall.copyWith(color: scheme.onSurface),
                decoration: InputDecoration(
                  hintText: 'توضیحات، سوابق مربیگری یا نژادها...',
                  hintStyle: EsfTypography.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(EsfSpacing.sm),
                ),
              ),
            ),

            if (errorText != null) ...[
              const SizedBox(height: EsfSpacing.xs),
              Text(
                errorText!,
                style: EsfTypography.bodySmall.copyWith(color: scheme.error),
              ),
            ],

            const SizedBox(height: EsfSpacing.lg),
            SizedBox(
              height: EsfSizes.buttonLargeHeight,
              child: FilledButton(
                onPressed: onNextToPayment,
                child: Text(
                  'ادامه به پرداخت ورودی کلوپ',
                  style: EsfTypography.button,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.controller,
    required this.hint,
    required this.icon,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: EsfSizes.inputHeight,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: EsfRadius.mdAll,
        border: Border.all(color: scheme.outlineVariant),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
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