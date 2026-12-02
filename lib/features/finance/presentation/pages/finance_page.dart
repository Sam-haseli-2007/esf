import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/finance/data/mock_finance_repository.dart';
import 'package:esf/features/finance/domain/models/finance_models.dart';
import 'package:esf/features/finance/domain/repositories/finance_repository.dart';
import 'package:esf/features/finance/presentation/widgets/federation_assets_tab.dart';
import 'package:esf/features/finance/presentation/widgets/financial_transparency_tab.dart';

class FinancePage extends StatefulWidget {
  const FinancePage({
    super.key,
    this.repository,
  });

  final FinanceRepository? repository;

  @override
  State<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends State<FinancePage> {
  late final FinanceRepository _repository =
      widget.repository ?? MockFinanceRepository();

  FinanceOverviewData? _overview;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFinance();
  }

  Future<void> _loadFinance() async {
    setState(() => _isLoading = true);
    final data = await _repository.getFinanceOverview();
    if (!mounted) return;
    setState(() {
      _overview = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final overview = _overview;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('امور مالی و شفافیت مجمع'),
            bottom: TabBar(
              labelColor: scheme.primary,
              unselectedLabelColor: scheme.onSurfaceVariant,
              indicatorColor: scheme.primary,
              labelStyle: EsfTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w700,
              ),
              tabs: const [
                Tab(text: 'شفاف‌سازی و خریدها'),
                Tab(text: 'دارایی‌های مجمع'),
              ],
            ),
          ),
          body: _isLoading || overview == null
              ? const Center(
                  child: EsfBirdLoader(label: 'در حال بارگذاری امور مالی...'),
                )
              : TabBarView(
                  children: [
                    FinancialTransparencyTab(overview: overview),
                    FederationAssetsTab(assets: overview.assets),
                  ],
                ),
        ),
      ),
    );
  }
}