import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';

class SwipeGoButton extends StatefulWidget {
  const SwipeGoButton({
    super.key,
    required this.onCompleted,
  });

  final VoidCallback onCompleted;

  @override
  State<SwipeGoButton> createState() => _SwipeGoButtonState();
}

class _SwipeGoButtonState extends State<SwipeGoButton> {
  static const double _maxDragUp = 72;
  double _dragOffset = 0;
  bool _triggered = false;

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    if (_triggered) return;
    setState(() {
      _dragOffset = (_dragOffset - details.delta.dy).clamp(0.0, _maxDragUp);
    });
    if (_dragOffset >= _maxDragUp * 0.72) {
      _triggered = true;
      widget.onCompleted();
    }
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_triggered) return;
    setState(() => _dragOffset = 0);
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_dragOffset / _maxDragUp).clamp(0.0, 1.0);

    return GestureDetector(
      onVerticalDragUpdate: _onVerticalDragUpdate,
      onVerticalDragEnd: _onVerticalDragEnd,
      onTap: widget.onCompleted,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.translate(
            offset: Offset(0, -_dragOffset),
            child: Container(
              height: EsfSizes.buttonLargeHeight,
              padding: const EdgeInsets.symmetric(horizontal: EsfSpacing.lg),
              decoration: BoxDecoration(
                color: EsfColors.primary500,
                borderRadius: EsfRadius.capsuleAll,
                border: Border.all(
                  color: EsfColors.neutral0.withValues(alpha: 0.28),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color: EsfColors.neutral0,
                    size: EsfSizes.iconLg,
                  ),
                  const SizedBox(width: EsfSpacing.xs),
                  Text(
                    progress > 0.25 ? 'رها کنید برای شروع' : 'بکشید بالا یا بزنید',
                    style: EsfTypography.button.copyWith(
                      color: EsfColors.neutral0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}