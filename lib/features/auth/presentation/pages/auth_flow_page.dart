import 'dart:async';

import 'package:flutter/material.dart';

import 'package:esf/features/auth/data/mock_auth_repository.dart';
import 'package:esf/features/auth/domain/models/auth_models.dart';
import 'package:esf/features/auth/domain/repositories/auth_repository.dart';
import 'package:esf/features/auth/presentation/pages/auth_entry_page.dart';
import 'package:esf/features/auth/presentation/pages/club_entry_payment_page.dart';
import 'package:esf/features/auth/presentation/pages/complete_trainer_profile_page.dart';
import 'package:esf/features/auth/presentation/pages/phone_otp_page.dart';
import 'package:esf/features/auth/presentation/pages/welcome_page.dart';
import 'package:esf/features/auth/presentation/widgets/otp_boxes_input.dart';

enum _AuthScreenStage {
  welcome,
  entryChoice,
  phoneOtp,
  completeProfile,
  payment,
}

class AuthFlowPage extends StatefulWidget {
  const AuthFlowPage({
    super.key,
    required this.onAuthenticated,
    this.repository,
    this.startAtWelcome = true,
  });

  final ValueChanged<AuthSessionResult> onAuthenticated;
  final AuthRepository? repository;
  final bool startAtWelcome;

  @override
  State<AuthFlowPage> createState() => _AuthFlowPageState();
}

class _AuthFlowPageState extends State<AuthFlowPage> {
  late final AuthRepository _repository =
      widget.repository ?? MockAuthRepository();

  final GlobalKey<OtpBoxesInputState> _otpKey = GlobalKey<OtpBoxesInputState>();
  final TextEditingController _phoneController =
      TextEditingController(text: MockAuthRepository.testPhone);
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _loftNameController = TextEditingController();
  final TextEditingController _cityController =
      TextEditingController(text: 'اصفهان');
  final TextEditingController _loftAreaController = TextEditingController();
  final TextEditingController _avatarUrlController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  late _AuthScreenStage _stage =
      widget.startAtWelcome ? _AuthScreenStage.welcome : _AuthScreenStage.entryChoice;

