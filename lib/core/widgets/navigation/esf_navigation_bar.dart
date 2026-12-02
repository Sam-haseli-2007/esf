import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;

import '../../theme/esf_colors.dart';
import '../../theme/esf_motion.dart';
import '../../theme/esf_radius.dart';
import '../../theme/esf_shadows.dart';
import '../../theme/esf_sizes.dart';
import '../../theme/esf_spacing.dart';
import '../../theme/esf_typography.dart';

class EsfNavigationItem {
  const EsfNavigationItem({
    required this.icon,
    required this.label,
    this.showDot = false,
  });

  final IconData icon;
  final String label;
  final bool showDot;
}

class EsfNavigationBar extends StatelessWidget {
  const EsfNavigationBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.onReselected,
  });

  /// ترتیب استاندارد ۵ آیتم:
  /// [0] پروفایل | [1] باشگاه‌ها | [2] لافت من (وسط) | [3] استعلام | [4] مسابقات
  final List<EsfNavigationItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final ValueChanged<int>? onReselected;

  static const int tabCount = 5;
  static const int centerIndex = 2;
  static const Key bubbleKey = ValueKey('esf-navigation-bubble');

  static List<EsfNavigationItem> defaultItems() {
    return const [
      EsfNavigationItem(icon: Icons.person_rounded, label: 'پروفایل'),
      EsfNavigationItem(icon: Icons.groups_rounded, label: 'باشگاه‌ها'),
      EsfNavigationItem(icon: Icons.home_work_rounded, label: 'لافت من'),
      EsfNavigationItem(icon: Icons.radar_rounded, label: 'استعلام'),
      EsfNavigationItem(icon: Icons.emoji_events_rounded, label: 'مسابقات'),
    ];
  }

  void _handleTab(int index) {
    if (index == selectedIndex) {
      onReselected?.call(index);
      return;
    }
    HapticFeedback.selectionClick().catchError((Object _) {});
    onSelected(index);
  }

  @override
  Widget build(BuildContext context) {
    assert(
      items.length == tabCount,
      'EsfNavigationBar needs exactly $tabCount items.',
    );
    assert(selectedIndex >= 0 && selectedIndex < tabCount);

    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final highContrast = MediaQuery.highContrastOf(context);
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final bottomInset = math.max(
      MediaQuery.paddingOf(context).bottom,
      EsfSpacing.md,
    );
    final duration = EsfMotion.resolve(context, EsfMotion.standard);
    final moveDuration = EsfMotion.resolve(context, EsfMotion.emphasized);

    const bubbleRadius = EsfSizes.navBubbleSize / 2;
    const edge = EsfSpacing.sm;

    final slotsRow = Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < tabCount; i++)
          Expanded(
            child: _NavItem(
              item: items[i],
              index: i,
              isCenter: i == centerIndex,
              selected: i == selectedIndex,
              duration: duration,
              onTap: () => _handleTab(i),
            ),
          ),
      ],
    );

    final base = isDark
        ? scheme.surfaceContainerHigh
        : scheme.surfaceContainerLowest;
    final tint =
        base.withValues(alpha: highContrast ? 1 : EsfColors.glassOpacity);
    final fill = ColoredBox(color: tint);

    final bubble = ExcludeSemantics(
      child: GestureDetector(
        key: bubbleKey,
        behavior: HitTestBehavior.opaque,
        onTap: () => _handleTab(selectedIndex),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            shape: BoxShape.circle,
            border: Border.all(
              color: scheme.primary.withValues(alpha: 0.25),
              width: 1,
            ),
            boxShadow: isDark ? EsfShadows.none : EsfShadows.subtle,
          ),
          child: Center(
            child: AnimatedSwitcher(
              duration: duration,
              switchInCurve: EsfMotion.spring,
              switchOutCurve: EsfMotion.exit,
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(
                items[selectedIndex].icon,
                key: ValueKey<int>(selectedIndex),
                size: selectedIndex == centerIndex
                    ? EsfSizes.iconXl
                    : EsfSizes.iconLg,
                color: scheme.primary,
              ),
            ),
          ),
        ),
      ),
    );

    final bar = Material(
      type: MaterialType.transparency,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          EsfSpacing.pageHorizontal,
          EsfSpacing.xxs,
          EsfSpacing.pageHorizontal,
          bottomInset,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: EsfSizes.navBarMaxWidth),
            child: SizedBox(
              height: bubbleRadius + EsfSizes.navBarHeight,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final slotWidth = (width - edge * 2) / tabCount;
                  final logicalCenter = edge + slotWidth * (selectedIndex + 0.5);
                  final targetCenter =
                      isRtl ? width - logicalCenter : logicalCenter;

                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: targetCenter),
                    duration: moveDuration,
                    curve: EsfMotion.curve,
                    child: slotsRow,
                    builder: (context, cx, row) {
                      final path = _buildBarPath(
                        size: Size(width, EsfSizes.navBarHeight),
                        cx: cx,
                        notchRadius: bubbleRadius + EsfSpacing.xxs,
                        filletRadius: EsfRadius.md,
                      );

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            top: bubbleRadius,
                            height: EsfSizes.navBarHeight,
                            child: Stack(
                              clipBehavior: Clip.none,
                              fit: StackFit.expand,
                              children: [
                                if (!isDark)
                                  CustomPaint(
                                    painter: _BarShadowPainter(
                                      path: path,
                                      shadows: EsfShadows.floating,
                                    ),
                                  ),
                                ClipPath(
                                  clipper: _BarClipper(path),
                                  child: highContrast
                                      ? fill
                                      : BackdropFilter(
                                          filter: ImageFilter.blur(
                                            sigmaX: EsfSizes.glassBlurSigma,
                                            sigmaY: EsfSizes.glassBlurSigma,
                                          ),
                                          child: fill,
                                        ),
                                ),
                                CustomPaint(
                                  painter: _BarBorderPainter(
                                    path: path,
                                    color: scheme.outlineVariant,
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: edge),
                                  child: row,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            left: cx - bubbleRadius,
                            top: 0,
                            width: EsfSizes.navBubbleSize,
                            height: EsfSizes.navBubbleSize,
                            child: bubble,
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(end: keyboardOpen ? 0 : 1),
        duration: duration,
        curve: EsfMotion.curve,
        child: bar,
        builder: (context, t, child) {
          return IgnorePointer(
            ignoring: keyboardOpen,
            child: ClipRect(
              clipBehavior: t == 1 ? Clip.none : Clip.hardEdge,
              child: Align(
                alignment: Alignment.bottomCenter,
                heightFactor: t,
                child: Opacity(opacity: t, child: child),
              ),
            ),
          );
        },
      ),
    );
  }
}

