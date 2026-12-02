import 'package:esf/features/races/domain/models/race_entry_models.dart';

enum RaceScope {
  federation('Ù…Ø¬Ù…Ø¹ Ø§ØµÙÙ‡Ø§Ù†'),
  club('Ø¨Ø§Ø´Ú¯Ø§Ù‡ÛŒ');

  const RaceScope(this.label);
  final String label;
}

enum RaceStatus {
  upcoming('Ù¾ÛŒØ´Ù Ø±Ùˆ'),
  live('Ø¯Ø± Ø­Ø§Ù„ Ø¨Ø±Ú¯Ø²Ø§Ø±ÛŒ'),
  finished('Ù¾Ø§ÛŒØ§Ù† ÛŒØ§ÙØªÙ‡');

  const RaceStatus(this.label);
  final String label;
}

class RaceBirdResult {
  const RaceBirdResult({
    required this.rank,
    required this.pigeonName,
    required this.plateCode,
    required this.trainerName,
    required this.clubName,
    required this.averageSpeedMpm,
    required this.distanceKm,
    required this.arrivalTimeLabel,
  });

  final int rank;
  final String pigeonName;
  final String plateCode;
  final String trainerName;
  final String clubName;
  final double averageSpeedMpm;
  final double distanceKm;
  final String arrivalTimeLabel;
}

class RaceTrainerResult {
  const RaceTrainerResult({
    required this.rank,
    required this.trainerId,
    required this.trainerName,
    required this.clubName,
    required this.enteredBirdsCount,
    required this.returnedBirdsCount,
    required this.bestSpeedMpm,
    required this.totalScore,
  });

  final int rank;
  final String trainerId;
  final String trainerName;
  final String clubName;
  final int enteredBirdsCount;
  final int returnedBirdsCount;
  final double bestSpeedMpm;
  final double totalScore;
}

class RaceMediaItem {
  const RaceMediaItem({
    required this.id,
    required this.url,
    required this.isVideo,
    this.caption,
    this.thumbnailUrl,
    this.durationLabel,
  });

  final String id;
  final String url;
  final bool isVideo;
  final String? caption;
  final String? thumbnailUrl;
  final String? durationLabel;
}

class RaceEvent {
  const RaceEvent({
    required this.id,
    required this.title,
    required this.scope,
    required this.status,
    required this.releaseOriginName,
    required this.releaseLat,
    required this.releaseLng,
    required this.minDistanceKm,
    required this.maxDistanceKm,
    required this.participantsTrainersCount,
    required this.participantsBirdsCount,
    required this.releaseDateLabel,
    required this.birdResults,
    required this.trainerResults,
    required this.galleryMedia,
    this.feePerBirdRial = 1500000,
    this.clubName,
  });

  final String id;
  final String title;
  final RaceScope scope;
  final RaceStatus status;
  final String? clubName;
  final int feePerBirdRial;
  final String releaseOriginName;
  final double releaseLat;
  final double releaseLng;
  final double minDistanceKm;
  final double maxDistanceKm;
  final int participantsTrainersCount;
  final int participantsBirdsCount;
  final String releaseDateLabel;
  final List<RaceBirdResult> birdResults;
  final List<RaceTrainerResult> trainerResults;
  final List<RaceMediaItem> galleryMedia;

  bool get isUpcoming => status == RaceStatus.upcoming;

  List<RaceMediaItem> get photos =>
      galleryMedia.where((m) => !m.isVideo).take(5).toList();

  List<RaceMediaItem> get videos =>
      galleryMedia.where((m) => m.isVideo).take(2).toList();

  RaceEvent copyWith({
    int? participantsTrainersCount,
    int? participantsBirdsCount,
  }) {
    return RaceEvent(
      id: id,
      title: title,
      scope: scope,
      status: status,
      clubName: clubName,
      feePerBirdRial: feePerBirdRial,
      releaseOriginName: releaseOriginName,
      releaseLat: releaseLat,
      releaseLng: releaseLng,
      minDistanceKm: minDistanceKm,
      maxDistanceKm: maxDistanceKm,
      participantsTrainersCount:
          participantsTrainersCount ?? this.participantsTrainersCount,
      participantsBirdsCount:
          participantsBirdsCount ?? this.participantsBirdsCount,
      releaseDateLabel: releaseDateLabel,
      birdResults: birdResults,
      trainerResults: trainerResults,
      galleryMedia: galleryMedia,
    );
  }
}

class RacePdfRosterBundle {
  const RacePdfRosterBundle({
    required this.raceId, 
    required this.raceTitle,
    required this.registrations,
  });

  final String raceId;
  final String raceTitle;
  final List<RaceTrainerEntryRegistration> registrations;

  int get totalTrainers => registrations.length;
  int get totalBirds =>
      registrations.fold(0, (sum, r) => sum + r.birdsCount);

  List<Map<String, dynamic>> toExportPayload() {
    return registrations.map((r) => r.toPdfExportRow()).toList();
  }
}
