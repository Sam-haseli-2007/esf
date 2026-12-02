import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/widgets/loaders/esf_bird_loader.dart';
import 'package:esf/features/auction/data/mock_auction_repository.dart';
import 'package:esf/features/auction/domain/models/auction_models.dart';
import 'package:esf/features/auction/domain/repositories/auction_repository.dart';
import 'package:esf/features/auction/presentation/pages/auction_detail_page.dart';
import 'package:esf/features/auction/presentation/widgets/auction_card.dart';
import 'package:esf/features/auction/presentation/widgets/auction_request_sheet.dart';
import 'package:esf/features/inquiry/domain/models/pigeon_inquiry_models.dart';

class AuctionsListPage extends StatefulWidget {
  const AuctionsListPage({
    super.key,
    required this.currentUser,
    this.repository,
  });

  final InquiryActor currentUser;
  final AuctionRepository? repository;

  @override
  State<AuctionsListPage> createState() => _AuctionsListPageState();
}

class _AuctionsListPageState extends State<AuctionsListPage> {
  late final AuctionRepository _repository =
      widget.repository ?? MockAuctionRepository();

  List<AuctionListing> _auctions = const [];
  List<AuctionRequestItem> _myRequests = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final active = await _repository.getActiveAuctions();
    final requests = widget.currentUser.canInquiry
        ? await _repository.getMyAuctionRequests(widget.currentUser.id)
        : const <AuctionRequestItem>[];

    if (!mounted) return;
    setState(() {
      _auctions = active;
      _myRequests = requests;
      _isLoading = false;
    });
  }

  Future<void> _openRequestSheet() async {
    if (!widget.currentUser.canInquiry) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('کاربر مهمان امکان ارسال درخواست مزایده ندارد.'),
        ),
      );
      return;
    }

    await AuctionRequestSheet.show(
      context,
      onSubmit: (input) async {
        final created = await _repository.submitAuctionRequest(
          requester: widget.currentUser,
          input: input,
        );
        if (!mounted) return;
        setState(() {
          _myRequests = [created, ..._myRequests];
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('درخواست مزایده با موفقیت برای سودو ارسال شد.'),
          ),
        );
      },
    );
  }

  void _openDetail(AuctionListing item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AuctionDetailPage(
          auction: item,
          currentUser: widget.currentUser,
          repository: _repository,
          onAuctionUpdated: (updated) {
            setState(() {
              _auctions = _auctions
                  .map((a) => a.id == updated.id ? updated : a)
                  .toList();
            });
          },
        ),
      ),
    );
  }

  Color _statusColor(BuildContext context, AuctionRequestStatus status) {
    final scheme = Theme.of(context).colorScheme;
    switch (status) {
      case AuctionRequestStatus.approved:
        return EsfColors.success;
      case AuctionRequestStatus.rejected:
        return scheme.error;
      case AuctionRequestStatus.suspended:
        return EsfColors.warning;
      case AuctionRequestStatus.pending:
        return scheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final canRequest = widget.currentUser.canInquiry;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مزایده کبوتران'),
        ),
        floatingActionButton: canRequest
            ? FloatingActionButton.extended(
                onPressed: _openRequestSheet,
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                icon: const Icon(Icons.add_rounded, size: EsfSizes.iconLg),
                label: Text('درخواست مزایده', style: EsfTypography.button),
              )
            : null,
        body: _isLoading
            ? const Center(
                child: EsfBirdLoader(label: 'در حال بارگذاری مزایده‌ها...'),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(
                  EsfSpacing.pageHorizontal,
                  EsfSpacing.md,
                  EsfSpacing.pageHorizontal,
                  96,
                ),
                children: [
                  if (!canRequest) ...[
                    Container(
                      padding: const EdgeInsets.all(EsfSpacing.md),
                      margin: const EdgeInsets.only(bottom: EsfSpacing.md),
                      decoration: BoxDecoration(
                        color: scheme.errorContainer.withValues(alpha: 0.45),
                        borderRadius: EsfRadius.lgAll,
                        border: Border.all(
                          color: scheme.error.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.lock_outline_rounded,
                            color: scheme.error,
                          ),
                          const SizedBox(width: EsfSpacing.xs),
                          Expanded(
                            child: Text(
                              'شما با حساب مهمان وارد شده‌اید؛ مشاهده مزایده‌ها آزاد است اما ثبت پیشنهاد و ارسال درخواست مزایده غیرفعال است.',
                              style: EsfTypography.bodySmall.copyWith(
                                color: scheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  Text(
                    'مزایده‌های برقرار',
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: EsfSpacing.listItemGap),

                  if (_auctions.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(EsfSpacing.lg),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerLowest,
                        borderRadius: EsfRadius.lgAll,
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                      child: Text(
                        'در حال حاضر مزایده‌ای در بازه زمانی فعال قرار ندارد.',
                        textAlign: TextAlign.center,
                        style: EsfTypography.bodySmall.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  else
                    for (final item in _auctions)
                      AuctionCard(
                        auction: item,
                        onTap: () => _openDetail(item),
                      ),

                  if (canRequest && _myRequests.isNotEmpty) ...[
                    const SizedBox(height: EsfSpacing.lg),
                    Text(
                      'درخواست‌های مزایده من (وضعیت بررسی سودو)',
                      style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: EsfSpacing.listItemGap),
                    for (final req in _myRequests)
                      Container(
                        margin: const EdgeInsets.only(
                          bottom: EsfSpacing.listItemGap,
                        ),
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
                                    '${req.pigeonName} (${req.plateCode})',
                                    style: EsfTypography.h3.copyWith(
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: EsfSpacing.sm,
                                    vertical: EsfSpacing.xxs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _statusColor(context, req.status)
                                        .withValues(alpha: 0.14),
                                    borderRadius: EsfRadius.capsuleAll,
                                  ),
                                  child: Text(
                                    req.status.label,
                                    style: EsfTypography.caption.copyWith(
                                      color: _statusColor(context, req.status),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: EsfSpacing.xxs),
                            Text(
                              'قیمت پایه: ${RialFormatter.formatRial(req.basePriceRial)} (${RialFormatter.formatTomanFromRial(req.basePriceRial)})',
                              style: EsfTypography.caption.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
      ),
    );
  }
}