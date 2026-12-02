import 'package:esf/features/finance/domain/models/finance_models.dart';
import 'package:esf/features/finance/domain/repositories/finance_repository.dart';

class MockFinanceRepository implements FinanceRepository {
  static const FinanceOverviewData _data = FinanceOverviewData(
    officer: FinanceOfficer(
      id: 'fin_1',
      fullName: 'محسن کریمیان',
      roleTitle: 'مسئول امور مالی و خزانه‌دار مجمع',
      phone: '09133334455',
      bio:
          'مسئول ثبت حساب‌ها، شفاف‌سازی هزینه‌ها و خریدهای مجمع، نگهداری اسناد مالی و ارائه گزارش دوره‌ای تحت نظارت سودو.',
    ),
    reserveFundRial: 1850000000,
    lastUpdatedLabel: 'گزارش شفاف‌سازی ۱۴۰۵ • تاییدشده توسط سودو',
    assets: [
      FederationAsset(
        id: 'ast_1',
        title: 'سامانه و ساعت‌های ثبت زمان الکترونیک مسابقات',
        category: 'تجهیزات فنی',
        estimatedValueRial: 920000000,
        conditionLabel: 'فعال و کالیبره‌شده',
        acquiredYearLabel: '۱۴۰۳',
        description:
            'تجهیزات اصلی ثبت دقیق زمان ورود کبوتران در مسابقات مجمع و باشگاه‌های زیرمجموعه.',
      ),
      FederationAsset(
        id: 'ast_2',
        title: 'قفس‌ها و سبدهای استاندارد حمل پرنده',
        category: 'تجهیزات رهاسازی',
        estimatedValueRial: 640000000,
        conditionLabel: 'سالم و آماده اعزام',
        acquiredYearLabel: '۱۴۰۴',
        description:
            'سبدهای تهویه‌دار و استاندارد جهت حمل ایمن کبوتران به مبداهای رهاسازی.',
      ),
      FederationAsset(
        id: 'ast_3',
        title: 'تجهیزات پلمپ، وزن‌کشی و بایگانی اسناد',
        category: 'تجهیزات اجرایی',
        estimatedValueRial: 210000000,
        conditionLabel: 'سالم',
        acquiredYearLabel: '۱۴۰۴',
        description:
            'ترازوهای دیجیتال، پلمپ‌های شماره‌گذاری و پرونده‌های رسمی مسابقات و باشگاه‌ها.',
      ),
    ],
    purchases: [
      FinancialPurchaseRecord(
        id: 'pur_1',
        title: 'خرید سبدهای جدید رهاسازی مسافت بلند',
        category: PurchaseCategory.logistics,
        amountRial: 480000000,
        dateLabel: '۱۴۰۵/۰۲/۱۵',
        vendorOrSource: 'تامین‌کننده تجهیزات پرورشی اصفهان',
        receiptCode: 'FIN-1405-018',
        purchaseExplanation:
            'این خرید به دلیل افزایش تعداد پرندگان شرکت‌کننده در لیگ مسافت بلند و ضرورت تهویه بهتر در مسیرهای بالای ۵۰۰ کیلومتر انجام شد؛ فاکتور رسمی و تعداد تحویلی در بایگانی مالی ثبت است.',
      ),
      FinancialPurchaseRecord(
        id: 'pur_2',
        title: 'سرویس، باتری پشتیبان و کالیبراسیون دستگاه‌های زمان‌سنجی',
        category: PurchaseCategory.equipment,
        amountRial: 135000000,
        dateLabel: '۱۴۰۵/۰۱/۲۸',
        vendorOrSource: 'مرکز خدمات فنی زمان‌سنجی',
        receiptCode: 'FIN-1405-011',
        purchaseExplanation:
            'پیش از شروع مسابقات بهاره، تمامی دستگاه‌های ثبت زمان بازبینی و باتری‌های پشتیبان تعویض شدند تا از قطعی یا خطای ثبت زمان در روز مسابقه جلوگیری شود.',
      ),
      FinancialPurchaseRecord(
        id: 'pur_3',
        title: 'تهیه کاپ، حکم قهرمانی و لوح نفرات برتر فصل',
        category: PurchaseCategory.welfare,
        amountRial: 95000000,
        dateLabel: '۱۴۰۵/۰۲/۲۰',
        vendorOrSource: 'کارگاه چاپ و تندیس نقش‌جهان',
        receiptCode: 'FIN-1405-022',
        purchaseExplanation:
            'هزینه تهیه جوایز و تندیس‌های رسمی برای نفرات برتر مربیان و کبوتران قهرمان مسابقات برگزارشده.',
      ),
    ],
  );

  @override
  Future<FinanceOverviewData> getFinanceOverview() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _data;
  }
}