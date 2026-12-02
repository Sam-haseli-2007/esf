import 'package:flutter/foundation.dart';

import 'package:esf/features/auth/domain/models/auth_models.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class EsfSessionController extends ChangeNotifier {
  EsfSessionController._();

  static final EsfSessionController instance = EsfSessionController._();

  AuthSessionResult _session = const AuthSessionResult(
    actor: InquiryActor(
      id: 'trainer_test_1',
      fullName: 'علی رضایی',
      phone: '09130001122',
      role: AppUserRole.trainer,
      clubName: 'باشگاه پرواز نقش‌جهان',
    ),
    loftName: 'لافت پرواز نقش‌جهان',
    city: 'اصفهان',
    loftArea: 'شرق اصفهان',
    bio: 'مربی رسمی مسابقات مسافت بلند مجمع کبوتران مسافتی اصفهان.',
    avatarUrl:
        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400',
    paymentRefCode: 'TEST-ENTRY-001',
  );

  AuthSessionResult get session => _session;
  InquiryActor get currentUser => _session.actor;
  bool get isGuest => _session.actor.role == AppUserRole.guest;

  void setSession(AuthSessionResult newSession) {
    _session = newSession;
    notifyListeners();
  }

  void switchToGuest() {
    _session = const AuthSessionResult(
      actor: InquiryActor(
        id: 'guest_user',
        fullName: 'کاربر مهمان',
        phone: '',
        role: AppUserRole.guest,
      ),
      loftName: '',
      city: 'اصفهان',
      loftArea: '',
      bio: 'حساب مهمان با دسترسی مشاهده محدود',
    );
    notifyListeners();
  }
}