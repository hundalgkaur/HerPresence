import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/academy_controller.dart';

/// Feature 6: Progress Tracking card showing completed lessons, practice sessions,
/// daily streak, and overall learning progress bar.
class AcademyProgressCard extends StatelessWidget {
  const AcademyProgressCard({
    super.key,
    required this.academy,
  });

  final AcademyController academy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final percent = (academy.overallProgress * 100).round();

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Learning Progress',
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
              value: academy.overallProgress,
              minHeight: 6,
              backgroundColor: colorScheme.surfaceContainerHigh,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _MiniMetric(
                    value:
                        '${academy.completedLessonsCount}/${academy.totalLessonsCount}',
                    label: 'Lessons',
                    valueColor: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MiniMetric(
                    value: '${academy.practiceSessionsCount}',
                    label: 'Sessions',
                    valueColor: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MiniMetric(
                    value: '${academy.dailyStreak}d',
                    label: 'Daily Streak',
                    valueColor: colorScheme.secondary,
                    highlightGold: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({
    required this.value,
    required this.label,
    required this.valueColor,
    this.highlightGold = false,
  });

  final String value;
  final String label;
  final Color valueColor;
  final bool highlightGold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm + 2,
      ),
      decoration: BoxDecoration(
        color: highlightGold
            ? AppColors.champagneTint
            : colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadii.base),
        border: Border.all(
          color:
              highlightGold ? AppColors.mutedGold : colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(color: valueColor),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(fontSize: 11),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
