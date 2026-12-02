import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class ClubMember {
  const ClubMember({
    required this.id,
    required this.fullName,
    required this.role,
    required this.loftName,
    required this.birdsCount,
    required this.trainerChampionshipsCount,
    this.phone,
    this.avatarUrl,
  });

  final String id;
  final String fullName;
  final AppUserRole role;
  final String loftName;
  final int birdsCount;
  final int trainerChampionshipsCount;
  final String? phone;
  final String? avatarUrl;

  bool get isClubManager => role == AppUserRole.clubManager;

  String get roleLabel =>
      isClubManager ? 'مدیر کلوپ' : 'مربی عضو';
}

class PigeonClub {
  const PigeonClub({
    required this.id,
    required this.name,
    required this.foundedYear,
    required this.managerId,
    required this.managerName,
    required this.bio,
    required this.cityArea,
    required this.members,
    this.logoUrl,
  });

  final String id;
  final String name;
  final int foundedYear;
  final String managerId;
  final String managerName;
  final String bio;
  final String cityArea;
  final String? logoUrl;
  final List<ClubMember> members;

  int get membersCount => members.length;

  int get totalBirdsCount =>
      members.fold(0, (sum, m) => sum + m.birdsCount);
}