import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/challenges_controller.dart';
import '../widgets/weekly_calendar_strip.dart';

/// Feature 6: Progress Dashboard displaying Completed challenges, Current streak,
/// Weekly activity, Programme completion, and Personal achievements.
class GrowthProgressScreen extends StatelessWidget {
  const GrowthProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final challenges = ChallengesScope.of(context);

    final programmePercent = (challenges.programmeProgress * 100).round();
    final tasksPercent = (challenges.dailyTasksProgress * 100).round();
    final achievements = challenges.achievements;

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const HpBrandHeader(showBackButton: true),
                const SizedBox(height: AppSpacing.xl),

                Text(
                  'PERSONAL INSIGHTS',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Progress Dashboard',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Track steady daily habits, weekly consistency, and personal milestones.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                // Top 3 Summary Stats
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _MetricTile(
                          value: '${challenges.totalCompletedActivities}',
                          label: 'Completed',
                          valueColor: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _MetricTile(
                          value: '${challenges.dailyStreak}d',
                          label: 'Streak',
                          valueColor: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _MetricTile(
                          value: '${challenges.weeklyActiveDaysCount}/7',
                          label: 'This Week',
                          valueColor: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Weekly Activity
                Text(
                  'Weekly Activity',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                WeeklyCalendarStrip(
                  completedDays: challenges.weeklyCompletedDays,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Programme & Daily Task Progress Indicators
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ProgressBarRow(
                        label:
                            '30-Day Programme (${challenges.completedProgramDaysCount}/30)',
                        percentText: '$programmePercent%',
                        progress: challenges.programmeProgress,
                        barColor: colorScheme.primary,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _ProgressBarRow(
                        label:
                            'Daily Confidence Tasks (${challenges.completedTasksCount}/${challenges.dailyTasks.length})',
                        percentText: '$tasksPercent%',
                        progress: challenges.dailyTasksProgress,
                        barColor: AppColors.mutedGold,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const Divider(),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          _SmallBadge(
                            label:
                                'Journal Entries: ${challenges.journalEntries.length}',
                          ),
                          _SmallBadge(
                            label:
                                'Saved Affirmations: ${challenges.savedAffirmations.length}',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Personal Achievements
                Text(
                  'Personal Achievements',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                Column(
                  children: [
                    for (var i = 0; i < achievements.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.sm),
                      HpCard(
                        backgroundColor: achievements[i].isUnlocked
                            ? colorScheme.surfaceContainer
                            : colorScheme.surfaceContainerLow,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: achievements[i].isUnlocked
                                    ? AppColors.champagneTint
                                    : colorScheme.surfaceContainer,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: achievements[i].isUnlocked
                                      ? AppColors.mutedGold
                                      : colorScheme.outlineVariant,
                                  width: 1,
                                ),
                              ),
                              child: Icon(
                                achievements[i].isUnlocked
                                    ? Icons.workspace_premium_outlined
                                    : Icons.lock_outline,
                                size: 20,
                                color: achievements[i].isUnlocked
                                    ? colorScheme.secondary
                                    : colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    achievements[i].title,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    achievements[i].description,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                            if (achievements[i].isUnlocked)
                              const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: AppColors.success,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return HpCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: theme.textTheme.headlineMedium?.copyWith(color: valueColor),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.labelMedium,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ProgressBarRow extends StatelessWidget {
  const _ProgressBarRow({
    required this.label,
    required this.percentText,
    required this.progress,
    required this.barColor,
  });

  final String label;
  final String percentText;
  final double progress;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(label, style: theme.textTheme.labelLarge),
            ),
            Text(
              percentText,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: AppRadii.pill,
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: colorScheme.surfaceContainerHigh,
            color: barColor,
          ),
        ),
      ],
    );
  }
}

class _SmallBadge extends StatelessWidget {
  const _SmallBadge({required this.label});

  final String label;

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
        color: colorScheme.surfaceContainer,
        borderRadius: AppRadii.pill,
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
    );
  }
}
