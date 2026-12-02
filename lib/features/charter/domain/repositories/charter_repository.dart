import 'package:esf/features/charter/domain/models/charter_models.dart';

/// لایه خواندن اساس‌نامه در اپ مربی/مدیر کلوپ/مهمان.
/// ایجاد، ویرایش و بارگذاری ویس اساس‌نامه منحصراً توسط سودو انجام می‌شود.
abstract class CharterRepository {
  Future<ClubCharterData> getCharter();
}