  AuthMode _mode = AuthMode.login;
  String _otpValue = '';
  List<ClubOption> _clubs = const [];
  String? _selectedClubId;
  bool _codeSent = false;
  bool _isLoading = false;
  int _resendSeconds = 0;
  int _entryFeeRial = 5000000;
  String? _errorText;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _loadClubs();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _phoneController.dispose();
    _fullNameController.dispose();
    _loftNameController.dispose();
    _cityController.dispose();
    _loftAreaController.dispose();
    _avatarUrlController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _loadClubs() async {
    final list = await _repository.getAvailableClubs();
    if (!mounted) return;
    setState(() {
      _clubs = list;
      _selectedClubId = list.isNotEmpty ? list.first.id : null;
    });
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() => _resendSeconds = 45);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_resendSeconds <= 1) {
        timer.cancel();
        setState(() => _resendSeconds = 0);
      } else {
        setState(() => _resendSeconds--);
      }
    });
  }

  Future<void> _handleSendOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.length < 10) {
      setState(() => _errorText = 'شماره موبایل معتبر وارد کنید.');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    try {
      final hint = await _repository.sendOtpCode(phone);
      if (!mounted) return;
      setState(() {
        _codeSent = true;
        _isLoading = false;
      });
      if (phone == MockAuthRepository.testPhone && _otpValue.isEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _otpKey.currentState?.setCode(hint);
        });
      }
      _startResendTimer();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'خطا در ارسال کد تایید.';
      });
    }
  }

  Future<void> _handleVerifyOtp() async {
    if (_otpValue.trim().length < 5) {
      setState(() => _errorText = 'کد تایید ۵ رقمی را کامل وارد کنید.');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    try {
      final existing = await _repository.verifyOtpAndCheckExisting(
        phone: _phoneController.text.trim(),
        code: _otpValue.trim(),
        mode: _mode,
      );
      if (!mounted) return;

      if (existing != null) {
        setState(() => _isLoading = false);
        widget.onAuthenticated(existing);
        return;
      }

      final fee = await _repository.getClubEntryFeeRial(
        _selectedClubId ?? 'club_naghsh_jahan',
      );
      if (!mounted) return;
      setState(() {
        _entryFeeRial = fee;
        _isLoading = false;
        _stage = _AuthScreenStage.completeProfile;
      });
    } on StateError catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'خطا در تایید کد.';
      });
    }
  }

  Future<void> _handleProceedToPayment() async {
    if (_fullNameController.text.trim().isEmpty ||
        _loftNameController.text.trim().isEmpty ||
        _cityController.text.trim().isEmpty ||
        _loftAreaController.text.trim().isEmpty ||
        _selectedClubId == null) {
      setState(() {
        _errorText =
            'نام و نام خانوادگی، باشگاه، نام لافت، شهر و منطقه لافت را کامل وارد کنید.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    final fee = await _repository.getClubEntryFeeRial(_selectedClubId!);
    if (!mounted) return;
    setState(() {
      _entryFeeRial = fee;
      _isLoading = false;
      _stage = _AuthScreenStage.payment;
    });
  }

  TrainerOnboardingInput _buildInput() {
    final club = _clubs.firstWhere(
      (c) => c.id == _selectedClubId,
      orElse: () => const ClubOption(
        id: 'club_naghsh_jahan',
        name: 'باشگاه پرواز نقش‌جهان',
      ),
    );

    return TrainerOnboardingInput(
      phone: _phoneController.text.trim(),
      fullName: _fullNameController.text.trim(),
      clubId: club.id,
      clubName: club.name,
      loftName: _loftNameController.text.trim(),
      city: _cityController.text.trim(),
      loftArea: _loftAreaController.text.trim(),
      bio: _bioController.text.trim(),
      avatarUrl: _avatarUrlController.text.trim(),
    );
  }

  Future<void> _handleConfirmPayment() async {
    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    try {
      final session = await _repository.completeTrainerRegistrationAndPay(
        input: _buildInput(),
        entryFeeRial: _entryFeeRial,
      );
      if (!mounted) return;
      setState(() => _isLoading = false);
      widget.onAuthenticated(session);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'خطا در پرداخت ورودی و ساخت حساب.';
      });
    }
  }

  void _handleGuest() {
    final guest = _repository.createGuestActor();
    widget.onAuthenticated(
      AuthSessionResult(
        actor: guest,
        loftName: '',
        city: 'اصفهان',
        loftArea: '',
        bio: 'حساب مهمان با دسترسی مشاهده محدود',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case _AuthScreenStage.welcome:
        return WelcomePage(
          onGetStarted: () => setState(() {
            _errorText = null;
            _stage = _AuthScreenStage.entryChoice;
          }),
        );

      case _AuthScreenStage.entryChoice:
        return AuthEntryPage(
          onSelectMode: (selected) => setState(() {
            _mode = selected;
            _codeSent = false;
            _otpValue = '';
            _errorText = null;
            _stage = _AuthScreenStage.phoneOtp;
          }),
          onContinueAsGuest: _handleGuest,
          onBack: widget.startAtWelcome
              ? () => setState(() => _stage = _AuthScreenStage.welcome)
              : null,
        );

      case _AuthScreenStage.phoneOtp:
        return PhoneOtpPage(
          mode: _mode,
          phoneController: _phoneController,
          otpKey: _otpKey,
          codeSent: _codeSent,
          isLoading: _isLoading,
          resendSeconds: _resendSeconds,
          testPhoneHint: MockAuthRepository.testPhone,
          testCodeHint: MockAuthRepository.testOtpCode,
          errorText: _errorText,
          onOtpChanged: (val) => setState(() {
            _otpValue = val;
            _errorText = null;
          }),
          onSendOtp: _handleSendOtp,
          onVerifyOtp: _handleVerifyOtp,
          onEditPhone: () {
            _otpKey.currentState?.clearAll();
            setState(() {
              _codeSent = false;
              _otpValue = '';
              _errorText = null;
            });
          },
          onBack: () => setState(() {
            _errorText = null;
            _stage = _AuthScreenStage.entryChoice;
          }),
        );

      case _AuthScreenStage.completeProfile:
        return CompleteTrainerProfilePage(
          fullNameController: _fullNameController,
          loftNameController: _loftNameController,
          cityController: _cityController,
          loftAreaController: _loftAreaController,
          avatarUrlController: _avatarUrlController,
          bioController: _bioController,
          clubs: _clubs,
          selectedClubId: _selectedClubId,
          errorText: _errorText,
          onClubChanged: (id) => setState(() {
            _selectedClubId = id;
            _errorText = null;
          }),
          onNextToPayment: _handleProceedToPayment,
          onBack: () => setState(() {
            _errorText = null;
            _stage = _AuthScreenStage.phoneOtp;
          }),
        );

      case _AuthScreenStage.payment:
        return ClubEntryPaymentPage(
          input: _buildInput(),
          entryFeeRial: _entryFeeRial,
          isLoading: _isLoading,
          errorText: _errorText,
          onConfirmPayment: _handleConfirmPayment,
          onBack: () => setState(() {
            _errorText = null;
            _stage = _AuthScreenStage.completeProfile;
          }),
        );
    }
  }
}