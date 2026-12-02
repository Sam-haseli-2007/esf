import 'package:esf/features/auth/domain/models/auth_models.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

abstract class AuthRepository {
  Future<List<ClubOption>> getAvailableClubs();

  /// ارسال کد تایید (در گام بک‌اند به فراز اس ام اس / Edge Function متصل می‌شود)
  Future<String> sendOtpCode(String phone);

  /// بررسی کد OTP؛ اگر کاربر قبلاً ثبت‌نام کرده باشد سشن برمی‌گرداند وگرنه null
  Future<AuthSessionResult?> verifyOtpAndCheckExisting({
    required String phone,
    required String code,
    required AuthMode mode,
  });

  /// دریافت مبلغ ورودی کلوپ تعیین‌شده توسط سودو به ریال
  Future<int> getClubEntryFeeRial(String clubId);

  /// تکمیل پروفایل مربی و نهایی‌سازی حساب پس از پرداخت هزینه ورودی
  Future<AuthSessionResult> completeTrainerRegistrationAndPay({
    required TrainerOnboardingInput input,
    required int entryFeeRial,
  });

  InquiryActor createGuestActor();
}