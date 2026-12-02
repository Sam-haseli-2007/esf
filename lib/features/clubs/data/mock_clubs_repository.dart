import 'package:esf/features/clubs/domain/models/club_models.dart';
import 'package:esf/features/clubs/domain/repositories/clubs_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class MockClubsRepository implements ClubsRepository {
  static final List<PigeonClub> _clubs = [
    const PigeonClub(
      id: 'club_naghsh_jahan',
      name: 'باشگاه پرواز نقش‌جهان',
      foundedYear: 1394,
      managerId: 'mgr_101',
      managerName: 'مرتضی کاظمی',
      cityArea: 'اصفهان - منطقه شرق و مرکزی',
      bio:
          'یکی از باسابقه‌ترین باشگاه‌های تخصصی کبوتران مسافتی اصفهان با تمرکز بر مسابقات مسافت بلند، ثبت دقیق زمان‌سنجی الکترونیک و آموزش مربیان جوان.',
      members: [
        ClubMember(
          id: 'mgr_101',
          fullName: 'مرتضی کاظمی',
          role: AppUserRole.clubManager,
          loftName: 'لافت قهرمانان نقش‌جهان',
          birdsCount: 42,
          trainerChampionshipsCount: 5,
          phone: '09131112233',
        ),
        ClubMember(
          id: 'trainer_test_1',
          fullName: 'علی رضایی',
          role: AppUserRole.trainer,
          loftName: 'لافت پرواز نقش‌جهان',
          birdsCount: 28,
          trainerChampionshipsCount: 3,
          phone: '09131234567',
        ),
        ClubMember(
          id: 'trainer_105',
          fullName: 'مهدی جعفری',
          role: AppUserRole.trainer,
          loftName: 'لافت صاعقه اصفهان',
          birdsCount: 31,
          trainerChampionshipsCount: 2,
          phone: '09137778899',
        ),
        ClubMember(
          id: 'trainer_109',
          fullName: 'رضا سلیمانی',
          role: AppUserRole.trainer,
          loftName: 'لافت آسمان آبی',
          birdsCount: 19,
          trainerChampionshipsCount: 0,
          phone: '09138889900',
        ),
      ],
    ),
    const PigeonClub(
      id: 'club_zayandehrud',
      name: 'باشگاه مسافتی زاینده‌رود',
      foundedYear: 1397,
      managerId: 'mgr_102',
      managerName: 'حسین نادری',
      cityArea: 'اصفهان - حاشیه زاینده‌رود و غرب',
      bio:
          'باشگاه فعال در برگزاری تمرین‌های گروهی هفتگی و لیگ‌های سرعتی و نیمه‌استقامت ویژه مربیان غرب اصفهان.',
      members: [
        ClubMember(
          id: 'mgr_102',
          fullName: 'حسین نادری',
          role: AppUserRole.clubManager,
          loftName: 'لافت زاینده‌رود',
          birdsCount: 36,
          trainerChampionshipsCount: 4,
          phone: '09134445566',
        ),
        ClubMember(
          id: 'trainer_112',
          fullName: 'امیرحسین مرادی',
          role: AppUserRole.trainer,
          loftName: 'لافت تندباد',
          birdsCount: 24,
          trainerChampionshipsCount: 1,
          phone: '09132223344',
        ),
        ClubMember(
          id: 'trainer_114',
          fullName: 'بهرام قاسمی',
          role: AppUserRole.trainer,
          loftName: 'لافت شاهین',
          birdsCount: 22,
          trainerChampionshipsCount: 1,
          phone: '09135556677',
        ),
      ],
    ),
    const PigeonClub(
      id: 'club_sepahan',
      name: 'باشگاه کبوتران مسافتی سپاهان',
      foundedYear: 1399,
      managerId: 'mgr_103',
      managerName: 'سعید محمدی',
      cityArea: 'اصفهان - جنوب و سپاهان‌شهر',
      bio:
          'باشگاه تخصصی پرورش و مسابقه کبوتران مسافتی با رویکرد استانداردسازی پلاک‌گذاری و برگزاری مسابقات هماهنگ با تقویم مجمع.',
      members: [
        ClubMember(
          id: 'mgr_103',
          fullName: 'سعید محمدی',
          role: AppUserRole.clubManager,
          loftName: 'لافت طلایی سپاهان',
          birdsCount: 39,
          trainerChampionshipsCount: 3,
          phone: '09139990011',
        ),
        ClubMember(
          id: 'trainer_120',
          fullName: 'حمیدرضا کریمی',
          role: AppUserRole.trainer,
          loftName: 'لافت الماس زرشکی',
          birdsCount: 27,
          trainerChampionshipsCount: 2,
          phone: '09136667788',
        ),
      ],
    ),
  ];

  @override
  Future<List<PigeonClub>> getClubs() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _clubs;
  }

  @override
  Future<PigeonClub?> getClubById(String clubId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (final club in _clubs) {
      if (club.id == clubId) return club;
    }
    return null;
  }
}