import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/auction/domain/repositories/auction_repository.dart';
import 'package:esf/features/auction/presentation/widgets/auction_bid_box.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class AuctionDetailPage extends StatefulWidget {
  const AuctionDetailPage({
    super.key,
    required this.auction,
    required this.currentUser,
    required this.repository,
    this.onAuctionUpdated,
  });

  final AuctionListing auction;
  final InquiryActor currentUser;
  final AuctionRepository repository;
  final ValueChanged<AuctionListing>? onAuctionUpdated;

  @override
  State<AuctionDetailPage> createState() => _AuctionDetailPageState();
}

class _AuctionDetailPageState extends State<AuctionDetailPage> {
  late AuctionListing _auction = widget.auction;
  int _selectedPhotoIndex = 0;
  bool _isSubmittingBid = false;

  Future<void> _handleBid(int amountRial) async {
    setState(() => _isSubmittingBid = true);
    try {
      final updated = await widget.repository.placeBid(
        auctionId: _auction.id,
        bidder: widget.currentUser,
        amountRial: amountRial,
      );
      if (!mounted) return;
      setState(() {
        _auction = updated;
        _isSubmittingBid = false;
      });
      widget.onAuctionUpdated?.call(updated);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('پیشنهاد شما با موفقیت ثبت شد.')),
      );
    } on StateError catch (e) {
      if (!mounted) return;
      setState(() => _isSubmittingBid = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message)),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSubmittingBid = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('خطا در ثبت پیشنهاد.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final photos = _auction.galleryUrls.take(3).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_auction.pigeonName),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            EsfSpacing.pageHorizontal,
            EsfSpacing.md,
            EsfSpacing.pageHorizontal,
            EsfSpacing.xxl,
          ),
          children: [
            // ── ۱. گالری پرنده (حداکثر ۳ عکس) ──
            if (photos.isNotEmpty) ...[
              Container(
                height: 210,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLowest,
                  borderRadius: EsfRadius.lgAll,
                  border: Border.all(color: scheme.outlineVariant),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.network(
                  photos[_selectedPhotoIndex],
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Center(
                    child: Icon(
                      Icons.flutter_dash_rounded,
                      size: EsfSizes.iconHuge,
                      color: scheme.primary,
                    ),
                  ),
                ),
              ),
              if (photos.length > 1) ...[
                const SizedBox(height: EsfSpacing.xs),
                Row(
                  children: [
                    for (var i = 0; i < photos.length; i++)
                      GestureDetector(
                        onTap: () => setState(() => _selectedPhotoIndex = i),
                        child: Container(
                          width: 64,
                          height: 54,
                          margin: const EdgeInsetsDirectional.only(
                            end: EsfSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: EsfRadius.mdAll,
                            border: Border.all(
                              color: i == _selectedPhotoIndex
                                  ? scheme.primary
                                  : scheme.outlineVariant,
                              width: i == _selectedPhotoIndex ? 2 : 1,
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.network(
                            photos[i],
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Icon(
                              Icons.image_outlined,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: EsfSpacing.md),
            ],

            // ── ۲. مشخصات کبوتر و قهرمانی‌ها ──
            Container(
              padding: const EdgeInsets.all(EsfSpacing.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.lgAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _auction.pigeonName,
                          style: EsfTypography.h2.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          _auction.plateCode,
                          style: EsfTypography.body.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: EsfSpacing.xs),
                  Text(
                    'نژاد: ${_auction.breed}  •  رنگ: ${_auction.color}',
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),

                  if (_auction.championshipNotes.isNotEmpty) ...[
                    const Divider(height: EsfSpacing.lg),
                    Row(
                      children: [
                        const Icon(
                          Icons.emoji_events_rounded,
                          size: EsfSizes.iconMd,
                          color: EsfColors.warning,
                        ),
                        const SizedBox(width: EsfSpacing.xxs),
                        Text(
                          'قهرمانی‌ها و افتخارات (${toPersianDigits('${_auction.titlesCount}')})',
                          style: EsfTypography.h3.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: EsfSpacing.xs),
                    for (final note in _auction.championshipNotes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: EsfSpacing.xxs),
                        child: Text(
                          '• $note',
                          style: EsfTypography.bodySmall.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: EsfSpacing.md),

            // ── ۳. مربی و توضیحات کوتاه ──
            Container(
              padding: const EdgeInsets.all(EsfSpacing.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: EsfRadius.lgAll,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'مربی: ${_auction.trainerName}',
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                  Text(
                    _auction.clubName,
                    style: EsfTypography.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: EsfSpacing.sm),
                  Text(
                    _auction.description,
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: EsfSpacing.md),

            // ── ۴. بخش پیشنهاد پایه و بالاترین پیشنهاد ──
            Container(
              padding: const EdgeInsets.all(EsfSpacing.md),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.45),
                borderRadius: EsfRadius.lgAll,
                border: Border.all(
                  color: scheme.primary.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'پیشنهاد پایه:',
                        style: EsfTypography.bodySmall.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        '${RialFormatter.formatRial(_auction.basePriceRial)} (${RialFormatter.formatTomanFromRial(_auction.basePriceRial)})',
                        style: EsfTypography.bodySmall.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: EsfSpacing.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'بالاترین پیشنهاد تا الان:',
                        style: EsfTypography.body.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            RialFormatter.formatRial(_auction.highestBidRial),
                            style: EsfTypography.h3.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                          Text(
                            RialFormatter.formatTomanFromRial(
                              _auction.highestBidRial,
                            ),
                            style: EsfTypography.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (_auction.highestBidderName != null) ...[
                    const SizedBox(height: EsfSpacing.xxs),
                    Text(
                      'پیشنهاددهنده برتر: ${_auction.highestBidderName}',
                      style: EsfTypography.caption.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: EsfSpacing.md),

            // ── ۵. ثبت پیشنهاد جدید ──
            AuctionBidBox(
              canBid: widget.currentUser.canInquiry,
              isSubmitting: _isSubmittingBid,
              minSuggestedRial: _auction.minimumNextBidRial,
              onSubmitBid: _handleBid,
            ),
          ],
        ),
      ),
    );
  }
}