import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/inquiry/data/mock_inquiry_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/inquiry/domain/repositories/inquiry_repository.dart';
import 'package:esf/features/inquiry/presentation/widgets/inquiry_plate_card.dart';
import 'package:esf/features/inquiry/presentation/widgets/inquiry_result_card.dart';

class InquiryPage extends StatefulWidget {
  const InquiryPage({
    super.key,
    required this.currentUser,
    this.repository,
  });

  final InquiryActor currentUser;
  final InquiryRepository? repository;

  @override
  State<InquiryPage> createState() => _InquiryPageState();
}

class _InquiryPageState extends State<InquiryPage> {
  late final InquiryRepository _repository =
      widget.repository ?? MockInquiryRepository();

  final TextEditingController _countryController =
      TextEditingController(text: 'IR');
  final TextEditingController _yearController = TextEditingController(text: '2026');
  final TextEditingController _serialController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  bool _isLoading = false;
  String? _errorText;
  String? _notFoundPlate;
  PigeonInquiryRecord? _result;

  @override
  void dispose() {
    _countryController.dispose();
    _yearController.dispose();
    _serialController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!widget.currentUser.canInquiry) {
      setState(() {
        _errorText = 'کاربران مهمان امکان ثبت استعلام ندارند.';
      });
      return;
    }

    final combinedInput =
        '${_countryController.text.trim()}-${_yearController.text.trim()}-${_serialController.text.trim()}';
    final parsed = PigeonPlateValidator.parse(combinedInput);

    if (parsed == null) {
      setState(() {
        _result = null;
        _notFoundPlate = null;
        _errorText =
            'فرمت پلاک نامعتبر است. کد کشور، سال و عدد دقیقاً ۷ رقمی را وارد کنید (مثلاً IR-2026-1234567).';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
      _notFoundPlate = null;
      _result = null;
    });

    try {
      final record = await _repository.submitInquiry(
        plate: parsed,
        inquirer: widget.currentUser,
        locationNote: _noteController.text,
      );
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        if (record == null) {
          _notFoundPlate = parsed.normalizedCode;
        } else {
          _result = record;
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'خطا در ثبت استعلام. لطفاً دوباره تلاش کنید.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final canInquiry = widget.currentUser.canInquiry;
    final bottomSpace = EsfSizes.navBarHeight +
        EsfSizes.navBubbleSize / 2 +
        EsfSpacing.xxl;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('استعلام پلاک کبوتر'),
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
            EsfSpacing.pageHorizontal,
            EsfSpacing.md,
            EsfSpacing.pageHorizontal,
            bottomSpace,
          ),
          children: [
            if (!canInquiry) ...[
              _GuestBlockedBanner(
                onLoginOrUpgrade: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'برای استعلام پلاک، باید با حساب مربی یا مدیر کلوپ وارد شوید.',
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: EsfSpacing.md),
            ],

            InquiryPlateCard(
              countryController: _countryController,
              yearController: _yearController,
              serialController: _serialController,
              noteController: _noteController,
              enabled: canInquiry,
              isLoading: _isLoading,
              errorText: _errorText,
              onSubmit: _handleSubmit,
            ),

            const SizedBox(height: EsfSpacing.lg),

            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: EsfSpacing.lg),
                child: EsfBirdLoader(label: 'در حال بررسی پلاک...'),
              )
            else if (_result != null)
              InquiryResultCard(record: _result!)
            else if (_notFoundPlate != null)
              Container(
                padding: const EdgeInsets.all(EsfSpacing.md),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLowest,
                  borderRadius: EsfRadius.lgAll,
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Text(
                  'کبوتری با پلاک $_notFoundPlate در سامانه ثبت نشده است.',
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GuestBlockedBanner extends StatelessWidget {
  const _GuestBlockedBanner({required this.onLoginOrUpgrade});

  final VoidCallback onLoginOrUpgrade;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        color: scheme.errorContainer.withValues(alpha: 0.45),
        borderRadius: EsfRadius.lgAll,
        border: Border.all(color: scheme.error.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.lock_outline_rounded, color: scheme.error),
              const SizedBox(width: EsfSpacing.xs),
              Expanded(
                child: Text(
                  'دسترسی مهمان محدود است',
                  style: EsfTypography.h3.copyWith(color: scheme.error),
                ),
              ),
            ],
          ),
          const SizedBox(height: EsfSpacing.xs),
          Text(
            'کاربر مهمان نمی‌تواند استعلام ثبت کند؛ زیرا هویت استعلام‌گیرنده (نام و شماره تماس) برای نمایش در بخش «پرنده‌های پیدا شده» پروفایل مالک الزامی است.',
            style: EsfTypography.bodySmall.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: OutlinedButton(
              onPressed: onLoginOrUpgrade,
              child: const Text('ورود با حساب مربی / مدیر کلوپ'),
            ),
          ),
        ],
      ),
    );
  }
}