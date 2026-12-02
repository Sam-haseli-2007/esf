import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;

import '../../theme/esf_colors.dart';
import '../../theme/esf_motion.dart';
import '../../theme/esf_radius.dart';
import '../../theme/esf_sizes.dart';
import '../../theme/esf_spacing.dart';
import '../../theme/esf_typography.dart';
import '../../utils/persian_digits.dart';
import '../glass/glass_panel.dart';

class EsfDrawerItem {
  const EsfDrawerItem({
    required this.id,
    required this.icon,
    required this.label,
    this.badgeCount,
    this.showDot = false,
  });

  final String id;
  final IconData icon;
  final String label;
  final int? badgeCount;
  final bool showDot;
}

class EsfDrawerSection {
  const EsfDrawerSection({required this.items, this.title});

  final String? title;
  final List<EsfDrawerItem> items;
}

class EsfDrawerProfile {
  const EsfDrawerProfile({
    required this.name,
    this.subtitle,
    this.avatar,
    this.actionLabel = 'مشاهده پروفایل',
  });

  final String name;
  final String? subtitle;
  final ImageProvider? avatar;
  final String actionLabel;
}

class EsfDrawer extends StatelessWidget {
  const EsfDrawer({
    super.key,
    required this.profile,
    required this.sections,
    required this.onItemPressed,
    this.onProfilePressed,
    this.selectedId,
    this.themeMode,
    this.onThemeModeChanged,
    this.onLogout,
    this.logoutLabel = 'خروج از حساب',
    this.closeOnSelect = true,
  });

  final EsfDrawerProfile profile;
  final List<EsfDrawerSection> sections;
  final ValueChanged<String> onItemPressed;
  final VoidCallback? onProfilePressed;
  final String? selectedId;
  final ThemeMode? themeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final VoidCallback? onLogout;
  final String logoutLabel;
  final bool closeOnSelect;

  static const Key highlightKey = ValueKey('esf-drawer-highlight');

  static Color scrimColorOf(BuildContext context) {
    return Theme.of(context)
        .colorScheme
        .scrim
        .withValues(alpha: EsfColors.scrimOpacity);
  }

  void _close(BuildContext context) {
    if (closeOnSelect) Scaffold.maybeOf(context)?.closeDrawer();
  }

