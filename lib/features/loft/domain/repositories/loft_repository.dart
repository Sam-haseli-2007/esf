import 'package:esf/features/loft/domain/models/loft_models.dart';

/// قرارداد لایه داده لافت (قابل تعویض مستقیم با SupabaseLoftRepository)
abstract class LoftRepository {
  Future<List<LoftPigeon>> getTrainerPigeons(String trainerId);

  Future<LoftPigeon> addPigeon({
    required String trainerId,
    required NewPigeonInput input,
  });
}