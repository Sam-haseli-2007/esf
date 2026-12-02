import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/loft/data/mock_loft_repository.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/loft/domain/repositories/loft_repository.dart';
import 'package:esf/features/loft/presentation/widgets/add_pigeon_sheet.dart';
import 'package:esf/features/loft/presentation/widgets/loft_pigeon_card.dart';
import 'package:esf/features/loft/presentation/widgets/loft_summary_header.dart';

enum _LoftFilter {
  all('همه'),
  titled('مقام‌دارها'),
  racer('مسابقه‌دهنده'),
  breeder('مولد'),
  squab('جوجه');

  const _LoftFilter(this.label);
  final String label;
}

class MyLoftPage extends StatefulWidget {
  const MyLoftPage({
    super.key,
    required this.owner,
    this.repository,
  });

  final LoftOwnerSummary owner;
  final LoftRepository? repository;

  @override
  State<MyLoftPage> createState() => _MyLoftPageState();
}

class _MyLoftPageState extends State<MyLoftPage> {
  late final LoftRepository _repository =
      widget.repository ?? MockLoftRepository();

  List<LoftPigeon> _pigeons = const [];
  bool _isLoading = true;
  _LoftFilter _filter = _LoftFilter.all;

  @override
  void initState() {
    super.initState();
    _loadPigeons();
  }

  Future<void> _loadPigeons() async {
    setState(() => _isLoading = true);
    final items = await _repository.getTrainerPigeons(widget.owner.trainerId);
    if (!mounted) return;
    setState(() {
      _pigeons = items;
      _isLoading = false;
    });
  }

  Future<void> _openAddSheet() async {
    await AddPigeonSheet.show(
      context,
      onSubmit: (input) async {
        final added = await _repository.addPigeon(
          trainerId: widget.owner.trainerId,
          input: input,
        );
        if (!mounted) return;
        setState(() {
          _pigeons = [added, ..._pigeons];
        });
      },
    );
  }

  List<LoftPigeon> get _filteredPigeons {
    switch (_filter) {
      case _LoftFilter.all:
        return _pigeons;
      case _LoftFilter.titled:
        return _pigeons.where((p) => p.hasTitle).toList();
      case _LoftFilter.racer:
        return _pigeons
            .where((p) => p.category == PigeonCategory.racer)
            .toList();
      case _LoftFilter.breeder:
        return _pigeons
            .where((p) => p.category == PigeonCategory.breeder)
            .toList();
      case _LoftFilter.squab:
        return _pigeons
            .where((p) => p.category == PigeonCategory.squab)
            .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final titledCount = _pigeons.where((p) => p.hasTitle).length;
    final eliteCount = _pigeons.where((p) => p.hasEliteChampionBadge).length;
    final visibleList = _filteredPigeons;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('لافت من'),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openAddSheet,
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          icon: const Icon(Icons.add_rounded, size: EsfSizes.iconLg),
          label: Text('افزودن پرنده', style: EsfTypography.button),
        ),
        body: _isLoading
            ? const Center(
                child: EsfBirdLoader(label: 'در حال بارگذاری لافت...'),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  EsfSpacing.pageHorizontal,
                  EsfSpacing.md,
                  EsfSpacing.pageHorizontal,
                  96,
                ),
                children: [
                  // ── کارت بالای صفحه: آواتار، نام و آمار ──
                  LoftSummaryHeader(
                    owner: widget.owner,
                    totalCount: _pigeons.length,
                    titledCount: titledCount,
                    eliteCount: eliteCount,
                  ),

                  const SizedBox(height: EsfSpacing.lg),

                  // ── فیلتر سریع پرنده‌های لافت ──
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _LoftFilter.values.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: EsfSpacing.xs),
                      itemBuilder: (context, index) {
                        final item = _LoftFilter.values[index];
                        final selected = item == _filter;

                        return ChoiceChip(
                          label: Text(item.label),
                          selected: selected,
                          onSelected: (_) => setState(() => _filter = item),
                          selectedColor: scheme.primaryContainer,
                          backgroundColor: scheme.surfaceContainerLowest,
                          side: BorderSide(
                            color: selected
                                ? scheme.primary
                                : scheme.outlineVariant,
                          ),
                          labelStyle: EsfTypography.caption.copyWith(
                            color: selected
                                ? scheme.primary
                                : scheme.onSurfaceVariant,
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: EsfRadius.capsuleAll,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: EsfSpacing.md),

                  if (visibleList.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(EsfSpacing.lg),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerLowest,
                        borderRadius: EsfRadius.lgAll,
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.flutter_dash_rounded,
                            size: EsfSizes.iconHuge,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: EsfSpacing.xs),
                          Text(
                            'پرنده‌ای در این دسته ثبت نشده است.',
                            style: EsfTypography.bodySmall.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (var i = 0; i < visibleList.length; i++)
                      LoftPigeonCard(
                        pigeon: visibleList[i],
                        index: i,
                      ),
                ],
              ),
      ),
    );
  }
}