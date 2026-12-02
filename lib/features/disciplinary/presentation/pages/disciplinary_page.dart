import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/disciplinary/data/mock_disciplinary_repository.dart';
import 'package:esf/features/disciplinary/domain/models/disciplinary_models.dart';
import 'package:esf/features/disciplinary/domain/repositories/disciplinary_repository.dart';
import 'package:esf/features/disciplinary/presentation/widgets/disciplinary_charter_tab.dart';
import 'package:esf/features/disciplinary/presentation/widgets/disciplinary_decisions_tab.dart';
import 'package:esf/features/disciplinary/presentation/widgets/disciplinary_members_tab.dart';
import 'package:esf/features/disciplinary/presentation/widgets/disciplinary_report_sheet.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class DisciplinaryPage extends StatefulWidget {
  const DisciplinaryPage({
    super.key,
    required this.currentUser,
    this.repository,
  });

  final InquiryActor currentUser;
  final DisciplinaryRepository? repository;

  @override
  State<DisciplinaryPage> createState() => _DisciplinaryPageState();
}

class _DisciplinaryPageState extends State<DisciplinaryPage> {
  late final DisciplinaryRepository _repository =
      widget.repository ?? MockDisciplinaryRepository();

  DisciplinaryOverviewData? _overview;
  List<DisciplinaryCaseReport> _myReports = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final data = await _repository.getOverview();
    final reports =
        DisciplinaryActorExtension.canReportCase(widget.currentUser)
            ? await _repository.getSubmittedReports(widget.currentUser.id)
            : const <DisciplinaryCaseReport>[];

    if (!mounted) return;
    setState(() {
      _overview = data;
      _myReports = reports;
      _isLoading = false;
    });
  }

  Future<void> _openReportSheet() async {
    if (!DisciplinaryActorExtension.canReportCase(widget.currentUser)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('کاربر مهمان مجاز به ثبت مورد انضباطی نیست.'),
        ),
      );
      return;
    }

    await DisciplinaryReportSheet.show(
      context,
      onSubmit: (input) async {
        final created = await _repository.submitCaseReport(
          reporter: widget.currentUser,
          input: input,
        );
        if (!mounted) return;
        setState(() {
          _myReports = [created, ..._myReports];
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('مورد انضباطی ثبت شد.')),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final overview = _overview;
    final canReport = DisciplinaryActorExtension.canReportCase(widget.currentUser);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('کمیته انضباطی'),
            bottom: TabBar(
              labelColor: scheme.primary,
              unselectedLabelColor: scheme.onSurfaceVariant,
              indicatorColor: scheme.primary,
              labelStyle: EsfTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w700,
              ),
              tabs: const [
                Tab(text: 'تصمیمات و بیانیه‌ها'),
                Tab(text: 'اعضای کمیته'),
                Tab(text: 'اساس‌نامه انضباطی'),
              ],
            ),
          ),
          floatingActionButton: canReport
              ? FloatingActionButton.extended(
                  onPressed: _openReportSheet,
                  backgroundColor: scheme.primary,
                  foregroundColor: scheme.onPrimary,
                  icon: const Icon(Icons.gavel_rounded, size: EsfSizes.iconLg),
                  label: Text('ثبت مورد انضباطی', style: EsfTypography.button),
                )
              : null,
          body: _isLoading || overview == null
              ? const Center(
                  child: EsfBirdLoader(
                    label: 'در حال بارگذاری کمیته انضباطی...',
                  ),
                )
              : TabBarView(
                  children: [
                    DisciplinaryDecisionsTab(
                      decisions: overview.decisions,
                      myReports: _myReports,
                    ),
                    DisciplinaryMembersTab(members: overview.members),
                    DisciplinaryCharterTab(
                      audioTrack: overview.charterAudio,
                      articles: overview.charterArticles,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}