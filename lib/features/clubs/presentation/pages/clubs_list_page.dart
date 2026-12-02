import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/clubs/data/mock_clubs_repository.dart';
import 'package:esf/features/clubs/domain/models/club_models.dart';
import 'package:esf/features/clubs/domain/repositories/clubs_repository.dart';
import 'package:esf/features/clubs/presentation/pages/club_detail_page.dart';
import 'package:esf/features/clubs/presentation/widgets/club_card.dart';

class ClubsListPage extends StatefulWidget {
  const ClubsListPage({
    super.key,
    this.repository,
  });

  final ClubsRepository? repository;

  @override
  State<ClubsListPage> createState() => _ClubsListPageState();
}

class _ClubsListPageState extends State<ClubsListPage> {
  late final ClubsRepository _repository =
      widget.repository ?? MockClubsRepository();

  List<PigeonClub> _clubs = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadClubs();
  }

  Future<void> _loadClubs() async {
    setState(() => _isLoading = true);
    final items = await _repository.getClubs();
    if (!mounted) return;
    setState(() {
      _clubs = items;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('باشگاه‌های مجمع اصفهان'),
        ),
        body: _isLoading
            ? const Center(
                child: EsfBirdLoader(label: 'در حال بارگذاری باشگاه‌ها...'),
              )
            : _clubs.isEmpty
                ? Center(
                    child: Text(
                      'باشگاهی ثبت نشده است.',
                      style: EsfTypography.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      EsfSpacing.pageHorizontal,
                      EsfSpacing.md,
                      EsfSpacing.pageHorizontal,
                      EsfSpacing.xxl,
                    ),
                    itemCount: _clubs.length,
                    itemBuilder: (context, index) {
                      final club = _clubs[index];
                      return ClubCard(
                        club: club,
                        index: index,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ClubDetailPage(club: club),
                            ),
                          );
                        },
                      );
                    },
                  ),
      ),
    );
  }
}