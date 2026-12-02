import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/loft/domain/models/loft_models.dart';
import 'package:esf/features/races/domain/models/race_entry_models.dart';
import 'package:esf/features/races/domain/models/race_models.dart';
import 'package:esf/features/races/domain/repositories/races_repository.dart';

class MockRacesRepository implements RacesRepository {
  final Map<String, RaceTrainerEntryRegistration> _registrationsByKey = {};

  static final List<LoftPigeon> _availableLoftBirds = [
    LoftPigeon(
      id: 'pg_1',
      ownerId: 'trainer_test_1',
      name: 'شاهین زاینده‌رود',
      breed: 'جانسن (Janssen)',
      color: 'سبز پولکی',
      plateCode: 'IR-2024-1048291',
      gender: PigeonGender.male,
      category: PigeonCategory.racer,
      titlesCount: 7,
      createdAt: DateTime(2024, 5, 12),
    ),
    LoftPigeon(
      id: 'pg_3',
      ownerId: 'trainer_test_1',
      name: 'تندباد اصفهان',
      breed: 'آردن (Aarden)',
      color: 'سرخ',
      plateCode: 'IR-2025-5520194',
      gender: PigeonGender.male,
      category: PigeonCategory.racer,
      titlesCount: 2,
      createdAt: DateTime(2025, 2, 18),
    ),
    LoftPigeon(
      id: 'pg_5',
      ownerId: 'trainer_test_1',
      name: 'کماندار سپاهان',
      breed: 'ون لون (Van Loon)',
      color: 'ابلق',
      plateCode: 'IR-2025-7781203',
      gender: PigeonGender.female,
      category: PigeonCategory.racer,
      titlesCount: 1,
      createdAt: DateTime(2025, 4, 9),
    ),
  ];