Path _buildBarPath({
  required Size size,
  required double cx,
  required double notchRadius,
  required double filletRadius,
}) {
  final w = size.width;
  final h = size.height;
  final f = filletRadius;

  final bar = Path()
    ..addRRect(RRect.fromLTRBR(0, 0, w, h, Radius.circular(h / 2)));

  final dx = math.sqrt(notchRadius * notchRadius + 2 * notchRadius * f);
  final leftFx = cx - dx;
  final rightFx = cx + dx;

  final towardNotch = math.atan2(-f, dx);
  final notchStart = math.atan2(f, -dx);
  final notchEnd = math.atan2(f, dx);
  final rightFilletStart = math.atan2(-f, -dx);

  final cutter = Path()
    ..moveTo(leftFx, -h)
    ..lineTo(leftFx, 0)
    ..arcTo(
      Rect.fromCircle(center: Offset(leftFx, f), radius: f),
      -math.pi / 2,
      towardNotch + math.pi / 2,
      false,
    )
    ..arcTo(
      Rect.fromCircle(center: Offset(cx, 0), radius: notchRadius),
      notchStart,
      notchEnd - notchStart,
      false,
    )
    ..arcTo(
      Rect.fromCircle(center: Offset(rightFx, f), radius: f),
      rightFilletStart,
      -math.pi / 2 - rightFilletStart,
      false,
    )
    ..lineTo(rightFx, -h)
    ..close();

  return Path.combine(PathOperation.difference, bar, cutter);
}

class _BarClipper extends CustomClipper<Path> {
  _BarClipper(this.path);

  final Path path;

  @override
  Path getClip(Size size) => path;

  @override
  bool shouldReclip(covariant _BarClipper oldClipper) => true;
}

class _BarBorderPainter extends CustomPainter {
  _BarBorderPainter({required this.path, required this.color});

  final Path path;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _BarBorderPainter oldDelegate) => true;
}

class _BarShadowPainter extends CustomPainter {
  _BarShadowPainter({required this.path, required this.shadows});

  final Path path;
  final List<BoxShadow> shadows;

  @override
  void paint(Canvas canvas, Size size) {
    final outside = Path();
    outside.fillType = PathFillType.evenOdd;
    outside.addRect(Rect.fromLTWH(-100, -100, size.width + 200, size.height + 200));
    outside.addPath(path, Offset.zero);

    canvas.save();
    canvas.clipPath(outside);
    for (final shadow in shadows) {
      canvas.drawPath(path.shift(shadow.offset), shadow.toPaint());
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BarShadowPainter oldDelegate) => true;
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.index,
    required this.isCenter,
    required this.selected,
    required this.duration,
    required this.onTap,
  });

  final EsfNavigationItem item;
  final int index;
  final bool isCenter;
  final bool selected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final labelColor = selected ? scheme.primary : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: item.showDot ? '${item.label}، نیازمند توجه' : item.label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedOpacity(
                opacity: selected ? 0 : 1,
                duration: duration,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      item.icon,
                      size: isCenter ? EsfSizes.iconXl : EsfSizes.iconLg,
                      color: isCenter && !selected
                          ? scheme.onSurface
                          : scheme.onSurfaceVariant,
                    ),
                    if (item.showDot && !selected)
                      PositionedDirectional(
                        top: 0,
                        end: 0,
                        child: Container(
                          key: ValueKey('esf-navigation-dot-$index'),
                          width: EsfSpacing.xs,
                          height: EsfSpacing.xs,
                          decoration: BoxDecoration(
                            color: scheme.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: EsfSpacing.xxs),
              AnimatedDefaultTextStyle(
                duration: duration,
                style: EsfTypography.caption.copyWith(
                  color: labelColor,
                  fontWeight: selected
                      ? FontWeight.w700
                      : (isCenter ? FontWeight.w600 : FontWeight.w500),
                ),
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}