import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';

class QrPlateScannerPage extends StatefulWidget {
  const QrPlateScannerPage({super.key});

  @override
  State<QrPlateScannerPage> createState() => _QrPlateScannerPageState();
}

class _QrPlateScannerPageState extends State<QrPlateScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  bool _isHandled = false;
  bool _torchOn = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_isHandled) return;

    for (final barcode in capture.barcodes) {
      final rawValue = barcode.rawValue?.trim();
      if (rawValue != null && rawValue.isNotEmpty) {
        _isHandled = true;
        Navigator.of(context).pop<String>(rawValue);
        return;
      }
    }
  }

  Future<void> _toggleTorch() async {
    await _controller.toggleTorch();
    if (!mounted) return;
    setState(() => _torchOn = !_torchOn);
  }

  Future<void> _switchCamera() async {
    await _controller.switchCamera();
  }

  Widget _buildScannerError(
    BuildContext context,
    MobileScannerException error,
    Widget? child,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final detail = error.errorDetails?.message;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EsfSpacing.lg),
        child: Container(
          padding: const EdgeInsets.all(EsfSpacing.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLowest,
            borderRadius: EsfRadius.lgAll,
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.videocam_off_rounded,
                size: EsfSizes.iconHuge,
                color: scheme.error,
              ),
              const SizedBox(height: EsfSpacing.xs),
              Text(
                'دسترسی به دوربین ممکن نشد یا خطایی رخ داد.',
                textAlign: TextAlign.center,
                style: EsfTypography.bodySmall.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              if (detail != null && detail.trim().isNotEmpty) ...[
                const SizedBox(height: EsfSpacing.xxs),
                Text(
                  detail,
                  textAlign: TextAlign.center,
                  style: EsfTypography.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (child != null) ...[
                const SizedBox(height: EsfSpacing.xs),
                child,
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final viewSize = MediaQuery.sizeOf(context);
    final scanBoxSize = (viewSize.width * 0.68).clamp(210.0, 290.0);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: EsfColors.neutral900,
        appBar: AppBar(
          backgroundColor: EsfColors.neutral900,
          foregroundColor: EsfColors.neutral0,
          title: const Text('اسکن QR پلاک پیگو'),
          actions: [
            IconButton(
              tooltip: _torchOn ? 'خاموش کردن فلاش' : 'روشن کردن فلاش',
              onPressed: _toggleTorch,
              icon: Icon(
                _torchOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
                size: EsfSizes.iconLg,
              ),
            ),
            IconButton(
              tooltip: 'تغییر دوربین',
              onPressed: _switchCamera,
              icon: const Icon(
                Icons.cameraswitch_rounded,
                size: EsfSizes.iconLg,
              ),
            ),
            const SizedBox(width: EsfSpacing.xs),
          ],
        ),
        body: Stack(
          fit: StackFit.expand,
          children: [
            MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
              errorBuilder: _buildScannerError,
            ),

            // ── لایه تیره اطراف کادر اسکن ──
            ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.52),
                BlendMode.srcOut,
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      backgroundBlendMode: BlendMode.dstOut,
                    ),
                  ),
                  Center(
                    child: Container(
                      width: scanBoxSize,
                      height: scanBoxSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: EsfRadius.lgAll,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── حاشیه رنگی قاب اسکن ──
            Center(
              child: Container(
                width: scanBoxSize,
                height: scanBoxSize,
                decoration: BoxDecoration(
                  borderRadius: EsfRadius.lgAll,
                  border: Border.all(
                    color: scheme.primary,
                    width: 2.5,
                  ),
                ),
              ),
            ),

            // ── راهنمای پایین صفحه ──
            Positioned(
              left: EsfSpacing.pageHorizontal,
              right: EsfSpacing.pageHorizontal,
              bottom: EsfSpacing.xxl,
              child: Container(
                padding: const EdgeInsets.all(EsfSpacing.md),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLowest.withValues(alpha: 0.92),
                  borderRadius: EsfRadius.lgAll,
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Text(
                  'کد QR پلاک پیگو را داخل کادر قرار دهید تا به‌صورت خودکار خوانده و ثبت شود.',
                  textAlign: TextAlign.center,
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}