  static final List<RaceEvent> _races = [
    RaceEvent(
      id: 'race_upcoming_1',
      title: 'مسابقه مسافت بلند ۶۰۰ کیلومتر تابستانه مجمع اصفهان',
      scope: RaceScope.federation,
      status: RaceStatus.upcoming,
      feePerBirdRial: 1500000,
      releaseOriginName: 'همدان - گردنه اسدآباد',
      releaseLat: 34.7825,
      releaseLng: 48.1185,
      minDistanceKm: 585.0,
      maxDistanceKm: 628.5,
      participantsTrainersCount: 92,
      participantsBirdsCount: 1120,
      releaseDateLabel: 'جمعه آینده • ساعت ۰۶:۰۰',
      birdResults: const [],
      trainerResults: const [],
      galleryMedia: const [
        RaceMediaItem(
          id: 'up_m1',
          url: 'https://images.unsplash.com/photo-1555169062-013468b47731?w=900',
          isVideo: false,
          caption: 'مسیر پیشنهادی و ایستگاه بازرسی مبدا رهاسازی',
        ),
      ],
    ),
    RaceEvent(
      id: 'race_esf_1',
      title: 'مسابقه بزرگ ۵۲۰ کیلومتر بهاره مجمع اصفهان',
      scope: RaceScope.federation,
      status: RaceStatus.finished,
      feePerBirdRial: 1200000,
      releaseOriginName: 'ساوه - محور قدیم همدان',
      releaseLat: 35.0213,
      releaseLng: 50.3566,
      minDistanceKm: 495.5,
      maxDistanceKm: 542.0,
      participantsTrainersCount: 148,
      participantsBirdsCount: 1840,
      releaseDateLabel: 'جمعه ۱۸ اردیبهشت ۱۴۰۵ • ساعت ۰۶:۱۵',
      birdResults: const [
        RaceBirdResult(
          rank: 1,
          pigeonName: 'سلطان زاینده‌رود',
          plateCode: 'IR-2024-1048291',
          trainerName: 'مرتضی کاظمی',
          clubName: 'باشگاه پرواز نقش‌جهان',
          averageSpeedMpm: 1412.6,
          distanceKm: 521.4,
          arrivalTimeLabel: '۱۲:۲۴:۱۰',
        ),
        RaceBirdResult(
          rank: 2,
          pigeonName: 'عقاب کویر',
          plateCode: 'IR-2025-3321980',
          trainerName: 'حسین نادری',
          clubName: 'باشگاه زاینده‌رود',
          averageSpeedMpm: 1398.4,
          distanceKm: 518.0,
          arrivalTimeLabel: '۱۲:۲۵:۳۲',
        ),
        RaceBirdResult(
          rank: 3,
          pigeonName: 'تندباد اصفهان',
          plateCode: 'IR-2025-5520194',
          trainerName: 'علی رضایی',
          clubName: 'باشگاه نقش‌جهان',
          averageSpeedMpm: 1389.1,
          distanceKm: 524.8,
          arrivalTimeLabel: '۱۲:۳۲:۴۵',
        ),
        RaceBirdResult(
          rank: 4,
          pigeonName: 'شاهین سفید',
          plateCode: 'IR-2024-7741209',
          trainerName: 'سعید محمدی',
          clubName: 'باشگاه سپاهان',
          averageSpeedMpm: 1376.8,
          distanceKm: 512.3,
          arrivalTimeLabel: '۱۲:۲۷:۰۵',
        ),
        RaceBirdResult(
          rank: 5,
          pigeonName: 'الماس زرشکی',
          plateCode: 'IR-2025-9910452',
          trainerName: 'حمیدرضا کریمی',
          clubName: 'باشگاه نصف‌جهان',
          averageSpeedMpm: 1368.2,
          distanceKm: 529.0,
          arrivalTimeLabel: '۱۲:۴۱:۱۸',
        ),
        RaceBirdResult(
          rank: 6,
          pigeonName: 'صاعقه جنوب',
          plateCode: 'IR-2024-6612304',
          trainerName: 'مهدی جعفری',
          clubName: 'باشگاه پرواز نقش‌جهان',
          averageSpeedMpm: 1354.9,
          distanceKm: 515.7,
          arrivalTimeLabel: '۱۲:۳۵:۴۰',
        ),
      ],
      trainerResults: const [
        RaceTrainerResult(
          rank: 1,
          trainerId: 'trainer_101',
          trainerName: 'مرتضی کاظمی',
          clubName: 'باشگاه پرواز نقش‌جهان',
          enteredBirdsCount: 18,
          returnedBirdsCount: 16,
          bestSpeedMpm: 1412.6,
          totalScore: 984.5,
        ),
        RaceTrainerResult(
          rank: 2,
          trainerId: 'trainer_102',
          trainerName: 'حسین نادری',
          clubName: 'باشگاه زاینده‌رود',
          enteredBirdsCount: 15,
          returnedBirdsCount: 14,
          bestSpeedMpm: 1398.4,
          totalScore: 961.0,
        ),
        RaceTrainerResult(
          rank: 3,
          trainerId: 'trainer_test_1',
          trainerName: 'علی رضایی',
          clubName: 'باشگاه نقش‌جهان',
          enteredBirdsCount: 14,
          returnedBirdsCount: 12,
          bestSpeedMpm: 1389.1,
          totalScore: 938.2,
        ),
      ],
      galleryMedia: const [
        RaceMediaItem(
          id: 'm_1',
          url: 'https://images.unsplash.com/photo-1555169062-013468b47731?w=900',
          isVideo: false,
          caption: 'لحظه باز شدن درِ قفس‌ها در مبدا رهاسازی ساوه',
        ),
        RaceMediaItem(
          id: 'm_2',
          url: 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=900',
          isVideo: false,
          caption: 'اوج‌گیری دسته‌جمعی کبوتران در دقایق اولیه',
        ),
        RaceMediaItem(
          id: 'v_1',
          url: 'https://example.com/race_release_clip1.mp4',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1444464666168-49d633b86797?w=900',
          isVideo: true,
          caption: 'ویدیو لحظه رهاسازی صبحگاهی (ثبت‌شده توسط سودو)',
          durationLabel: '۰۰:۴۲',
        ),
      ],
    ),
    RaceEvent(
      id: 'race_club_1',
      title: 'مسابقه سرعتی ۳۴۰ کیلومتر باشگاه نقش‌جهان',
      scope: RaceScope.club,
      clubName: 'باشگاه پرواز نقش‌جهان',
      status: RaceStatus.live,
      feePerBirdRial: 1000000,
      releaseOriginName: 'قم - سلفچگان',
      releaseLat: 34.4776,
      releaseLng: 50.4573,
      minDistanceKm: 325.0,
      maxDistanceKm: 358.4,
      participantsTrainersCount: 64,
      participantsBirdsCount: 720,
      releaseDateLabel: 'امروز • ساعت ۰۶:۴۵',
      birdResults: const [
        RaceBirdResult(
          rank: 1,
          pigeonName: 'صبا',
          plateCode: 'IR-2025-1102934',
          trainerName: 'علی رضایی',
          clubName: 'باشگاه پرواز نقش‌جهان',
          averageSpeedMpm: 1445.0,
          distanceKm: 341.2,
          arrivalTimeLabel: '۱۰:۴۱:۰۵',
        ),
      ],
      trainerResults: const [
        RaceTrainerResult(
          rank: 1,
          trainerId: 'trainer_test_1',
          trainerName: 'علی رضایی',
          clubName: 'باشگاه پرواز نقش‌جهان',
          enteredBirdsCount: 12,
          returnedBirdsCount: 11,
          bestSpeedMpm: 1445.0,
          totalScore: 950.0,
        ),
      ],
      galleryMedia: const [],
    ),
  ];

