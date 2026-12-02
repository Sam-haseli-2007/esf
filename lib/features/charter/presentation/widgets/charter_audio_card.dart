import 'dart:async';

import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/charter/domain/models/charter_models.dart';

class CharterAudioCard extends StatefulWidget {
  const CharterAudioCard({
    super.key,
    required this.track,
  });

  final CharterAudioTrack track;

  @override
  State<CharterAudioCard> createState() => _CharterAudioCardState();
}

class _CharterAudioCardState extends State<CharterAudioCard> {
  Timer? _ticker;
  bool _isPlaying = false;
  int _elapsedSeconds = 0;

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _ticker?.cancel();
      setState(() => _isPlaying = false);
      return;
    }

    setState(() => _isPlaying = true);
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_elapsedSeconds >= widget.track.durationSeconds) {
          _elapsedSeconds = 0;
          _isPlaying = false;
          timer.cancel();
        } else {
          _elapsedSeconds++;
        }
      });
    });
  }

  String _formatClock(int totalSec) {
    final minutes = (totalSec ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSec % 60).toString().padLeft(2, '0');
    return toPersianDigits('$minutes:$seconds');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final totalSec = widget.track.durationSeconds.clamp(1, 36000);
    final progress = (_elapsedSeconds / totalSec).clamp(0.0, 1.0);
    final animDuration = EsfMotion.resolve(context, EsfMotion.fast);

    return Container(
      padding: const EdgeInsets.all(EsfSpacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            scheme.primaryContainer.withValues(alpha: 0.72),
            scheme.surfaceContainerLowest,
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: EsfRadius.xlAll,
        border: Border.all(color: scheme.primary.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              // ── دکمه پخش / توقف ویس ──
              Material(
                color: scheme.primary,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: _togglePlayPause,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 52,
                    height: 52,
                    child: AnimatedSwitcher(
                      duration: animDuration,
                      child: Icon(
                        _isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        key: ValueKey<bool>(_isPlaying),
                        size: EsfSizes.iconXl,
                        color: scheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: EsfSpacing.sm),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.track.title,
                      style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.track.speakerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EsfTypography.caption.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: EsfSpacing.xs,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLowest,
                  borderRadius: EsfRadius.capsuleAll,
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Text(
                  toPersianDigits(widget.track.durationLabel),
                  style: EsfTypography.caption.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          if (widget.track.summary != null) ...[
            const SizedBox(height: EsfSpacing.xs),
            Text(
              widget.track.summary!,
              style: EsfTypography.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],

          const SizedBox(height: EsfSpacing.sm),

          // ── نوار پیشرفت ویس ──
          Directionality(
            textDirection: TextDirection.ltr,
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                activeTrackColor: scheme.primary,
                inactiveTrackColor: scheme.primary.withValues(alpha: 0.2),
                thumbColor: scheme.primary,
              ),
              child: Slider(
                value: progress,
                onChanged: (val) {
                  setState(() {
                    _elapsedSeconds = (val * totalSec).round();
                  });
                },
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatClock(_elapsedSeconds),
                style: EsfTypography.caption.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                _formatClock(widget.track.durationSeconds),
                style: EsfTypography.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}