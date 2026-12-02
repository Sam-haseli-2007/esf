import 'package:esf/core/supabase/esf_supabase_rest_client.dart';
import 'package:esf/features/auth/data/mock_auth_repository.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';
import 'package:esf/features/auth/domain/repositories/auth_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository({AuthRepository? fallback})
      : _fallback = fallback ?? MockAuthRepository();

  final AuthRepository _fallback;

  @override
  Future<List<ClubOption>> getAvailableClubs() async {
    try {
      final rows = await EsfSupabaseRestClient.selectList(
        'clubs',
        query: 'select=id,name&order=name.asc',
      );
      if (rows.isEmpty) {
        return await _fallback.getAvailableClubs();
      }
      final clubs = <ClubOption>[];
      for (final item in rows) {
        if (item is Map) {
          final id = '${item['id'] ?? ''}';
          final name = '${item['name'] ?? ''}';
          if (id.isNotEmpty && name.isNotEmpty) {
            clubs.add(ClubOption(id: id, name: name));
          }
        }
      }
      return clubs.isEmpty ? await _fallback.getAvailableClubs() : clubs;
    } catch (_) {
      return await _fallback.getAvailableClubs();
    }
  }

  @override
  Future<String> sendOtpCode(String phone) async {
    return await _fallback.sendOtpCode(phone);
  }

  @override
  Future<AuthSessionResult?> verifyOtpAndCheckExisting({
    required String phone,
    required String code,
    required AuthMode mode,
  }) async {
    final cleanPhone = phone.trim();
    final cleanCode = code.trim();
    if (cleanCode != MockAuthRepository.testOtpCode) {
      throw StateError(
        'کد تایید واردشده صحیح نیست (کد تست: ${MockAuthRepository.testOtpCode}).',
      );
    }

    try {
      final rows = await EsfSupabaseRestClient.selectList(
        'profiles',
        query: 'select=*&phone=eq.$cleanPhone&limit=1',
      );
      if (rows.isNotEmpty && rows.first is Map) {
        final row = rows.first as Map;
        final roleStr = '${row['role'] ?? 'trainer'}';
        final role = roleStr == 'clubManager'
            ? AppUserRole.clubManager
            : (roleStr == 'guest' ? AppUserRole.guest : AppUserRole.trainer);
        return AuthSessionResult(
          actor: InquiryActor(
            id: '${row['id'] ?? 'trainer_$cleanPhone'}',
            fullName: '${row['full_name'] ?? 'مربی مجمع'}',
            phone: cleanPhone,
            role: role,
            clubName: row['club_name'] as String?,
          ),
          loftName: '${row['loft_name'] ?? ''}',
          city: '${row['city'] ?? 'اصفهان'}',
          loftArea: '${row['loft_area'] ?? ''}',
          bio: '${row['bio'] ?? ''}',
          avatarUrl: row['avatar_url'] as String?,
        );
      }
    } catch (_) {}

    return await _fallback.verifyOtpAndCheckExisting(
      phone: cleanPhone,
      code: cleanCode,
      mode: mode,
    );
  }

  @override
  Future<int> getClubEntryFeeRial(String clubId) async {
    try {
      final rows = await EsfSupabaseRestClient.selectList(
        'clubs',
        query: 'select=entry_fee_rial&id=eq.$clubId&limit=1',
      );
      if (rows.isNotEmpty && rows.first is Map) {
        final row = rows.first as Map;
        final raw = row['entry_fee_rial'];
        if (raw is int) return raw;
        if (raw is num) return raw.toInt();
        final parsed = int.tryParse('$raw');
        if (parsed != null) return parsed;
      }
    } catch (_) {}
    return await _fallback.getClubEntryFeeRial(clubId);
  }

  @override
  Future<AuthSessionResult> completeTrainerRegistrationAndPay({
    required TrainerOnboardingInput input,
    required int entryFeeRial,
  }) async {
    final session = await _fallback.completeTrainerRegistrationAndPay(
      input: input,
      entryFeeRial: entryFeeRial,
    );

    try {
      await EsfSupabaseRestClient.upsertOne('profiles', {
        'id': session.actor.id,
        'phone': input.phone.trim(),
        'full_name': input.fullName.trim(),
        'role': 'trainer',
        'club_id': input.clubId,
        'club_name': input.clubName,
        'loft_name': input.loftName.trim(),
        'city': input.city.trim(),
        'loft_area': input.loftArea.trim(),
        'bio': input.bio.trim(),
        'avatar_url': input.avatarUrl?.trim().isEmpty == true
            ? null
            : input.avatarUrl?.trim(),
        'entry_paid': true,
      });
    } catch (_) {}

    return session;
  }

  @override
  InquiryActor createGuestActor() => _fallback.createGuestActor();
}