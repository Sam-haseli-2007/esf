import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/auction/domain/repositories/auction_repository.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class MockAuctionRepository implements AuctionRepository {
  final List<AuctionListing> _auctions = [
    AuctionListing(
      id: 'auc_101',
      pigeonName: 'سلطان زاینده‌رود',
      plateCode: 'IR-2024-1048291',
      breed: 'جانسن (Janssen)',
      color: 'سبز پولکی',
      titlesCount: 7,
      championshipNotes: [
        'مقام اول مسابقه ۵۲۰ کیلومتر مجمع اصفهان (۱۴۰۴)',
        'مقام دوم مسابقه ۶۵۰ کیلومتر قهرمانان استان',
        'دارای بج ویژه بیش از ۵ قهرمانی رسمی',
      ],
      trainerId: 'trainer_101',
      trainerName: 'مرتضی کاظمی',
      clubName: 'باشگاه پرواز نقش‌جهان',
      description:
          'پرنده آماده، بال‌دار و بسیار باهوش در مسیرهای کوهستانی و باد مخالف. شجره‌نامه کامل در لافت موجود است.',
      basePriceRial: 35000000,
      highestBidRial: 52000000,
      highestBidderName: 'حسین نادری',
      startsAt: DateTime.now().subtract(const Duration(hours: 6)),
      endsAt: DateTime.now().add(const Duration(hours: 18, minutes: 30)),
      galleryUrls: const [
        'https://images.unsplash.com/photo-1555169062-013468b47731?w=800',
        'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=800',
        'https://images.unsplash.com/photo-1520808663317-647b476a81b9?w=800',
      ],
      recentBids: [
        AuctionBid(
          id: 'b_1',
          bidderId: 'trainer_102',
          bidderName: 'حسین نادری',
          amountRial: 52000000,
          createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
        ),
        AuctionBid(
          id: 'b_2',
          bidderId: 'trainer_103',
          bidderName: 'سعید محمدی',
          amountRial: 45000000,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        ),
      ],
    ),
    AuctionListing(
      id: 'auc_102',
      pigeonName: 'طوفان کویر',
      plateCode: 'IR-2025-8834120',
      breed: 'ون لون (Van Loon)',
      color: 'سفید کله‌دار',
      titlesCount: 3,
      championshipNotes: [
        'مقام اول مسابقه ۴۰۰ کیلومتر باشگاه زاینده‌رود',
        'مقام سوم مسابقه استانی بهاره',
      ],
      trainerId: 'trainer_102',
      trainerName: 'حسین نادری',
      clubName: 'باشگاه زاینده‌رود',
      description:
          'نسل مستقیم وارداتی با استقامت بالا و بازگشت سریع در روزهای گرم.',
      basePriceRial: 20000000,
      highestBidRial: 20000000,
      highestBidderName: null,
      startsAt: DateTime.now().subtract(const Duration(hours: 2)),
      endsAt: DateTime.now().add(const Duration(days: 1, hours: 5)),
      galleryUrls: const [
        'https://images.unsplash.com/photo-1548550023-2bdb3c5beed7?w=800',
        'https://images.unsplash.com/photo-1444464666168-49d633b86797?w=800',
      ],
      recentBids: const [],
    ),
  ];

  final List<AuctionRequestItem> _requests = [
    AuctionRequestItem(
      id: 'req_1',
      requesterId: 'trainer_test_1',
      requesterName: 'علی رضایی',
      pigeonName: 'عقاب سفید',
      plateCode: 'IR-2025-5520194',
      description: 'مقام دوم مسیر کاشان - اصفهان، آماده شرکت در مزایده هفتگی.',
      basePriceRial: 25000000,
      status: AuctionRequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  @override
  Future<List<AuctionListing>> getActiveAuctions() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final now = DateTime.now();
    return _auctions.where((a) => a.isActiveAt(now)).toList();
  }

  @override
  Future<AuctionListing> placeBid({
    required String auctionId,
    required InquiryActor bidder,
    required int amountRial,
  }) async {
    if (!bidder.canInquiry) {
      throw StateError('کاربر مهمان مجاز به ثبت پیشنهاد در مزایده نیست.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));
    final idx = _auctions.indexWhere((a) => a.id == auctionId);
    if (idx == -1) {
      throw StateError('مزایده مورد نظر یافت نشد.');
    }

    final current = _auctions[idx];
    if (!current.isActiveAt(DateTime.now())) {
      throw StateError('مهلت زمانی این مزایده به پایان رسیده است.');
    }

    if (amountRial <= current.highestBidRial &&
        current.recentBids.isNotEmpty) {
      throw StateError('پیشنهاد شما باید بیشتر از بالاترین پیشنهاد فعلی باشد.');
    }

    if (amountRial < current.basePriceRial) {
      throw StateError('پیشنهاد نمی‌تواند کمتر از قیمت پایه باشد.');
    }

    final newBid = AuctionBid(
      id: 'bid_${DateTime.now().millisecondsSinceEpoch}',
      bidderId: bidder.id,
      bidderName: bidder.fullName,
      amountRial: amountRial,
      createdAt: DateTime.now(),
    );

    final updated = current.copyWith(
      highestBidRial: amountRial,
      highestBidderName: bidder.fullName,
      recentBids: [newBid, ...current.recentBids],
    );

    _auctions[idx] = updated;
    return updated;
  }

  @override
  Future<AuctionRequestItem> submitAuctionRequest({
    required InquiryActor requester,
    required NewAuctionRequestInput input,
  }) async {
    if (!requester.canInquiry) {
      throw StateError('کاربر مهمان مجاز به ارسال درخواست مزایده نیست.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 300));
    final item = AuctionRequestItem(
      id: 'req_${DateTime.now().millisecondsSinceEpoch}',
      requesterId: requester.id,
      requesterName: requester.fullName,
      pigeonName: input.pigeonName.trim(),
      plateCode: input.plate.normalizedCode,
      description: input.description.trim(),
      basePriceRial: input.basePriceRial,
      status: AuctionRequestStatus.pending,
      createdAt: DateTime.now(),
    );

    _requests.insert(0, item);
    return item;
  }

  @override
  Future<List<AuctionRequestItem>> getMyAuctionRequests(
    String requesterId,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _requests.where((r) => r.requesterId == requesterId).toList();
  }
}