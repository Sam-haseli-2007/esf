import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/loft/domain/repositories/loft_repository.dart';

class MockLoftRepository implements LoftRepository {
  final List<LoftPigeon> _pigeons = [
    LoftPigeon(
      id: 'pg_1',
      ownerId: 'trainer_test_1',
      name: 'شاهین زاینده‌رود',
      breed: 'جانسن (Janssen)',
      color: 'سبز پولکی',
      plateCode: 'IR-2024-1048291',
      gender: PigeonGender.male,
      category: PigeonCategory.racer,
      titlesCount: 7,
      createdAt: DateTime(2024, 5, 12),
    ),
    LoftPigeon(
      id: 'pg_2',
      ownerId: 'trainer_test_1',
      name: 'ملکه نقش‌جهان',
      breed: 'ون لون (Van Loon)',
      color: 'سفید کله‌دار',
      plateCode: 'IR-2023-8834120',
      gender: PigeonGender.female,
      category: PigeonCategory.breeder,
      titlesCount: 6,
      createdAt: DateTime(2023, 9, 3),
    ),
    LoftPigeon(
      id: 'pg_3',
      ownerId: 'trainer_test_1',
      name: 'تندباد اصفهان',
      breed: 'آردن (Aarden)',
      color: 'سرخ',
      plateCode: 'IR-2025-5520194',
      gender: PigeonGender.male,
      category: PigeonCategory.racer,
      titlesCount: 2,
      createdAt: DateTime(2025, 2, 18),
    ),
    LoftPigeon(
      id: 'pg_4',
      ownerId: 'trainer_test_1',
      name: 'پسر طلایی',
      breed: 'مولنار (Meulemans)',
      color: 'ابلق',
      plateCode: 'IR-2026-1029384',
      gender: PigeonGender.unknown,
      category: PigeonCategory.squab,
      titlesCount: 0,
      createdAt: DateTime(2026, 3, 1),
    ),
  ];

  @override
  Future<List<LoftPigeon>> getTrainerPigeons(String trainerId) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return List<LoftPigeon>.unmodifiable(_pigeons);
  }

  @override
  Future<LoftPigeon> addPigeon({
    required String trainerId,
    required NewPigeonInput input,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));

    final created = LoftPigeon(
      id: 'pg_${DateTime.now().millisecondsSinceEpoch}',
      ownerId: trainerId,
      name: input.name.trim(),
      breed: input.breed.trim(),
      color: input.color.trim(),
      plateCode: input.plate.normalizedCode,
      gender: input.gender,
      category: input.category,
      titlesCount: 0,
      createdAt: DateTime.now(),
    );

    _pigeons.insert(0, created);
    return created;
  }
}