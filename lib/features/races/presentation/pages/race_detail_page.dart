import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/races/domain/models/race_entry_models.dart';
import 'package:esf/features/races/domain/models/race_models.dart';
import 'package:esf/features/races/domain/repositories/races_repository.dart';
import 'package:esf/features/races/presentation/widgets/race_birds_tab.dart';
import 'package:esf/features/races/presentation/widgets/race_entry_payment_card.dart';
import 'package:esf/features/races/presentation/widgets/race_entry_registration_sheet.dart';
import 'package:esf/features/races/presentation/widgets/race_gallery_tab.dart';
import 'package:esf/features/races/presentation/widgets/race_info_tab.dart';
import 'package:esf/features/races/presentation/widgets/race_trainers_tab.dart';

class RaceDetailPage extends StatefulWidget {
  const RaceDetailPage({
    super.key,
    required this.race,
    required this.currentUser,
    required this.repository,
  });

  final RaceEvent race;
  final InquiryActor currentUser;
  final RacesRepository repository;

  @override
  State<RaceDetailPage> createState() => _RaceDetailPageState();
}

class _RaceDetailPageState extends State<RaceDetailPage> {
  RaceTrainerEntryRegistration? _registration;
  bool _isPaying = false;

  @override
  void initState() {
    super.initState();
    _loadRegistration();
  }

  Future<void> _loadRegistration() async {
    if (!widget.currentUser.canInquiry) return;
    final reg = await widget.repository.getTrainerRegistration(
      raceId: widget.race.id,
      trainer: widget.currentUser,
    );
    if (!mounted) return;
    setState(() => _registration = reg);
  }

  Future<void> _openSelectBirds() async {
    final available = await widget.repository.getTrainerAvailableBirds(
      widget.currentUser.id,
    );
    if (!mounted) return;

    final currentIds =
        _registration?.birds.map((b) => b.pigeonId).toSet() ?? <String>{};

    await RaceEntryRegistrationSheet.show(
      context,
      availableBirds: available,
      initialSelectedIds: currentIds,
      feePerBirdRial: widget.race.feePerBirdRial,
      onSave: (selectedBirds) async {
        final updated = await widget.repository.saveEntryBirds(
          race: widget.race,
          trainer: widget.currentUser,
          selectedBirds: selectedBirds,
        );
        if (!mounted) return;
        setState(() => _registration = updated);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('لیست کبوترهای مسابقه برای مدیریت سودو ثبت شد.'),
          ),
        );
      },
    );
  }

  Future<void> _handlePayFee() async {
    setState(() => _isPaying = true);
    try {
      final paid = await widget.repository.payEntryFee(
        race: widget.race,
        trainer: widget.currentUser,
      );
      if (!mounted) return;
      setState(() {
        _registration = paid;
        _isPaying = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('پرداخت هزینه مسابقه با موفقیت انجام شد.')),
      );
    } on StateError catch (e) {
      if (!mounted) return;
      setState(() => _isPaying = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isPaying = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('خطا در پرداخت هزینه مسابقه.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final race = widget.race;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              race.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            bottom: TabBar(
              isScrollable: true,
              labelColor: scheme.primary,
              unselectedLabelColor: scheme.onSurfaceVariant,
              indicatorColor: scheme.primary,
              labelStyle: EsfTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w700,
              ),
              tabs: const [
                Tab(text: 'مقام پرنده‌ها'),
                Tab(text: 'مقام مربی‌ها'),
                Tab(text: 'اطلاعات مسابقه'),
                Tab(text: 'گالری'),
              ],
            ),
          ),
          body: Column(
            children: [
              if (race.isUpcoming)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    EsfSpacing.pageHorizontal,
                    EsfSpacing.sm,
                    EsfSpacing.pageHorizontal,
                    0,
                  ),
                  child: RaceEntryPaymentCard(
                    race: race,
                    canParticipate: widget.currentUser.canInquiry,
                    registration: _registration,
                    isPaying: _isPaying,
                    onSelectBirds: _openSelectBirds,
                    onPayFee: _handlePayFee,
                  ),
                ),
              Expanded(
                child: TabBarView(
                  children: [
                    RaceBirdsTab(results: race.birdResults),
                    RaceTrainersTab(trainers: race.trainerResults),
                    RaceInfoTab(race: race),
                    RaceGalleryTab(race: race),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}