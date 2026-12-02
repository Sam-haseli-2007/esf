import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/profile/domain/models/profile_models.dart';
import 'package:esf/features/profile/domain/repositories/profile_repository.dart';

class MockProfileRepository implements ProfileRepository {
  UserProfileData? _cached;

  @override
  Future<UserProfileData> getProfile(InquiryActor actor) async {
    await Future<void>.delayed(const Duration(milliseconds: 320));
    if (_cached != null && _cached!.userId == actor.id) {
      return _cached!;
    }

    _cached = UserProfileData(
      userId: actor.id,
      fullName: actor.fullName,
      phone: actor.phone,
      role: actor.role,
      clubName: actor.clubName ?? 'باشگاه پرواز نقش‌جهان',
      loftName: 'لافت پرواز نقش‌جهان',
      avatarUrl:
          'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400',
      bio:
          'مربی و پرورش‌دهنده کبوتران مسافتی مسافت بلند اصفهان. تمرکز بر نژادهای جانسن و ون لون.',
      trainerChampionshipsCount: 3,
      trainerTitles: const [
        TrainerChampionshipTitle(
          id: 'tt_1',
          title: 'قهرمان امتیاز کل فصل بهاره مجمع اصفهان',
          yearLabel: '۱۴۰۴',
          rankLabel: 'مقام اول مربیان',
        ),
        TrainerChampionshipTitle(
          id: 'tt_2',
          title: 'قهرمان لیگ سرعتی باشگاه نقش‌جهان',
          yearLabel: '۱۴۰۳',
          rankLabel: 'مقام اول مربیان',
        ),
        TrainerChampionshipTitle(
          id: 'tt_3',
          title: 'رتبه برتر مسافت ۶۰۰ کیلومتر استان اصفهان',
          yearLabel: '۱۴۰۳',
          rankLabel: 'مقام دوم مربیان',
        ),
      ],
      birdsChampionshipsCount: 15,
      registeredBirdsCount: 28,
    );

    return _cached!;
  }

  @override
  Future<UserProfileData> updateProfile({
    required String userId,
    required UpdateProfileInput input,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 280));
    final current = _cached!;
    _cached = current.copyWith(
      fullName: input.fullName.trim(),
      bio: input.bio.trim(),
      loftName: input.loftName?.trim(),
      avatarUrl: input.avatarUrl?.trim().isEmpty == true
          ? current.avatarUrl
          : input.avatarUrl?.trim(),
    );
    return _cached!;
  }

  @override
  Future<List<PigeonInquiryRecord>> getFoundBirdInquiries(
    String ownerId,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return [
      PigeonInquiryRecord(
        id: 'inq_901',
        plateCode: 'IR-2025-5520194',
        ownerId: ownerId,
        ownerName: 'علی رضایی',
        ownerPhone: '09131234567',
        ownerClubName: 'باشگاه نقش‌جهان',
        pigeonName: 'تندباد اصفهان',
        inquirerId: 'trainer_102',
        inquirerName: 'حسین نادری',
        inquirerPhone: '09134445566',
        locationNote: 'نزدیکی پل شهرستان، روی پشت‌بام لافت نشسته و سالم است.',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      PigeonInquiryRecord(
        id: 'inq_902',
        plateCode: 'IR-2024-1048291',
        ownerId: ownerId,
        ownerName: 'علی رضایی',
        ownerPhone: '09131234567',
        ownerClubName: 'باشگاه نقش‌جهان',
        pigeonName: 'شاهین زاینده‌رود',
        inquirerId: 'trainer_105',
        inquirerName: 'مهدی جعفری',
        inquirerPhone: '09137778899',
        locationNote: 'خمینی‌شهر - آب و دانه داده شد.',
        createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      ),
    ];
  }
}