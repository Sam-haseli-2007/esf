import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

enum AuthMode {
  login,
  register,
}

class ClubOption {
  const ClubOption({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

class TrainerOnboardingInput {
  const TrainerOnboardingInput({
    required this.phone,
    required this.fullName,
    required this.clubId,
    required this.clubName,
    required this.loftName,
    required this.city,
    required this.loftArea,
    required this.bio,
    this.avatarUrl,
  });

  final String phone;
  final String fullName;
  final String clubId;
  final String clubName;
  final String loftName;
  final String city;
  final String loftArea;
  final String bio;
  final String? avatarUrl;
}

class AuthSessionResult {
  const AuthSessionResult({
    required this.actor,
    required this.loftName,
    required this.city,
    required this.loftArea,
    required this.bio,
    this.avatarUrl,
    this.paymentRefCode,
  });

  final InquiryActor actor;
  final String loftName;
  final String city;
  final String loftArea;
  final String bio;
  final String? avatarUrl;
  final String? paymentRefCode;
}