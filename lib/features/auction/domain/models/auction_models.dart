import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

enum AuctionRequestStatus {
  pending('در انتظار بررسی سودو'),
  approved('تایید شده'),
  rejected('رد شده'),
  suspended('معلق شده');

  const AuctionRequestStatus(this.label);
  final String label;
}

class AuctionBid {
  const AuctionBid({
    required this.id,
    required this.bidderId,
    required this.bidderName,
    required this.amountRial,
    required this.createdAt,
  });

  final String id;
  final String bidderId;
  final String bidderName;
  final int amountRial;
  final DateTime createdAt;
}

class AuctionListing {
  const AuctionListing({
    required this.id,
    required this.pigeonName,
    required this.plateCode,
    required this.breed,
    required this.color,
    required this.titlesCount,
    required this.championshipNotes,
    required this.trainerId,
    required this.trainerName,
    required this.clubName,
    required this.description,
    required this.basePriceRial,
    required this.highestBidRial,
    required this.startsAt,
    required this.endsAt,
    required this.galleryUrls,
    this.highestBidderName,
    this.recentBids = const [],
  });

  final String id;
  final String pigeonName;
  final String plateCode;
  final String breed;
  final String color;
  final int titlesCount;
  final List<String> championshipNotes;
  final String trainerId;
  final String trainerName;
  final String clubName;
  final String description;
  final int basePriceRial;
  final int highestBidRial;
  final String? highestBidderName;
  final DateTime startsAt;
  final DateTime endsAt;
  /// حداکثر ۳ تصویر برای گالری پرنده
  final List<String> galleryUrls;
  final List<AuctionBid> recentBids;

  bool isActiveAt(DateTime now) =>
      now.isAfter(startsAt) && now.isBefore(endsAt);

  int get minimumNextBidRial =>
      highestBidRial > basePriceRial ? highestBidRial + 500000 : basePriceRial;

  AuctionListing copyWith({
    int? highestBidRial,
    String? highestBidderName,
    List<AuctionBid>? recentBids,
  }) {
    return AuctionListing(
      id: id,
      pigeonName: pigeonName,
      plateCode: plateCode,
      breed: breed,
      color: color,
      titlesCount: titlesCount,
      championshipNotes: championshipNotes,
      trainerId: trainerId,
      trainerName: trainerName,
      clubName: clubName,
      description: description,
      basePriceRial: basePriceRial,
      highestBidRial: highestBidRial ?? this.highestBidRial,
      highestBidderName: highestBidderName ?? this.highestBidderName,
      startsAt: startsAt,
      endsAt: endsAt,
      galleryUrls: galleryUrls,
      recentBids: recentBids ?? this.recentBids,
    );
  }
}

class AuctionRequestItem {
  const AuctionRequestItem({
    required this.id,
    required this.requesterId,
    required this.requesterName,
    required this.pigeonName,
    required this.plateCode,
    required this.description,
    required this.basePriceRial,
    required this.status,
    required this.createdAt,
    this.sudoNote,
  });

  final String id;
  final String requesterId;
  final String requesterName;
  final String pigeonName;
  final String plateCode;
  final String description;
  final int basePriceRial;
  final AuctionRequestStatus status;
  final DateTime createdAt;
  final String? sudoNote;

  Map<String, dynamic> toMap() {
    return {
      'requester_id': requesterId,
      'requester_name': requesterName,
      'pigeon_name': pigeonName,
      'plate_code': plateCode,
      'description': description,
      'base_price_rial': basePriceRial,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class NewAuctionRequestInput {
  const NewAuctionRequestInput({
    required this.pigeonName,
    required this.plate,
    required this.description,
    required this.basePriceRial,
  });

  final String pigeonName;
  final ParsedPigeonPlate plate;
  final String description;
  final int basePriceRial;
}

class RialFormatter {
  RialFormatter._();

  static const List<String> _persianDigits = [
    '۰',
    '۱',
    '۲',
    '۳',
    '۴',
    '۵',
    '۶',
    '۷',
    '۸',
    '۹',
  ];

  static String formatNumber(int value) {
    final isNegative = value < 0;
    final digits = value.abs().toString();
    final buffer = StringBuffer();

    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      if (i > 0 && remaining % 3 == 0) {
        buffer.write('،');
      }
      final digitIndex = digits.codeUnitAt(i) - 48;
      buffer.write(_persianDigits[digitIndex]);
    }

    return isNegative ? '-${buffer.toString()}' : buffer.toString();
  }

  static String formatRial(int rial) => '${formatNumber(rial)} ریال';

  static String formatTomanFromRial(int rial) {
    final toman = rial ~/ 10;
    return '${formatNumber(toman)} تومان';
  }
}