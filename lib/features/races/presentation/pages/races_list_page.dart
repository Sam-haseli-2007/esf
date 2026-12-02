import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/races/data/mock_races_repository.dart';
import 'package:esf/features/races/domain/models/race_models.dart';
import 'package:esf/features/races/domain/repositories/races_repository.dart';
import 'package:esf/features/races/presentation/pages/race_detail_page.dart';
import 'package:esf/features/races/presentation/widgets/race_card.dart';

class RacesListPage extends StatefulWidget {
  const RacesListPage({
    super.key,
    required this.currentUser,
    this.repository,
  });

  final InquiryActor currentUser;
  final RacesRepository? repository;

  @override
  State<RacesListPage> createState() => _RacesListPageState();
}

class _RacesListPageState extends State<RacesListPage> {
  late final RacesRepository _repository =
      widget.repository ?? MockRacesRepository();

  List<RaceEvent> _races = const [];
  RaceScope? _selectedScope;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRaces();
  }

  Future<void> _loadRaces() async {
    setState(() => _isLoading = true);
    final items = await _repository.getRaces(scopeFilter: _selectedScope);
    if (!mounted) return;
    setState(() {
      _races = items;
      _isLoading = false;
    });
  }

  void _selectScope(RaceScope? scope) {
    if (_selectedScope == scope) return;
    setState(() => _selectedScope = scope);
    _loadRaces();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مسابقات'),
        ),
        body: Column(
          children: [
            // ── فیلتر مسابقات مجمع و باشگاه‌ها ──
            Padding(
              padding: const EdgeInsets.fromLTRB(
                EsfSpacing.pageHorizontal,
                EsfSpacing.sm,
                EsfSpacing.pageHorizontal,
                EsfSpacing.xs,
              ),
              child: Row(
                children: [
                  _ScopeChip(
                    label: 'همه مسابقات',
                    selected: _selectedScope == null,
                    onTap: () => _selectScope(null),
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  _ScopeChip(
                    label: 'مجمع اصفهان',
                    selected: _selectedScope == RaceScope.federation,
                    onTap: () => _selectScope(RaceScope.federation),
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  _ScopeChip(
                    label: 'باشگاه‌ها',
                    selected: _selectedScope == RaceScope.club,
                    onTap: () => _selectScope(RaceScope.club),
                  ),
                ],
              ),
            ),

            Expanded(
              child: _isLoading
                  ? const Center(
                      child: EsfBirdLoader(label: 'در حال بارگذاری مسابقات...'),
                    )
                  : _races.isEmpty
                      ? Center(
                          child: Text(
                            'مسابقه‌ای در این بخش ثبت نشده است.',
                            style: EsfTypography.bodySmall.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                            EsfSpacing.pageHorizontal,
                            EsfSpacing.sm,
                            EsfSpacing.pageHorizontal,
                            EsfSpacing.xxl,
                          ),
                          itemCount: _races.length,
                          itemBuilder: (context, index) {
                            final race = _races[index];
                            return RaceCard(
                              race: race,
                              index: index,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => RaceDetailPage(
                                      race: race,
                                      currentUser: widget.currentUser,
                                      repository: _repository,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScopeChip extends StatelessWidget {
  const _ScopeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: scheme.primaryContainer,
      backgroundColor: scheme.surfaceContainerLowest,
      side: BorderSide(
        color: selected ? scheme.primary : scheme.outlineVariant,
      ),
      labelStyle: EsfTypography.caption.copyWith(
        color: selected ? scheme.primary : scheme.onSurfaceVariant,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: EsfRadius.capsuleAll,
      ),
    );
  }
}