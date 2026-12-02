import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';
import 'package:esf/features/inquiry/domain/repositories/inquiry_repository.dart';

class MockInquiryRepository implements InquiryRepository {
  final List<PigeonInquiryRecord> _logs = [];

  static final Map<String, Map<String, String>> _knownPigeons = {
    'IR-2026-1029384': {
      'owner_id': 'trainer_101',
      'owner_name': 'مرتضی کاظمی',
      'owner_phone': '09131112233',
      'owner_club_name': 'باشگاه پرواز نقش‌جهان',
      'pigeon_name': 'شاهین زرشکی',
    },
    'IR-2025-4455667': {
      'owner_id': 'trainer_102',
      'owner_name': 'حسین نادری',
      'owner_phone': '09134445566',
      'owner_club_name': 'باشگاه زاینده‌رود',
      'pigeon_name': 'سربال سفید',
    },
  };

  @override
  Future<PigeonInquiryRecord?> submitInquiry({
    required ParsedPigeonPlate plate,
    required InquiryActor inquirer,
    String? locationNote,
  }) async {
    if (!inquirer.canInquiry) {
      throw StateError('کاربر مهمان مجاز به ثبت استعلام نیست.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 450));

    final ownerInfo = _knownPigeons[plate.normalizedCode];
    if (ownerInfo == null) {
      return null;
    }

    final record = PigeonInquiryRecord(
      id: 'inq_${DateTime.now().millisecondsSinceEpoch}',
      plateCode: plate.normalizedCode,
      ownerId: ownerInfo['owner_id']!,
      ownerName: ownerInfo['owner_name']!,
      ownerPhone: ownerInfo['owner_phone']!,
      ownerClubName: ownerInfo['owner_club_name'],
      pigeonName: ownerInfo['pigeon_name'],
      inquirerId: inquirer.id,
      inquirerName: inquirer.fullName,
      inquirerPhone: inquirer.phone,
      locationNote: locationNote?.trim().isEmpty == true
          ? null
          : locationNote?.trim(),
      createdAt: DateTime.now(),
    );

    _logs.insert(0, record);
    return record;
  }

  @override
  Future<List<PigeonInquiryRecord>> getFoundBirdInquiriesForOwner(
    String ownerId,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _logs.where((item) => item.ownerId == ownerId).toList();
  }
}