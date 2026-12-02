import 'package:esf/core/supabase/esf_supabase_rest_client.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/profile/data/mock_profile_repository.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';
import 'package:esf/features/profile/domain/repositories/profile_repository.dart';

class SupabaseProfileRepository implements ProfileRepository {
  SupabaseProfileRepository({ProfileRepository? fallback})
      : _fallback = fallback ?? MockProfileRepository();

  final ProfileRepository _fallback;

  @override
  Future<UserProfileData> getProfile(InquiryActor actor) async {
    try {
      final rows = await EsfSupabaseRestClient.selectList(
        'profiles',
        query: 'select=*&id=eq.${actor.id}&limit=1',
      );
      if (rows.isNotEmpty && rows.first is Map) {
        final r = rows.first as Map;
        return UserProfileData(
          userId: '${r['id'] ?? actor.id}',
          fullName: '${r['full_name'] ?? actor.fullName}',
          phone: '${r['phone'] ?? actor.phone}',
          role: actor.role,
          clubName: r['club_name'] as String? ?? actor.clubName,
          loftName: r['loft_name'] as String?,
          avatarUrl: r['avatar_url'] as String?,
          bio: '${r['bio'] ?? ''}',
          trainerChampionshipsCount:
              (r['trainer_championships_count'] as num?)?.toInt() ?? 0,
          birdsChampionshipsCount:
              (r['birds_championships_count'] as num?)?.toInt() ?? 0,
          registeredBirdsCount:
              (r['registered_birds_count'] as num?)?.toInt() ?? 0,
        );
      }
    } catch (_) {}
    return await _fallback.getProfile(actor);
  }

  @override
  Future<UserProfileData> updateProfile({
    required String userId,
    required UpdateProfileInput input,
  }) async {
    final updated = await _fallback.updateProfile(userId: userId, input: input);
    try {
      await EsfSupabaseRestClient.upsertOne('profiles', {
        'id': userId,
        'full_name': input.fullName.trim(),
        'bio': input.bio.trim(),
        'loft_name': input.loftName?.trim(),
        'avatar_url': input.avatarUrl?.trim().isEmpty == true
            ? null
            : input.avatarUrl?.trim(),
      });
    } catch (_) {}
    return updated;
  }

  @override
  Future<List<PigeonInquiryRecord>> getFoundBirdInquiries(
    String ownerId,
  ) async {
    try {
      final rows = await EsfSupabaseRestClient.selectList(
        'pigeon_inquiries',
        query: 'select=*&owner_id=eq.$ownerId&order=created_at.desc',
      );
      if (rows.isNotEmpty) {
        final list = <PigeonInquiryRecord>[];
        for (final item in rows) {
          if (item is! Map) continue;
          list.add(
            PigeonInquiryRecord(
              id: '${item['id'] ?? ''}',
              plateCode: '${item['plate_code'] ?? ''}',
              ownerId: '${item['owner_id'] ?? ownerId}',
              ownerName: '${item['owner_name'] ?? ''}',
              ownerPhone: '${item['owner_phone'] ?? ''}',
              ownerClubName: item['owner_club_name'] as String?,
              pigeonName: item['pigeon_name'] as String?,
              inquirerId: '${item['inquirer_id'] ?? ''}',
              inquirerName: '${item['inquirer_name'] ?? ''}',
              inquirerPhone: '${item['inquirer_phone'] ?? ''}',
              locationNote: item['location_note'] as String?,
              createdAt: DateTime.tryParse('${item['created_at'] ?? ''}') ??
                  DateTime.now(),
            ),
          );
        }
        return list;
      }
    } catch (_) {}
    return await _fallback.getFoundBirdInquiries(ownerId);
  }
}