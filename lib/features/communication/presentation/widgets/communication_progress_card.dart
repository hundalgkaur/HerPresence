import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/communication_controller.dart';

/// Feature 8: Progress Tracking card showing Speaking Confidence,
/// Stitch delivery metrics (Warmth, Pacing, Clarity), completed lessons,
/// scenarios, daily challenges, streak, and overall progress.
class CommunicationProgressCard extends StatelessWidget {
  const CommunicationProgressCard({
    super.key,
    required this.coach,
  });

  final CommunicationController coach;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final overallPercent = (coach.overallProgress * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Stitch 3-Column Delivery Metrics (Warmth · WPM Pacing · Clarity)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _DeliveryMetricCard(
                  value: '${coach.speakingConfidencePercent}%',
                  label: 'Confidence',
                  valueColor: colorScheme.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _DeliveryMetricCard(
                  value: '132',
                  label: 'WPM Target',
                  valueColor: colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _DeliveryMetricCard(
                  value: '${coach.practiceStreak}d',
                  label: 'Streak',
                  valueColor: colorScheme.secondary,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Detailed Learning Progress Card
        HpCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Speaking Confidence Progress',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Text(
                    '$overallPercent%',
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
                  value: coach.overallProgress,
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
                  _ProgressChip(
                    label:
                        'Lessons ${coach.completedLessonsCount}/${coach.totalLessonsCount}',
                  ),
                  _ProgressChip(
                    label:
                        'Scenarios ${coach.completedScenariosCount}/${coach.totalScenariosCount}',
                  ),
                  _ProgressChip(
                    label:
                        'Challenges ${coach.completedChallengesCount}/${coach.totalChallengesCount}',
                    highlightGold: coach.completedChallengesCount > 0,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DeliveryMetricCard extends StatelessWidget {
  const _DeliveryMetricCard({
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
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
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

class _ProgressChip extends StatelessWidget {
  const _ProgressChip({
    required this.label,
    this.highlightGold = false,
  });

  final String label;
  final bool highlightGold;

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
            : colorScheme.surfaceContainer,
        borderRadius: AppRadii.pill,
        border: Border.all(
          color:
              highlightGold ? AppColors.mutedGold : colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: highlightGold
              ? colorScheme.onSecondaryContainer
              : colorScheme.onSurface,
        ),
      ),
    );
  }
}
