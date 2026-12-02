import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class TrainerChampionshipTitle {
  const TrainerChampionshipTitle({
    required this.id,
    required this.title,
    required this.yearLabel,
    required this.rankLabel,
  });

  final String id;
  final String title;
  final String yearLabel;
  final String rankLabel;
}

class UserProfileData {
  const UserProfileData({
    required this.userId,
    required this.fullName,
    required this.phone,
    required this.role,
    required this.bio,
    required this.trainerChampionshipsCount,
    required this.birdsChampionshipsCount,
    required this.registeredBirdsCount,
    this.avatarUrl,
    this.clubName,
    this.loftName,
    this.trainerTitles = const [],
  });

  final String userId;
  final String fullName;
  final String phone;
  final AppUserRole role;
  final String bio;
  final String? avatarUrl;
  final String? clubName;
  final String? loftName;

  /// تعداد قهرمانی‌های خود مربی (نمایش با ستاره — مجزا از قهرمانی پرنده‌ها)
  final int trainerChampionshipsCount;
  final List<TrainerChampionshipTitle> trainerTitles;

  /// مجموع مقام‌های پرنده‌های ثبت‌شده در لافت (صرفاً جهت مقایسه تفکیکی)
  final int birdsChampionshipsCount;
  final int registeredBirdsCount;

  String get roleLabel {
    switch (role) {
      case AppUserRole.clubManager:
        return 'مدیر کلوپ';
      case AppUserRole.trainer:
        return 'مربی رسمی';
      case AppUserRole.guest:
        return 'کاربر مهمان';
    }
  }

  UserProfileData copyWith({
    String? fullName,
    String? bio,
    String? avatarUrl,
    String? loftName,
  }) {
    return UserProfileData(
      userId: userId,
      fullName: fullName ?? this.fullName,
      phone: phone,
      role: role,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      clubName: clubName,
      loftName: loftName ?? this.loftName,
      trainerChampionshipsCount: trainerChampionshipsCount,
      trainerTitles: trainerTitles,
      birdsChampionshipsCount: birdsChampionshipsCount,
      registeredBirdsCount: registeredBirdsCount,
    );
  }
}

class UpdateProfileInput {
  const UpdateProfileInput({
    required this.fullName,
    required this.bio,
    this.loftName,
    this.avatarUrl,
  });

  final String fullName;
  final String bio;
  final String? loftName;
  final String? avatarUrl;
}