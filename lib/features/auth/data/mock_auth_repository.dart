import 'package:esf/features/auth/domain/models/auth_models.dart';
import 'package:esf/features/auth/domain/repositories/auth_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class MockAuthRepository implements AuthRepository {
  static const String testPhone = '09130001122';
  static const String testOtpCode = '12345';

  @override
  Future<List<ClubOption>> getAvailableClubs() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return const [
      ClubOption(id: 'club_naghsh_jahan', name: 'باشگاه پرواز نقش‌جهان'),
      ClubOption(id: 'club_zayandehrud', name: 'باشگاه مسافتی زاینده‌رود'),
      ClubOption(id: 'club_sepahan', name: 'باشگاه کبوتران مسافتی سپاهان'),
    ];
  }

  @override
  Future<String> sendOtpCode(String phone) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return testOtpCode;
  }

  @override
  Future<AuthSessionResult?> verifyOtpAndCheckExisting({
    required String phone,
    required String code,
    required AuthMode mode,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 280));

    final cleanPhone = phone.trim();
    final cleanCode = code.trim();

    if (cleanCode != testOtpCode) {
      throw StateError('کد تایید واردشده صحیح نیست (کد تست: $testOtpCode).');
    }

    if (cleanPhone == testPhone && mode == AuthMode.login) {
      return const AuthSessionResult(
        actor: InquiryActor(
          id: 'trainer_test_1',
          fullName: 'علی رضایی',
          phone: testPhone,
          role: AppUserRole.trainer,
          clubName: 'باشگاه پرواز نقش‌جهان',
        ),
        loftName: 'لافت پرواز نقش‌جهان',
        city: 'اصفهان',
        loftArea: 'شرق اصفهان',
        bio: 'مربی رسمی مجمع کبوتران مسافتی اصفهان.',
        avatarUrl:
            'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400',
        paymentRefCode: 'TEST-ENTRY-001',
      );
    }

    return null;
  }

  @override
  Future<int> getClubEntryFeeRial(String clubId) async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    return 5000000; // ۵،۰۰۰،۰۰۰ ریال (۵۰۰،۰۰۰ تومان) قابل تنظیم توسط سودو
  }

  @override
  Future<AuthSessionResult> completeTrainerRegistrationAndPay({
    required TrainerOnboardingInput input,
    required int entryFeeRial,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));

    return AuthSessionResult(
      actor: InquiryActor(
        id: 'trainer_${DateTime.now().millisecondsSinceEpoch}',
        fullName: input.fullName.trim(),
        phone: input.phone.trim(),
        role: AppUserRole.trainer,
        clubName: input.clubName,
      ),
      loftName: input.loftName.trim(),
      city: input.city.trim(),
      loftArea: input.loftArea.trim(),
      bio: input.bio.trim(),
      avatarUrl: input.avatarUrl?.trim().isEmpty == true
          ? null
          : input.avatarUrl?.trim(),
      paymentRefCode: 'ZP-${DateTime.now().millisecondsSinceEpoch % 1000000}',
    );
  }

  @override
  InquiryActor createGuestActor() {
    return const InquiryActor(
      id: 'guest_user',
      fullName: 'کاربر مهمان',
      phone: '',
      role: AppUserRole.guest,
    );
  }
}