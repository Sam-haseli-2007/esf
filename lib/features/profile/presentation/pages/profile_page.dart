import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/profile/data/mock_profile_repository.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';
import 'package:esf/features/profile/domain/repositories/profile_repository.dart';
import 'package:esf/features/profile/presentation/widgets/edit_profile_sheet.dart';
import 'package:esf/features/profile/presentation/widgets/found_birds_inquiries_section.dart';
import 'package:esf/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:esf/features/profile/presentation/widgets/trainer_stars_card.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.currentUser,
    this.repository,
  });

  final InquiryActor currentUser;
  final ProfileRepository? repository;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final ProfileRepository _repository =
      widget.repository ?? MockProfileRepository();

  UserProfileData? _profile;
  List<PigeonInquiryRecord> _foundInquiries = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    setState(() => _isLoading = true);
    final profile = await _repository.getProfile(widget.currentUser);
    final inquiries = widget.currentUser.canInquiry
        ? await _repository.getFoundBirdInquiries(widget.currentUser.id)
        : const <PigeonInquiryRecord>[];

    if (!mounted) return;
    setState(() {
      _profile = profile;
      _foundInquiries = inquiries;
      _isLoading = false;
    });
  }

  Future<void> _openEditSheet() async {
    final current = _profile;
    if (current == null || !widget.currentUser.canInquiry) return;

    await EditProfileSheet.show(
      context,
      profile: current,
      onSave: (input) async {
        final updated = await _repository.updateProfile(
          userId: current.userId,
          input: input,
        );
        if (!mounted) return;
        setState(() => _profile = updated);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profile;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('پروفایل من'),
        ),
        body: _isLoading || profile == null
            ? const Center(
                child: EsfBirdLoader(label: 'در حال بارگذاری پروفایل...'),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  EsfSpacing.pageHorizontal,
                  EsfSpacing.md,
                  EsfSpacing.pageHorizontal,
                  EsfSpacing.xxl,
                ),
                children: [
                  // ── ۱. عکس، نام، شماره تلفن، باشگاه عضو و توضیحات ──
                  ProfileHeaderCard(
                    profile: profile,
                    onEditPressed:
                        widget.currentUser.canInquiry ? _openEditSheet : null,
                  ),

                  const SizedBox(height: EsfSpacing.lg),

                  // ── ۲. ستاره‌های قهرمانی مربی (مجزا از قهرمانی پرنده‌ها) ──
                  TrainerStarsCard(
                    championshipsCount: profile.trainerChampionshipsCount,
                    titles: profile.trainerTitles,
                  ),

                  const SizedBox(height: EsfSpacing.lg),

                  // ── ۳. پرنده‌های پیدا شده (استعلام‌هایی که از پرنده‌های شما گرفته شده) ──
                  if (widget.currentUser.canInquiry)
                    FoundBirdsInquiriesSection(inquiries: _foundInquiries),
                ],
              ),
      ),
    );
  }
}