import 'package:flutter/material.dart';

import 'package:esf/core/theme/esf_colors.dart';
import 'package:esf/core/theme/esf_motion.dart';
import 'package:esf/core/theme/esf_radius.dart';
import 'package:esf/core/theme/esf_spacing.dart';
import 'package:esf/core/theme/esf_typography.dart';
import 'package:esf/core/utils/persian_digits.dart';
import 'package:esf/features/disciplinary/domain/models/disciplinary_models.dart';

class DisciplinaryDecisionsTab extends StatelessWidget {
  const DisciplinaryDecisionsTab({
    super.key,
    required this.decisions,
    required this.myReports,
  });

  final List<DisciplinaryDecision> decisions;
  final List<DisciplinaryCaseReport> myReports;

  Color _typeColor(BuildContext context, DisciplinaryDecisionType type) {
    final scheme = Theme.of(context).colorScheme;
    switch (type) {
      case DisciplinaryDecisionType.statement:
        return scheme.primary;
      case DisciplinaryDecisionType.warning:
        return EsfColors.warning;
      case DisciplinaryDecisionType.suspension:
        return scheme.error;
      case DisciplinaryDecisionType.ruling:
        return EsfColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        EsfSpacing.pageHorizontal,
        EsfSpacing.md,
        EsfSpacing.pageHorizontal,
        96,
      ),
      children: [
        Text(
          'تصمیمات و بیانیه‌های رسمی کمیته انضباطی',
          style: EsfTypography.h3.copyWith(color: scheme.onSurface),
        ),
        const SizedBox(height: EsfSpacing.sm),

        for (var i = 0; i < decisions.length; i++) ...[
          _DecisionCard(
            decision: decisions[i],
            index: i,
            tint: _typeColor(context, decisions[i].type),
          ),
        ],

        if (myReports.isNotEmpty) ...[
          const SizedBox(height: EsfSpacing.lg),
          Text(
            'موارد ثبت‌شده توسط شما (در حال پیگیری سودو)',
            style: EsfTypography.h3.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: EsfSpacing.sm),
          for (final rep in myReports)
            Container(
              margin: const EdgeInsets.only(bottom: EsfSpacing.xs),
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
                    rep.subjectTitle,
                    style: EsfTypography.h3.copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'مورد / فرد مرتبط: ${rep.involvedParty}${rep.plateCode != null ? ' • پلاک ${rep.plateCode!}' : ''}',
                    style: EsfTypography.caption.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: EsfSpacing.xxs),
                  Text(
                    rep.description,
                    style: EsfTypography.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _DecisionCard extends StatelessWidget {
  const _DecisionCard({
    required this.decision,
    required this.index,
    required this.tint,
  });

  final DisciplinaryDecision decision;
  final int index;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final duration = EsfMotion.resolve(
      context,
      Duration(milliseconds: 220 + (index.clamp(0, 6) * 50)),
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: EsfMotion.enter,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 12),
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
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: EsfSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: tint.withValues(alpha: 0.14),
                    borderRadius: EsfRadius.capsuleAll,
                  ),
                  child: Text(
                    decision.type.label,
                    style: EsfTypography.caption.copyWith(
                      color: tint,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  toPersianDigits(decision.dateLabel),
                  style: EsfTypography.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: EsfSpacing.xs),
            Text(
              decision.title,
              style: EsfTypography.h3.copyWith(color: scheme.onSurface),
            ),
            if (decision.targetReference != null) ...[
              const SizedBox(height: 2),
              Text(
                'موضوع / مرجع: ${decision.targetReference!}',
                style: EsfTypography.caption.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: EsfSpacing.xs),
            Text(
              decision.fullText,
              style: EsfTypography.bodySmall.copyWith(
                color: scheme.onSurface,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}