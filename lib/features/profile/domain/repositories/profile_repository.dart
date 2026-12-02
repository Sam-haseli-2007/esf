import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';

abstract class ProfileRepository {
  Future<UserProfileData> getProfile(InquiryActor actor);

  Future<UserProfileData> updateProfile({
    required String userId,
    required UpdateProfileInput input,
  });

  /// استعلام‌هایی که از پرنده‌های این مربی گرفته شده است (پرنده‌های پیدا شده)
  Future<List<PigeonInquiryRecord>> getFoundBirdInquiries(String ownerId);
}