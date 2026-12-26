import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/presence_entities.dart';
import '../state/presence_controller.dart';

/// Category 6: Daily Confidence Challenges (7-day progressive, guilt-free).
/// Supports revisiting completed exercises, progress bars, streak tracking,
/// and warm encouraging messages without guilt if a day is missed.
class DailyConfidenceScreen extends StatefulWidget {
  const DailyConfidenceScreen({super.key});

  @override
  State<DailyConfidenceScreen> createState() => _DailyConfidenceScreenState();
}

class _DailyConfidenceScreenState extends State<DailyConfidenceScreen> {
  int? _expandedDay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final presence = PresenceScope.of(context);
    final challenges = presence.dailyChallenges;
    final completed = presence.completedChallengesCount;
    final progress = challenges.isEmpty ? 0.0 : completed / challenges.length;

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
                const SizedBox(height: AppSpacing.lg),

                Text(
                  '7-DAY PRESENCE PRACTICE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Daily Confidence Challenges',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Short, calm exercises you can complete at your own pace — missing a day never erases your progress.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Guilt-Free Progress & Streak Card
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '$completed of ${challenges.length} days completed',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.xs,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.champagneTint,
                              borderRadius: AppRadii.pill,
                              border: Border.all(color: AppColors.mutedGold),
                            ),
                            child: Text(
                              '${presence.activeChallengeStreak}-day rhythm',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ClipRRect(
                        borderRadius: AppRadii.pill,
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.mutedGold,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Go gently: revisit any completed day anytime to refresh your poise.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                for (final challenge in challenges) ...[
                  _ChallengeDayCard(
                    challenge: challenge,
                    isCompleted:
                        presence.isChallengeCompleted(challenge.dayNumber),
                    isExpanded: _expandedDay == challenge.dayNumber ||
                        (_expandedDay == null &&
                            challenge.dayNumber ==
                                presence.todaysChallenge.dayNumber),
                    onToggleExpand: () {
                      setState(() {
                        _expandedDay = _expandedDay == challenge.dayNumber
                            ? -1
                            : challenge.dayNumber;
                      });
                    },
                    onToggleComplete: () async {
                      final wasDone =
                          presence.isChallengeCompleted(challenge.dayNumber);
                      await presence
                          .toggleChallengeCompleted(challenge.dayNumber);
                      if (!context.mounted) return;
                      if (!wasDone) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(challenge.encouragingMessage),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChallengeDayCard extends StatelessWidget {
  const _ChallengeDayCard({
    required this.challenge,
    required this.isCompleted,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onToggleComplete,
  });

  final PresenceDailyChallenge challenge;
  final bool isCompleted;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: onToggleExpand,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppColors.success
                      : colorScheme.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color:
                        isCompleted ? AppColors.success : AppColors.mutedGold,
                  ),
                ),
                alignment: Alignment.center,
                child: isCompleted
                    ? const Icon(Icons.check, size: 18, color: Colors.white)
                    : Text(
                        'D${challenge.dayNumber}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Day ${challenge.dayNumber} · ${challenge.focusArea} · ${challenge.durationLabel}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                    ),
                    Text(
                      challenge.title,
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Icon(
                isExpanded ? Icons.expand_less : Icons.expand_more,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          if (isExpanded) ...[
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            for (var i = 0; i < challenge.instructions.length; i++) ...[
              if (i > 0) const SizedBox(height: AppSpacing.xs),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}. ',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      challenge.instructions[i],
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            if (isCompleted)
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.champagneTint,
                  borderRadius: BorderRadius.circular(AppRadii.base),
                ),
                child: Text(
                  challenge.encouragingMessage,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            OutlinedButton.icon(
              onPressed: onToggleComplete,
              icon: Icon(
                isCompleted ? Icons.replay : Icons.check_circle_outline,
                size: 18,
              ),
              label: Text(
                isCompleted
                    ? 'Completed · Tap to Revisit / Reset'
                    : 'Mark Day ${challenge.dayNumber} Complete',
              ),
            ),
          ],
        ],
      ),
    );
  }
}
