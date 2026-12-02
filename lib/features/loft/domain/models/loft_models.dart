import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

enum PigeonGender {
  male,
  female,
  unknown;

  String get label {
    switch (this) {
      case PigeonGender.male:
        return 'نر';
      case PigeonGender.female:
        return 'ماده';
      case PigeonGender.unknown:
        return 'نامشخص';
    }
  }
}

enum PigeonCategory {
  racer,
  breeder,
  squab;

  String get label {
    switch (this) {
      case PigeonCategory.racer:
        return 'مسابقه‌دهنده';
      case PigeonCategory.breeder:
        return 'مولد';
      case PigeonCategory.squab:
        return 'جوجه';
    }
  }

  String get shortDescription {
    switch (this) {
      case PigeonCategory.racer:
        return 'آماده شرکت در مسابقات';
      case PigeonCategory.breeder:
        return 'تولید نسل و جفت‌گیری';
      case PigeonCategory.squab:
        return 'جوان و در حال آموزش';
    }
  }
}

class LoftOwnerSummary {
  const LoftOwnerSummary({
    required this.trainerId,
    required this.trainerName,
    required this.loftName,
    this.avatarUrl,
    this.clubName,
  });

  final String trainerId;
  final String trainerName;
  final String loftName;
  final String? avatarUrl;
  final String? clubName;
}

class LoftPigeon {
  const LoftPigeon({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.breed,
    required this.color,
    required this.plateCode,
    required this.gender,
    required this.category,
    required this.createdAt,
    this.titlesCount = 0,
  });

  final String id;
  final String ownerId;
  final String name;
  final String breed;
  final String color;
  final String plateCode;
  final PigeonGender gender;
  final PigeonCategory category;
  final DateTime createdAt;

  /// تعداد مقام‌های قهرمانی ثبت‌شده برای پرنده
  final int titlesCount;

  bool get hasTitle => titlesCount > 0;

  /// کبوتران با بیش از ۵ مقام قهرمانی بج ویژه دریافت می‌کنند
  bool get hasEliteChampionBadge => titlesCount > 5;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'owner_id': ownerId,
      'name': name,
      'breed': breed,
      'color': color,
      'plate_code': plateCode,
      'gender': gender.name,
      'category': category.name,
      'titles_count': titlesCount,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class NewPigeonInput {
  const NewPigeonInput({
    required this.name,
    required this.breed,
    required this.color,
    required this.plate,
    required this.gender,
    required this.category,
  });

  final String name;
  final String breed;
  final String color;
  final ParsedPigeonPlate plate;
  final PigeonGender gender;
  final PigeonCategory category;
}