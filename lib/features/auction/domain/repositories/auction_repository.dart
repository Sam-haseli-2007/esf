import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

abstract class AuctionRepository {
  /// دریافت لیست مزایده‌های برقرار بر اساس بازه زمانی تعیین‌شده توسط سودو
  Future<List<AuctionListing>> getActiveAuctions();

  /// ثبت پیشنهاد جدید روی یک مزایده (فقط برای مربی و مدیر کلوپ)
  Future<AuctionListing> placeBid({
    required String auctionId,
    required InquiryActor bidder,
    required int amountRial,
  });

  /// ارسال درخواست ثبت مزایده برای تایید/رد/تعلیق توسط سودو
  Future<AuctionRequestItem> submitAuctionRequest({
    required InquiryActor requester,
    required NewAuctionRequestInput input,
  });

  /// دریافت درخواست‌های مزایده ارسال‌شده توسط کاربر
  Future<List<AuctionRequestItem>> getMyAuctionRequests(String requesterId);
}