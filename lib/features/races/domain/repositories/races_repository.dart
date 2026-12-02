import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/races/domain/models/race_entry_models.dart';
import 'package:esf/features/races/domain/models/race_models.dart';

/// قرارداد خواندن مسابقات و ثبت کبوتر/پرداخت ورودی مسابقه توسط مربی.
/// ایجاد، ویرایش، حذف مسابقه و مدیریت نهایی در پنل سودو انجام می‌شود.
abstract class RacesRepository {
  Future<List<RaceEvent>> getRaces({RaceScope? scopeFilter});

  Future<RaceEvent?> getRaceById(String raceId);

  /// دریافت لیست کبوترهای لافت مربی برای انتخاب در مسابقه پیشِ رو
  Future<List<LoftPigeon>> getTrainerAvailableBirds(String trainerId);

  /// دریافت وضعیت ثبت‌نام و پرداخت مربی در یک مسابقه
  Future<RaceTrainerEntryRegistration?> getTrainerRegistration({
    required String raceId,
    required InquiryActor trainer,
  });

  /// ذخیره لیست کبوترهای انتخاب‌شده توسط مربی برای مسابقه پیشِ رو
  Future<RaceTrainerEntryRegistration> saveEntryBirds({
    required RaceEvent race,
    required InquiryActor trainer,
    required List<LoftPigeon> selectedBirds,
  });

  /// پرداخت هزینه مسابقه (بر اساس تعداد کبوتر × نرخ هر کبوتر؛ آماده اتصال به درگاه زرین‌پال)
  Future<RaceTrainerEntryRegistration> payEntryFee({
    required RaceEvent race,
    required InquiryActor trainer,
  });

  /// آماده‌سازی داده‌های لیست مربیان و کبوترها با پلاک برای خروجی PDF در سودو
  Future<RacePdfRosterBundle> buildPdfRosterBundle(RaceEvent race);
}