import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_sizes.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/features/disciplinary/domain/models/disciplinary_models.dart';

class DisciplinaryMembersTab extends StatelessWidget {
  const DisciplinaryMembersTab({
    super.key,
    required this.members,
  });

  final List<DisciplinaryMember> members;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        EsfSpacing.xxl,
      ),
      itemCount: members.length,
      itemBuilder: (context, index) {
        final member = members[index];
        final initial = member.fullName.trim().isEmpty
            ? 'ع'
            : member.fullName.trim().characters.first;
        final duration = EsfMotion.resolve(
          context,
          Duration(milliseconds: 220 + (index.clamp(0, 6) * 55)),
        );

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: 1),
          duration: duration,
          curve: EsfMotion.enter,
          builder: (context, t, child) {
            return Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, (1 - t) * 14),
                child: child,
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: EsfSpacing.listItemGap),
            padding: const EdgeInsets.all(EsfSpacing.md),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLowest,
              borderRadius: EsfRadius.lgAll,
              border: Border.all(
                color: member.isChair
                    ? scheme.primary.withValues(alpha: 0.5)
                    : scheme.outlineVariant,
                width: member.isChair ? 1.4 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: member.isChair
                            ? scheme.primary
                            : scheme.primaryContainer,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        initial,
                        style: EsfTypography.h2.copyWith(
                          color: member.isChair
                              ? scheme.onPrimary
                              : scheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: EsfSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.fullName,
                            style: EsfTypography.h3.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            member.roleTitle,
                            style: EsfTypography.caption.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (member.isChair)
                      Icon(
                        Icons.verified_rounded,
                        size: EsfSizes.iconLg,
                        color: scheme.primary,
                      ),
                  ],
                ),
                const SizedBox(height: EsfSpacing.sm),
                Text(
                  member.bio,
                  style: EsfTypography.bodySmall.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}