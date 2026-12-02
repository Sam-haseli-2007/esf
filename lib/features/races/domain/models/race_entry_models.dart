import 'package:esf/features/auction/domain/models/auction_models.dart';

enum RaceEntryPaymentStatus {
  unpaid('در انتظار پرداخت هزینه مسابقه'),
  paid('پرداخت‌شده و تاییدشده');

  const RaceEntryPaymentStatus(this.label);
  final String label;
}

class RaceRegisteredBird {
  const RaceRegisteredBird({
    required this.pigeonId,
    required this.pigeonName,
    required this.plateCode,
    required this.breed,
    required this.color,
  });

  final String pigeonId;
  final String pigeonName;
  final String plateCode;
  final String breed;
  final String color;
}

class RaceTrainerEntryRegistration {
  const RaceTrainerEntryRegistration({
    required this.id,
    required this.raceId,
    required this.trainerId,
    required this.trainerName,
    required this.clubName,
    required this.feePerBirdRial,
    required this.birds,
    required this.status,
    required this.updatedAt,
    this.paymentRefCode,
    this.sudoNote,
  });

  final String id;
  final String raceId;
  final String trainerId;
  final String trainerName;
  final String clubName;
  final int feePerBirdRial;
  final List<RaceRegisteredBird> birds;
  final RaceEntryPaymentStatus status;
  final DateTime updatedAt;
  final String? paymentRefCode;
  final String? sudoNote;

  int get birdsCount => birds.length;
  int get totalFeeRial => birdsCount * feePerBirdRial;
  bool get isPaid => status == RaceEntryPaymentStatus.paid;

  RaceTrainerEntryRegistration copyWith({
    List<RaceRegisteredBird>? birds,
    RaceEntryPaymentStatus? status,
    DateTime? updatedAt,
    String? paymentRefCode,
    String? sudoNote,
  }) {
    return RaceTrainerEntryRegistration(
      id: id,
      raceId: raceId,
      trainerId: trainerId,
      trainerName: trainerName,
      clubName: clubName,
      feePerBirdRial: feePerBirdRial,
      birds: birds ?? this.birds,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
      paymentRefCode: paymentRefCode ?? this.paymentRefCode,
      sudoNote: sudoNote ?? this.sudoNote,
    );
  }

  Map<String, dynamic> toPdfExportRow() {
    return {
      'race_id': raceId,
      'trainer_id': trainerId,
      'trainer_name': trainerName,
      'club_name': clubName,
      'birds_count': birdsCount,
      'total_fee_rial': totalFeeRial,
      'total_fee_toman': totalFeeRial ~/ 10,
      'payment_status': status.name,
      'pigeons': birds
          .map(
            (b) => {
              'name': b.pigeonName,
              'plate_code': b.plateCode,
              'breed': b.breed,
              'color': b.color,
            },
          )
          .toList(),
    };
  }
}

class RaceEntryPricing {
  RaceEntryPricing._();

  static String formatPerBirdRial(int rial) =>
      '${RialFormatter.formatNumber(rial)} ریال برای هر کبوتر';

  static String formatTotalRial(int rial) => RialFormatter.formatRial(rial);

  static String formatTotalToman(int rial) =>
      RialFormatter.formatTomanFromRial(rial);
}