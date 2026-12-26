import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../../profile/presentation/state/profile_controller.dart';
import '../../domain/entities/presence_entities.dart';
import '../state/presence_controller.dart';
import '../widgets/presence_lesson_card.dart';

/// Dedicated Presence Academy Home Screen.
/// Features Context-Aware Coaching, Your Progress, Continue Learning,
/// Today's Challenge, all 6 coaching categories, and Recommended For You.
class PresenceAcademyHomeScreen extends StatelessWidget {
  const PresenceAcademyHomeScreen({super.key});

  void _openLesson(
    BuildContext context,
    PresenceController presence,
    PresenceLesson lesson,
  ) {
    presence.markLessonViewed(lesson.id);
    Navigator.of(context).pushNamed(
      AppRoutes.presenceLessonDetail,
      arguments: lesson,
    );
  }

  void _openCategory(BuildContext context, PresenceCategory category) {
    if (category == PresenceCategory.dailyConfidence) {
      Navigator.of(context).pushNamed(AppRoutes.presenceDailyConfidence);
      return;
    }
    Navigator.of(context).pushNamed(
      AppRoutes.presenceCategory,
      arguments: category,
    );
  }

  void _showSavedLessonsSheet(
    BuildContext context,
    PresenceController presence,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl)),
      ),
      builder: (sheetContext) {
        return AnimatedBuilder(
          animation: presence,
          builder: (context, _) {
            final saved = presence.savedLessons;
            final theme = Theme.of(context);
            return SafeArea(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.72,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Saved Lessons',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Quickly revisit coaching lessons you bookmarked for upcoming occasions.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (saved.isEmpty)
                        HpCard(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Text(
                            'No saved lessons yet — tap the bookmark icon on any lesson card.',
                            style: theme.textTheme.bodyMedium,
                          ),
                        )
                      else
                        for (final lesson in saved) ...[
                          PresenceLessonCard(
                            lesson: lesson,
                            isCompleted: presence.isLessonCompleted(lesson.id),
                            isSaved: true,
                            onToggleSave: () =>
                                presence.toggleLessonSaved(lesson.id),
                            onTap: () {
                              Navigator.of(sheetContext).pop();
                              _openLesson(context, presence, lesson);
                            },
                          ),
                          const SizedBox(height: AppSpacing.sm),
                        ],
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final presence = PresenceScope.of(context);
    final profile = ProfileScope.maybeOf(context)?.profile;

    final continueLesson = presence.continueLearningLesson;
    final todaysChallenge = presence.todaysChallenge;
    final isTodayDone =
        presence.isChallengeCompleted(todaysChallenge.dayNumber);
    final recommended = presence.recommendedFor(profile);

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

                // Editorial Header
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PERSONAL PRESENCE COACHING',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.secondary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Presence Academy',
                            style: theme.textTheme.displayLarge,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Build confidence in every situation.',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Saved lessons',
                      onPressed: () =>
                          _showSavedLessonsSheet(context, presence),
                      icon: Badge(
                        isLabelVisible: presence.savedLessonsCount > 0,
                        label: Text('${presence.savedLessonsCount}'),
                        child: Icon(
                          Icons.bookmarks_outlined,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.lg),

                // Context-Aware Coaching Differentiator Hero Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.champagneTint,
                    borderRadius: AppRadii.cardLarge,
                    border: Border.all(color: AppColors.mutedGold, width: 1.2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.auto_awesome_outlined,
                            size: 18,
                            color: colorScheme.secondary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'CONTEXT-AWARE COACH',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.secondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Prepare for your exact occasion & outfit',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Select where you are going and what you are wearing for a focused step-by-step coaching plan.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      HpPrimaryButton(
                        label: 'Choose Occasion & Outfit',
                        leadingIcon: Icons.tune_outlined,
                        onPressed: () => Navigator.of(context)
                            .pushNamed(AppRoutes.presenceContextCoach),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Your Progress
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Your Progress',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            '${(presence.overallProgress * 100).round()}%',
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
                          value: presence.overallProgress,
                          minHeight: 7,
                          backgroundColor: colorScheme.surfaceContainer,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.mutedGold,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: _MiniMetric(
                              label: 'Lessons',
                              value:
                                  '${presence.completedLessonsCount}/${presence.totalLessonsCount}',
                            ),
                          ),
                          Expanded(
                            child: _MiniMetric(
                              label: 'Challenges',
                              value:
                                  '${presence.completedChallengesCount}/${presence.dailyChallenges.length}',
                            ),
                          ),
                          Expanded(
                            child: _MiniMetric(
                              label: 'Saved',
                              value: '${presence.savedLessonsCount}',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Main 6 Categories Grid
                Text(
                  'Coaching Categories',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                for (var row = 0; row < 3; row++) ...[
                  if (row > 0) const SizedBox(height: AppSpacing.md),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var col = 0; col < 2; col++) ...[
                          if (col > 0) const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _CategoryGridCard(
                              category: PresenceCategory.values[row * 2 + col],
                              completedCount:
                                  presence.completedCountForCategory(
                                PresenceCategory.values[row * 2 + col],
                              ),
                              totalCount: presence.totalCountForCategory(
                                PresenceCategory.values[row * 2 + col],
                              ),
                              onTap: () => _openCategory(
                                context,
                                PresenceCategory.values[row * 2 + col],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: AppSpacing.xl),

                // Continue Learning
                Text(
                  'Continue Learning',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                PresenceLessonCard(
                  lesson: continueLesson,
                  isCompleted: presence.isLessonCompleted(continueLesson.id),
                  isSaved: presence.isLessonSaved(continueLesson.id),
                  onToggleSave: () =>
                      presence.toggleLessonSaved(continueLesson.id),
                  onTap: () => _openLesson(context, presence, continueLesson),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Today's Challenge
                Text(
                  "Today's Challenge",
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.presenceDailyConfidence),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerLowest,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.mutedGold),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'D${todaysChallenge.dayNumber}',
                          style: theme.textTheme.labelLarge?.copyWith(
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
                              'Day ${todaysChallenge.dayNumber} · ${todaysChallenge.durationLabel}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colorScheme.secondary,
                              ),
                            ),
                            Text(
                              todaysChallenge.title,
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              isTodayDone
                                  ? 'Completed — tap to revisit anytime'
                                  : todaysChallenge.focusArea,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Recommended For You
                Text(
                  'Recommended For You',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                for (final lesson in recommended) ...[
                  PresenceLessonCard(
                    lesson: lesson,
                    isCompleted: presence.isLessonCompleted(lesson.id),
                    isSaved: presence.isLessonSaved(lesson.id),
                    onToggleSave: () => presence.toggleLessonSaved(lesson.id),
                    onTap: () => _openLesson(context, presence, lesson),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryGridCard extends StatelessWidget {
  const _CategoryGridCard({
    required this.category,
    required this.completedCount,
    required this.totalCount,
    required this.onTap,
  });

  final PresenceCategory category;
  final int completedCount;
  final int totalCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.mutedGold, width: 1),
            ),
            child: Icon(category.icon, size: 19, color: colorScheme.primary),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            category.shortTitle,
            style: theme.textTheme.titleMedium?.copyWith(fontSize: 15),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            category.subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '$completedCount/$totalCount done',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: theme.textTheme.titleMedium),
        Text(label, style: theme.textTheme.labelSmall),
      ],
    );
  }
}
