import 'package:esf/features/clubs/domain/models/club_models.dart';

/// لایه خواندن باشگاه‌ها در اپ مربی/مدیر کلوپ/مهمان.
/// ایجاد، ویرایش و حذف باشگاه و اعضا منحصراً در اپ سودو انجام می‌شود.
abstract class ClubsRepository {
  Future<List<PigeonClub>> getClubs();

  Future<PigeonClub?> getClubById(String clubId);
}