import 'package:esf/core/supabase/esf_supabase_rest_client.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/races/data/mock_races_repository.dart';
import 'package:esf/features/races/domain/models/race_entry_models.dart';
import 'package:esf/features/races/domain/models/race_models.dart';
import 'package:esf/features/races/domain/repositories/races_repository.dart';

class SupabaseRacesRepository implements RacesRepository {
  SupabaseRacesRepository({RacesRepository? fallback})
      : _fallback = fallback ?? MockRacesRepository();

  final RacesRepository _fallback;

  @override
  Future<List<RaceEvent>> getRaces({RaceScope? scopeFilter}) async {
    try {
      final query = scopeFilter == null
          ? 'select=*&order=id.asc'
          : 'select=*&scope=eq.${scopeFilter.name}&order=id.asc';
      final rows = await EsfSupabaseRestClient.selectList('races', query: query);
      if (rows.isEmpty) {
        return await _fallback.getRaces(scopeFilter: scopeFilter);
      }

      final fallbackRaces = await _fallback.getRaces();
      final mapped = <RaceEvent>[];
      for (final item in rows) {
        if (item is! Map) continue;
        final id = '${item['id'] ?? ''}';
        if (id.isEmpty) continue;

        RaceEvent? template;
        for (final f in fallbackRaces) {
          if (f.id == id) {
            template = f;
            break;
          }
        }

        final scopeStr = '${item['scope'] ?? 'federation'}';
        final scope =
            scopeStr == 'club' ? RaceScope.club : RaceScope.federation;

        final statusStr = '${item['status'] ?? 'upcoming'}';
        final status = statusStr == 'live'
            ? RaceStatus.live
            : (statusStr == 'finished'
                ? RaceStatus.finished
                : RaceStatus.upcoming);

        mapped.add(
          RaceEvent(
            id: id,
            title: '${item['title'] ?? template?.title ?? 'مسابقه رسمی'}',
            scope: scope,
            status: status,
            clubName: item['club_name'] as String? ?? template?.clubName,
            feePerBirdRial:
                (item['fee_per_bird_rial'] as num?)?.toInt() ??
                    template?.feePerBirdRial ??
                    1500000,
            releaseOriginName:
                '${item['release_origin_name'] ?? template?.releaseOriginName ?? 'اصفهان'}',
            releaseLat: (item['release_lat'] as num?)?.toDouble() ??
                template?.releaseLat ??
                32.6546,
            releaseLng: (item['release_lng'] as num?)?.toDouble() ??
                template?.releaseLng ??
                51.6680,
            minDistanceKm: (item['min_distance_km'] as num?)?.toDouble() ??
                template?.minDistanceKm ??
                300.0,
            maxDistanceKm: (item['max_distance_km'] as num?)?.toDouble() ??
                template?.maxDistanceKm ??
                600.0,
            participantsTrainersCount:
                (item['participants_trainers_count'] as num?)?.toInt() ??
                    template?.participantsTrainersCount ??
                    0,
            participantsBirdsCount:
                (item['participants_birds_count'] as num?)?.toInt() ??
                    template?.participantsBirdsCount ??
                    0,
            releaseDateLabel:
                '${item['release_date_label'] ?? template?.releaseDateLabel ?? 'اعلام می‌شود'}',
            birdResults: template?.birdResults ?? const [],
            trainerResults: template?.trainerResults ?? const [],
            galleryMedia: template?.galleryMedia ?? const [],
          ),
        );
      }
      return mapped.isEmpty
          ? await _fallback.getRaces(scopeFilter: scopeFilter)
          : mapped;
    } catch (_) {
      return await _fallback.getRaces(scopeFilter: scopeFilter);
    }
  }

  @override
  Future<RaceEvent?> getRaceById(String raceId) async {
    final all = await getRaces();
    for (final r in all) {
      if (r.id == raceId) return r;
    }
    return await _fallback.getRaceById(raceId);
  }

  @override
  Future<List<LoftPigeon>> getTrainerAvailableBirds(String trainerId) async {
    try {
      final rows = await EsfSupabaseRestClient.selectList(
        'loft_pigeons',
        query: 'select=*&owner_id=eq.$trainerId',
      );
      if (rows.isNotEmpty) {
        final list = <LoftPigeon>[];
        for (final item in rows) {
          if (item is! Map) continue;
          final genderStr = '${item['gender'] ?? 'male'}';
          final catStr = '${item['category'] ?? 'racer'}';
          list.add(
            LoftPigeon(
              id: '${item['id'] ?? ''}',
              ownerId: '${item['owner_id'] ?? trainerId}',
              name: '${item['name'] ?? ''}',
              breed: '${item['breed'] ?? ''}',
              color: '${item['color'] ?? ''}',
              plateCode: '${item['plate_code'] ?? ''}',
              gender: genderStr == 'female'
                  ? PigeonGender.female
                  : PigeonGender.male,
              category:
                  catStr == 'breeder' ? PigeonCategory.breeder : PigeonCategory.racer,
              titlesCount: (item['titles_count'] as num?)?.toInt() ?? 0,
              createdAt: DateTime.tryParse('${item['created_at'] ?? ''}') ??
                  DateTime.now(),
            ),
          );
        }
        if (list.isNotEmpty) return list;
      }
    } catch (_) {}
    return await _fallback.getTrainerAvailableBirds(trainerId);
  }

  @override
  Future<RaceTrainerEntryRegistration?> getTrainerRegistration({
    required String raceId,
    required InquiryActor trainer,
  }) async {
    return await _fallback.getTrainerRegistration(
      raceId: raceId,
      trainer: trainer,
    );
  }

  @override
  Future<RaceTrainerEntryRegistration> saveEntryBirds({
    required RaceEvent race,
    required InquiryActor trainer,
    required List<LoftPigeon> selectedBirds,
  }) async {
    final saved = await _fallback.saveEntryBirds(
      race: race,
      trainer: trainer,
      selectedBirds: selectedBirds,
    );
    try {
      await EsfSupabaseRestClient.upsertOne('race_entry_registrations', {
        'id': saved.id,
        'race_id': race.id,
        'trainer_id': trainer.id,
        'trainer_name': trainer.fullName,
        'club_name': saved.clubName,
        'fee_per_bird_rial': race.feePerBirdRial,
        'status': saved.status.name,
        'payment_ref_code': saved.paymentRefCode,
      });
    } catch (_) {}
    return saved;
  }

  @override
  Future<RaceTrainerEntryRegistration> payEntryFee({
    required RaceEvent race,
    required InquiryActor trainer,
  }) async {
    final paid = await _fallback.payEntryFee(race: race, trainer: trainer);
    try {
      await EsfSupabaseRestClient.upsertOne('race_entry_registrations', {
        'id': paid.id,
        'race_id': race.id,
        'trainer_id': trainer.id,
        'trainer_name': trainer.fullName,
        'club_name': paid.clubName,
        'fee_per_bird_rial': race.feePerBirdRial,
        'status': paid.status.name,
        'payment_ref_code': paid.paymentRefCode,
      });
    } catch (_) {}
    return paid;
  }

  @override
  Future<RacePdfRosterBundle> buildPdfRosterBundle(RaceEvent race) async {
    return await _fallback.buildPdfRosterBundle(race);
  }
}