import 'package:esf/core/supabase/esf_supabase_rest_client.dart';
import 'package:esf/features/clubs/data/mock_clubs_repository.dart';
import 'package:esf/features/clubs/domain/models/club_models.dart';
import 'package:esf/features/clubs/domain/repositories/clubs_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class SupabaseClubsRepository implements ClubsRepository {
  SupabaseClubsRepository({ClubsRepository? fallback})
      : _fallback = fallback ?? MockClubsRepository();

  final ClubsRepository _fallback;

  @override
  Future<List<PigeonClub>> getClubs() async {
    try {
      final clubRows = await EsfSupabaseRestClient.selectList(
        'clubs',
        query: 'select=*&order=founded_year.asc',
      );
      if (clubRows.isEmpty) {
        return await _fallback.getClubs();
      }

      final memberRows = await EsfSupabaseRestClient.selectList(
        'profiles',
        query: 'select=*',
      );

      final result = <PigeonClub>[];
      for (final cItem in clubRows) {
        if (cItem is! Map) continue;
        final clubId = '${cItem['id'] ?? ''}';
        final members = <ClubMember>[];
        for (final mItem in memberRows) {
          if (mItem is! Map) continue;
          if ('${mItem['club_id'] ?? ''}' == clubId) {
            final roleStr = '${mItem['role'] ?? 'trainer'}';
            final role = roleStr == 'clubManager'
                ? AppUserRole.clubManager
                : AppUserRole.trainer;
            members.add(
              ClubMember(
                id: '${mItem['id'] ?? ''}',
                fullName: '${mItem['full_name'] ?? ''}',
                role: role,
                loftName: '${mItem['loft_name'] ?? 'لافت عضو'}',
                birdsCount:
                    (mItem['registered_birds_count'] as num?)?.toInt() ?? 0,
                trainerChampionshipsCount:
                    (mItem['trainer_championships_count'] as num?)?.toInt() ??
                        0,
                phone: mItem['phone'] as String?,
                avatarUrl: mItem['avatar_url'] as String?,
              ),
            );
          }
        }

        result.add(
          PigeonClub(
            id: clubId,
            name: '${cItem['name'] ?? ''}',
            foundedYear: (cItem['founded_year'] as num?)?.toInt() ?? 1395,
            managerId: '${cItem['manager_id'] ?? ''}',
            managerName: '${cItem['manager_name'] ?? ''}',
            cityArea: '${cItem['city_area'] ?? 'اصفهان'}',
            bio: '${cItem['bio'] ?? ''}',
            members: members,
          ),
        );
      }
      return result;
    } catch (_) {
      return await _fallback.getClubs();
    }
  }

  @override
  Future<PigeonClub?> getClubById(String clubId) async {
    final all = await getClubs();
    for (final c in all) {
      if (c.id == clubId) return c;
    }
    return await _fallback.getClubById(clubId);
  }
}