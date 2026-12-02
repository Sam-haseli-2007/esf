import 'package:esf/features/finance/domain/models/finance_models.dart';

/// لایه خواندن گزارش‌ها و دارایی‌های مالی در اپ مربی/مدیر کلوپ/مهمان.
/// ثبت، ویرایش یا حذف اقلام مالی منحصراً در اپ سودو انجام می‌شود.
abstract class FinanceRepository {
  Future<FinanceOverviewData> getFinanceOverview();
}