enum PurchaseCategory {
  equipment('تجهیزات مسابقات و زمان‌سنجی'),
  logistics('حمل‌ونقل و رهاسازی'),
  welfare('جوایز و امور رفاهی'),
  administrative('اداری و زیرساخت');

  const PurchaseCategory(this.label);
  final String label;
}

class FinanceOfficer {
  const FinanceOfficer({
    required this.id,
    required this.fullName,
    required this.roleTitle,
    required this.bio,
    this.phone,
    this.avatarUrl,
  });

  final String id;
  final String fullName;
  final String roleTitle;
  final String bio;
  final String? phone;
  final String? avatarUrl;
}

class FederationAsset {
  const FederationAsset({
    required this.id,
    required this.title,
    required this.category,
    required this.estimatedValueRial,
    required this.conditionLabel,
    required this.description,
    this.acquiredYearLabel,
  });

  final String id;
  final String title;
  final String category;
  final int estimatedValueRial;
  final String conditionLabel;
  final String description;
  final String? acquiredYearLabel;
}

class FinancialPurchaseRecord {
  const FinancialPurchaseRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.amountRial,
    required this.dateLabel,
    required this.purchaseExplanation,
    this.vendorOrSource,
    this.receiptCode,
  });

  final String id;
  final String title;
  final PurchaseCategory category;
  final int amountRial;
  final String dateLabel;

  /// توضیح شفاف و کامل خرید انجام‌شده برای اطلاع اعضا
  final String purchaseExplanation;
  final String? vendorOrSource;
  final String? receiptCode;
}

class FinanceOverviewData {
  const FinanceOverviewData({
    required this.officer,
    required this.reserveFundRial,
    required this.lastUpdatedLabel,
    required this.assets,
    required this.purchases,
  });

  final FinanceOfficer officer;
  final int reserveFundRial;
  final String lastUpdatedLabel;
  final List<FederationAsset> assets;
  final List<FinancialPurchaseRecord> purchases;

  int get totalAssetsValueRial =>
      assets.fold(0, (sum, item) => sum + item.estimatedValueRial);

  int get totalPurchasesRial =>
      purchases.fold(0, (sum, item) => sum + item.amountRial);
}