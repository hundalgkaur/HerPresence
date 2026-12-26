import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/grooming_controller.dart';

/// Feature 8: Progress Tracking card showing completed beauty lessons,
/// completed routines, daily streak, and saved beauty tips.
class GroomingProgressCard extends StatelessWidget {
  const GroomingProgressCard({
    super.key,
    required this.grooming,
    required this.onSavedTipsTap,
  });

  final GroomingController grooming;
  final VoidCallback onSavedTipsTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final percent = (grooming.overallProgress * 100).round();

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Beauty & Grooming Progress',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Text(
                '$percent%',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: AppRadii.pill,
            child: LinearProgressIndicator(
              value: grooming.overallProgress,
              minHeight: 6,
              backgroundColor: colorScheme.surfaceContainerHigh,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              _StatPill(
                label:
                    'Lessons ${grooming.completedLessonsCount}/${grooming.totalLessonsCount}',
              ),
              _StatPill(
                label:
                    'Routines ${grooming.completedRoutinesCount}/${grooming.checklists.length}',
              ),
              _StatPill(
                label: '${grooming.dailyStreak}d streak',
                highlightGold: true,
              ),
              InkWell(
                onTap: onSavedTipsTap,
                borderRadius: AppRadii.pill,
                child: _StatPill(
                  label: 'Saved Tips (${grooming.savedTipsCount})',
                  isPrimary: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    this.highlightGold = false,
    this.isPrimary = false,
  });

  final String label;
  final bool highlightGold;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: highlightGold
            ? AppColors.champagneTint
            : isPrimary
                ? colorScheme.primary.withValues(alpha: 0.08)
                : colorScheme.surfaceContainer,
        borderRadius: AppRadii.pill,
        border: Border.all(
          color: highlightGold
              ? AppColors.mutedGold
              : isPrimary
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: highlightGold
              ? colorScheme.onSecondaryContainer
              : isPrimary
                  ? colorScheme.primary
                  : colorScheme.onSurface,
        ),
      ),
    );
  }
}
