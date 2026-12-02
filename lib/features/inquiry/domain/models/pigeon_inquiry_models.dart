enum AppUserRole {
  guest,
  trainer,
  clubManager,
}

class InquiryActor {
  const InquiryActor({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.role,
    this.clubName,
  });

  final String id;
  final String fullName;
  final String phone;
  final AppUserRole role;
  final String? clubName;

  bool get canInquiry => role != AppUserRole.guest;
}

class ParsedPigeonPlate {
  const ParsedPigeonPlate({
    required this.countryCode,
    required this.year,
    required this.serialNumber,
    required this.normalizedCode,
  });

  final String countryCode;
  final int year;
  final String serialNumber;
  final String normalizedCode;

  String get formattedDisplay => '$countryCode - $year - $serialNumber';
}

class PigeonInquiryRecord {
  const PigeonInquiryRecord({
    required this.id,
    required this.plateCode,
    required this.ownerId,
    required this.ownerName,
    required this.ownerPhone,
    required this.inquirerId,
    required this.inquirerName,
    required this.inquirerPhone,
    required this.createdAt,
    this.ownerClubName,
    this.pigeonName,
    this.locationNote,
  });

  final String id;
  final String plateCode;
  final String ownerId;
  final String ownerName;
  final String ownerPhone;
  final String inquirerId;
  final String inquirerName;
  final String inquirerPhone;
  final DateTime createdAt;
  final String? ownerClubName;
  final String? pigeonName;
  final String? locationNote;

  Map<String, dynamic> toMap() {
    return {
      'plate_code': plateCode,
      'owner_id': ownerId,
      'owner_name': ownerName,
      'owner_phone': ownerPhone,
      'inquirer_id': inquirerId,
      'inquirer_name': inquirerName,
      'inquirer_phone': inquirerPhone,
      'created_at': createdAt.toIso8601String(),
      'owner_club_name': ownerClubName,
      'pigeon_name': pigeonName,
      'location_note': locationNote,
    };
  }
}

class PigeonPlateValidator {
  PigeonPlateValidator._();

  static final RegExp _pattern = RegExp(
    r'^([A-Z]{2,4})[-/\s]?(\d{4})[-/\s]?(\d{7})$',
    caseSensitive: false,
  );

  static ParsedPigeonPlate? parse(String rawInput) {
    final cleaned = rawInput.trim().toUpperCase();
    final match = _pattern.firstMatch(cleaned);
    if (match == null) return null;

    final country = match.group(1)!;
    final year = int.tryParse(match.group(2)!);
    final serial = match.group(3)!;

    if (year == null || year < 1990 || year > 2100) return null;

    return ParsedPigeonPlate(
      countryCode: country,
      year: year,
      serialNumber: serial,
      normalizedCode: '$country-$year-$serial',
    );
  }
}
