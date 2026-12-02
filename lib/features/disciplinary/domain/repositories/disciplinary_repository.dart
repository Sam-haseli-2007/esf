import 'package:esf/features/disciplinary/domain/models/disciplinary_models.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

/// قرارداد کمیته انضباطی؛ مدیریت نهایی آرا، ویرایش و حذف تصمیمات منحصراً در اپ سودو است.
abstract class DisciplinaryRepository {
  Future<DisciplinaryOverviewData> getOverview();

  Future<List<DisciplinaryCaseReport>> getSubmittedReports(String reporterId);

  Future<DisciplinaryCaseReport> submitCaseReport({
    required InquiryActor reporter,
    required NewDisciplinaryCaseInput input,
  });
}