  String _key(String raceId, String trainerId) => '${raceId}__$trainerId';

  @override
  Future<List<RaceEvent>> getRaces({RaceScope? scopeFilter}) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (scopeFilter == null) return _races;
    return _races.where((r) => r.scope == scopeFilter).toList();
  }

  @override
  Future<RaceEvent?> getRaceById(String raceId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (final race in _races) {
      if (race.id == raceId) return race;
    }
    return null;
  }

  @override
  Future<List<LoftPigeon>> getTrainerAvailableBirds(String trainerId) async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    return _availableLoftBirds;
  }

  @override
  Future<RaceTrainerEntryRegistration?> getTrainerRegistration({
    required String raceId,
    required InquiryActor trainer,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _registrationsByKey[_key(raceId, trainer.id)];
  }

  @override
  Future<RaceTrainerEntryRegistration> saveEntryBirds({
    required RaceEvent race,
    required InquiryActor trainer,
    required List<LoftPigeon> selectedBirds,
  }) async {
    if (!trainer.canInquiry) {
      throw StateError('کاربر مهمان مجاز به ثبت کبوتر در مسابقه نیست.');
    }
    if (!race.isUpcoming) {
      throw StateError(
        'ثبت کبوتر فقط برای مسابقات پیشِ رو امکان‌پذیر است.',
      );
    }

    await Future<void>.delayed(const Duration(milliseconds: 280));
    final key = _key(race.id, trainer.id);
    final existing = _registrationsByKey[key];

    final mappedBirds = selectedBirds
        .map(
          (p) => RaceRegisteredBird(
            pigeonId: p.id,
            pigeonName: p.name,
            plateCode: p.plateCode,
            breed: p.breed,
            color: p.color,
          ),
        )
        .toList();

    final record = RaceTrainerEntryRegistration(
      id: existing?.id ?? 'entry_${DateTime.now().millisecondsSinceEpoch}',
      raceId: race.id,
      trainerId: trainer.id,
      trainerName: trainer.fullName,
      clubName: trainer.clubName ?? 'باشگاه عضو مجمع',
      feePerBirdRial: race.feePerBirdRial,
      birds: mappedBirds,
      status: existing?.isPaid == true &&
              existing?.birdsCount == mappedBirds.length
          ? RaceEntryPaymentStatus.paid
          : RaceEntryPaymentStatus.unpaid,
      paymentRefCode: existing?.isPaid == true &&
              existing?.birdsCount == mappedBirds.length
          ? existing?.paymentRefCode
          : null,
      updatedAt: DateTime.now(),
    );

    _registrationsByKey[key] = record;
    return record;
  }

  @override
  Future<RaceTrainerEntryRegistration> payEntryFee({
    required RaceEvent race,
    required InquiryActor trainer,
  }) async {
    if (!trainer.canInquiry) {
      throw StateError('کاربر مهمان مجاز به پرداخت هزینه مسابقه نیست.');
    }

    final key = _key(race.id, trainer.id);
    final current = _registrationsByKey[key];
    if (current == null || current.birdsCount == 0) {
      throw StateError('ابتدا کبوترهای خود را برای شرکت در مسابقه ثبت کنید.');
    }

    // محل اتصال درگاه زرین‌پال (در مرحله اتصال بک‌اند/درگاه واقعی جایگزین می‌شود)
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final paid = current.copyWith(
      status: RaceEntryPaymentStatus.paid,
      paymentRefCode: 'ZP-${DateTime.now().millisecondsSinceEpoch % 1000000}',
      updatedAt: DateTime.now(),
    );
    _registrationsByKey[key] = paid;
    return paid;
  }

  @override
  Future<RacePdfRosterBundle> buildPdfRosterBundle(RaceEvent race) async {
    final list = _registrationsByKey.values
        .where((r) => r.raceId == race.id && r.birdsCount > 0)
        .toList();
    return RacePdfRosterBundle(
      raceId: race.id,
      raceTitle: race.title,
      registrations: list,
    );
  }
}