  void _handleItemTap(BuildContext context, String id) {
    _close(context);
    onItemPressed(id);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final safe = MediaQuery.paddingOf(context);
    const margin = EsfSpacing.sm;
    final panelWidth = math.min(EsfSizes.drawerWidth, screenWidth * 0.85);

    final hasAppearance = themeMode != null && onThemeModeChanged != null;

    return Drawer(
      width: panelWidth + margin * 2,
      backgroundColor: scheme.surface.withValues(alpha: 0),
      elevation: 0,
      surfaceTintColor: scheme.surface.withValues(alpha: 0),
      shape: const RoundedRectangleBorder(),
      clipBehavior: Clip.none,
      semanticLabel: 'منو',
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          margin,
          margin + safe.top,
          margin,
          margin + safe.bottom,
        ),
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: GlassPanel(
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProfileHeader(
                    profile: profile,
                    onTap: onProfilePressed == null
                        ? null
                        : () {
                            _close(context);
                            onProfilePressed!();
                          },
                  ),
                  const _SoftDivider(),
                  Expanded(
                    child: _MenuBody(
                      sections: sections,
                      selectedId: selectedId,
                      onItemTap: (id) => _handleItemTap(context, id),
                    ),
                  ),
                  if (hasAppearance) ...[
                    const _SoftDivider(),
                    _ThemeModeSelector(
                      mode: themeMode!,
                      onChanged: onThemeModeChanged!,
                    ),
                  ],
                  if (onLogout != null) ...[
                    const _SoftDivider(),
                    _FooterActionRow(
                      label: logoutLabel,
                      icon: Icons.logout_rounded,
                      color: scheme.error,
                      onTap: () {
                        _close(context);
                        onLogout!();
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SoftDivider extends StatelessWidget {
  const _SoftDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      indent: EsfSpacing.md,
      endIndent: EsfSpacing.md,
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.profile, required this.onTap});

  final EsfDrawerProfile profile;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final initial = profile.name.trim().isEmpty
        ? ''
        : profile.name.trim().characters.first;

    final avatar = Container(
      width: EsfSpacing.huge,
      height: EsfSpacing.huge,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        shape: BoxShape.circle,
        image: profile.avatar == null
            ? null
            : DecorationImage(image: profile.avatar!, fit: BoxFit.cover),
      ),
      alignment: Alignment.center,
      child: profile.avatar == null
          ? Text(
              initial,
              style: EsfTypography.h3
                  .copyWith(color: scheme.onPrimaryContainer),
            )
          : null,
    );

    return Semantics(
      button: onTap != null,
      label: '${profile.name}، ${profile.actionLabel}',
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(EsfSpacing.lg),
          child: Row(
            children: [
              avatar,
              const SizedBox(width: EsfSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          EsfTypography.h3.copyWith(color: scheme.onSurface),
                    ),
                    if (profile.subtitle != null)
                      Text(
                        profile.subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: EsfTypography.bodySmall
                            .copyWith(color: scheme.onSurfaceVariant),
                      ),
                    if (onTap != null)
                      Text(
                        profile.actionLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: EsfTypography.caption
                            .copyWith(color: scheme.primary),
                      ),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(
                  Icons.chevron_right_rounded,
                  size: EsfSizes.iconLg,
                  color: scheme.onSurfaceVariant,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuBody extends StatefulWidget {
  const _MenuBody({
    required this.sections,
    required this.selectedId,
    required this.onItemTap,
  });

  final List<EsfDrawerSection> sections;
  final String? selectedId;
  final ValueChanged<String> onItemTap;

  @override
  State<_MenuBody> createState() => _MenuBodyState();
}

class _MenuBodyState extends State<_MenuBody> {
  String? _hoverId;
  String? _pressedId;
  String? _lastId;

  static const double _gapHeight = EsfSpacing.md;
  static const double _pillInsetY = EsfSpacing.xxs;
  static const double _pillInsetX = EsfSpacing.xs;

  @override
  Widget build(BuildContext context) {
    final active = _pressedId ?? _hoverId ?? widget.selectedId;
    if (active != null) _lastId = active;

    final rows = <Widget>[];
    final tops = <String, double>{};
    var y = 0.0;
    for (var s = 0; s < widget.sections.length; s++) {
      final section = widget.sections[s];
      if (s > 0) {
        rows.add(const _SectionGap(height: _gapHeight));
        y += _gapHeight;
      }
      if (section.title != null) {
        rows.add(_SectionTitle(title: section.title!));
        y += EsfSizes.drawerSectionTitleHeight;
      }
      for (final item in section.items) {
        tops[item.id] = y;
        rows.add(
          _DrawerRow(
            item: item,
            selected: item.id == widget.selectedId,
            onTap: () => widget.onItemTap(item.id),
            onHoverChanged: (hovering) => setState(() {
              if (hovering) {
                _hoverId = item.id;
              } else if (_hoverId == item.id) {
                _hoverId = null;
              }
            }),
            onPressedChanged: (pressed) => setState(() {
              if (pressed) {
                _pressedId = item.id;
              } else if (_pressedId == item.id) {
                _pressedId = null;
              }
            }),
          ),
        );
        y += EsfSizes.drawerItemHeight;
      }
    }

    final duration = EsfMotion.resolve(context, EsfMotion.standard);
    final shownId = tops.containsKey(_lastId) ? _lastId : null;
    final pillTop = (shownId == null ? 0.0 : tops[shownId]!) + _pillInsetY;
    final pillVisible = active != null && tops.containsKey(active);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: EsfSpacing.xs),
      child: Stack(
        children: [
          AnimatedPositionedDirectional(
            key: EsfDrawer.highlightKey,
            duration: duration,
            curve: EsfMotion.enter,
            start: _pillInsetX,
            end: _pillInsetX,
            top: pillTop,
            height: EsfSizes.drawerItemHeight - _pillInsetY * 2,
            child: AnimatedOpacity(
              duration: duration,
              opacity: pillVisible ? 1 : 0,
              child: const _GlassPill(),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rows,
          ),
        ],
      ),
    );
  }
}

class _GlassPill extends StatelessWidget {
  const _GlassPill();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.14),
        borderRadius: EsfRadius.capsuleAll,
        border: Border.all(color: scheme.primary.withValues(alpha: 0.30)),
      ),
    );
  }
}

class _SectionGap extends StatelessWidget {
  const _SectionGap({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: const Align(
        child: Divider(
          height: 1,
          indent: EsfSpacing.md,
          endIndent: EsfSpacing.md,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: EsfSizes.drawerSectionTitleHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: EsfSpacing.md),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: EsfTypography.caption.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerRow extends StatelessWidget {
  const _DrawerRow({
    required this.item,
    required this.selected,
    required this.onTap,
    required this.onHoverChanged,
    required this.onPressedChanged,
  });

  final EsfDrawerItem item;
  final bool selected;
  final VoidCallback onTap;
  final ValueChanged<bool> onHoverChanged;
  final ValueChanged<bool> onPressedChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final labelColor = selected ? scheme.primary : scheme.onSurface;
    final iconColor = selected ? scheme.primary : scheme.onSurfaceVariant;
    final badge = item.badgeCount;

    final semanticLabel = badge != null
        ? '${item.label}، ${toPersianDigits('$badge')} مورد'
        : item.showDot
            ? '${item.label}، نیازمند توجه'
            : item.label;

    return Semantics(
      button: true,
      selected: selected,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => onHoverChanged(true),
        onExit: (_) => onHoverChanged(false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => onPressedChanged(true),
          onTapUp: (_) => onPressedChanged(false),
          onTapCancel: () => onPressedChanged(false),
          onTap: onTap,
          child: SizedBox(
            height: EsfSizes.drawerItemHeight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: EsfSpacing.md),
              child: Row(
                children: [
                  Icon(item.icon, size: EsfSizes.iconLg, color: iconColor),
                  const SizedBox(width: EsfSpacing.md),
                  Expanded(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: EsfTypography.body.copyWith(
                        color: labelColor,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                  if (badge != null)
                    _CountBadge(count: badge)
                  else if (item.showDot)
                    Container(
                      width: EsfSpacing.xs,
                      height: EsfSpacing.xs,
                      decoration: BoxDecoration(
                        color: scheme.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = count > 99 ? '۹۹+' : toPersianDigits('$count');

    return Container(
      constraints: const BoxConstraints(minWidth: EsfSizes.iconLg),
      height: EsfSizes.iconLg,
      padding: const EdgeInsets.symmetric(horizontal: EsfSpacing.xs),
      decoration: BoxDecoration(
        color: scheme.error,
        borderRadius: EsfRadius.capsuleAll,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: EsfTypography.caption.copyWith(
          color: scheme.onError,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ThemeModeSelector extends StatelessWidget {
  const _ThemeModeSelector({required this.mode, required this.onChanged});

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onChanged;

  static const List<ThemeMode> _modes = [
    ThemeMode.light,
    ThemeMode.dark,
    ThemeMode.system,
  ];
  static const List<String> _labels = ['روشن', 'تاریک', 'خودکار'];
  static const List<IconData> _icons = [
    Icons.light_mode_outlined,
    Icons.dark_mode_outlined,
    Icons.brightness_auto_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = EsfMotion.resolve(context, EsfMotion.standard);
    final selectedIndex = _modes.indexOf(mode);

    return Padding(
      padding: const EdgeInsets.all(EsfSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ظاهر برنامه',
            style: EsfTypography.caption.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: EsfSpacing.xs),
          SizedBox(
            height: EsfSizes.buttonMediumHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.onSurface.withValues(alpha: 0.06),
                borderRadius: EsfRadius.capsuleAll,
              ),
              child: Stack(
                children: [
                  AnimatedAlign(
                    duration: duration,
                    curve: EsfMotion.enter,
                    alignment: AlignmentDirectional(selectedIndex - 1.0, 0),
                    child: FractionallySizedBox(
                      widthFactor: 1 / 3,
                      heightFactor: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(EsfSpacing.xxs),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: EsfRadius.capsuleAll,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < _modes.length; i++)
                        Expanded(
                          child: _ThemeSegment(
                            label: _labels[i],
                            icon: _icons[i],
                            selected: i == selectedIndex,
                            onTap: () {
                              if (i == selectedIndex) return;
                              HapticFeedback.selectionClick()
                                  .catchError((Object _) {});
                              onChanged(_modes[i]);
                            },
                          ),
                        ),
                    ],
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

class _ThemeSegment extends StatelessWidget {
  const _ThemeSegment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color =
        selected ? scheme.onPrimaryContainer : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: EsfSizes.iconSm, color: color),
              const SizedBox(width: EsfSpacing.xxs),
              Text(
                label,
                style: EsfTypography.caption.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterActionRow extends StatelessWidget {
  const _FooterActionRow({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: EsfSizes.drawerItemHeight + EsfSpacing.xs,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: EsfSpacing.lg),
            child: Row(
              children: [
                Icon(icon, size: EsfSizes.iconLg, color: color),
                const SizedBox(width: EsfSpacing.md),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: EsfTypography.body.copyWith(color: color),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}