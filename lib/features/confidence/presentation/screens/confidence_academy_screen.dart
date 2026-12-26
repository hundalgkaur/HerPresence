import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_bottom_nav_bar.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/academy_entities.dart';
import '../state/academy_controller.dart';
import '../widgets/academy_lesson_card.dart';
import '../widgets/academy_progress_card.dart';
import '../widgets/academy_state_view.dart';

/// 11 · Confidence Academy — Hub faithfully implementing Stitch `ConfidenceAcademy.html`
/// with Walking, Sitting, and Body Language Academies, Real-Life Practice,
/// Daily Practice, and Progress Tracking.
class ConfidenceAcademyScreen extends StatelessWidget {
  const ConfidenceAcademyScreen({
    super.key,
    this.initialTrack,
  });

  final AcademyTrack? initialTrack;

  void _openLesson(BuildContext context, AcademyLesson lesson) {
    Navigator.of(context).pushNamed(
      AppRoutes.lessonDetail,
      arguments: lesson,
    );
  }

  void _handleBottomNavTap(BuildContext context, int index) {
    if (index == 2) return;
    if (index == 0) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
      return;
    }
    if (index == 1) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.fashionStylist);
      return;
    }
    if (index == 3) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.dailyChallenges);
      return;
    }
    if (index == 4) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.profile);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final academy = AcademyScope.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Responsive.constrainBody(
          child: switch (academy.status) {
            AcademyLoadStatus.loading => const AcademyLoadingView(),
            AcademyLoadStatus.error => Padding(
                padding: AppSpacing.pageHorizontal,
                child: Center(
                  child: AcademyErrorStateCard(
                    message:
                        academy.errorMessage ?? 'Please try again shortly.',
                    onRetry: academy.loadAcademy,
                  ),
                ),
              ),
            AcademyLoadStatus.ready => _buildBody(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                academy: academy,
              ),
          },
        ),
      ),
      bottomNavigationBar: HpBottomNavBar(
        currentIndex: 2,
        onTap: (index) => _handleBottomNavTap(context, index),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required AcademyController academy,
  }) {
    final lessons = academy.filteredLessons;
    final recommended = academy.nextRecommendedLesson;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.xl,
        AppSpacing.pageMargin,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Text(
            'CURRICULUM',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.secondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Confidence Academy',
            style: theme.textTheme.headlineLarge,
          ),

          const SizedBox(height: AppSpacing.lg),

          // Featured Series Card (Stitch ConfidenceAcademy.html)
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: AppRadii.card,
              border: Border.all(color: AppColors.mutedGold, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Featured Series',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'The Art of Quiet Authority',
                            style: theme.textTheme.headlineMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.mutedGold, width: 1),
                      ),
                      child: Icon(
                        Icons.auto_awesome_outlined,
                        size: 20,
                        color: colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Guided walking, comfortable sitting, and composed body language lessons built around natural ease.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                const Divider(),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      '${academy.completedLessonsCount} of ${academy.totalLessonsCount} complete',
                      style: theme.textTheme.labelMedium,
                    ),
                    if (recommended != null)
                      InkWell(
                        onTap: () => _openLesson(context, recommended),
                        borderRadius: AppRadii.pill,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: AppSpacing.xs,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Resume',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              Icon(
                                Icons.arrow_forward,
                                size: 16,
                                color: colorScheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Progress Tracking Summary Card
          AcademyProgressCard(academy: academy),

          const SizedBox(height: AppSpacing.lg),

          // Highlighted Practice Entry Cards (Walking & Sitting, Real-Life Practice, Daily Practice)
          InkWell(
            onTap: () {
              academy.selectTrack(AcademyTrack.walking);
              if (recommended != null) {
                _openLesson(context, recommended);
              }
            },
            borderRadius: AppRadii.card,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: AppRadii.card,
                border: Border.all(color: AppColors.mutedGold, width: 1),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.champagneTint,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.mutedGold, width: 1),
                    ),
                    child: Icon(
                      Icons.directions_walk_outlined,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Walking & Sitting Lessons',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Guided movement & alignment',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colorScheme.primary,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _PracticeActionCard(
                    icon: Icons.forum_outlined,
                    iconColor: colorScheme.primary,
                    title: 'Real-Life Practice',
                    subtitle: '${academy.practicedScenariosCount}/6 scenarios',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.realLifePractice),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _PracticeActionCard(
                    icon: Icons.wb_twilight_outlined,
                    iconColor: colorScheme.secondary,
                    title: 'Daily Practice',
                    subtitle:
                        '${academy.completedDailyPracticesTodayCount}/4 today',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.dailyPractice),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Track Filter Chips (All, Walking, Sitting, Body Language)
          Text(
            'Academy Curriculum',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _TrackFilterChip(
                  label: 'All (${academy.totalLessonsCount})',
                  isSelected: academy.selectedTrack == null,
                  onTap: () => academy.selectTrack(null),
                ),
                for (final track in AcademyTrack.values) ...[
                  const SizedBox(width: AppSpacing.sm),
                  _TrackFilterChip(
                    label: track.shortLabel,
                    isSelected: academy.selectedTrack == track,
                    onTap: () => academy.selectTrack(track),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Lessons List
          if (lessons.isEmpty)
            AcademyEmptyStateCard(
              icon: Icons.school_outlined,
              title: 'No lessons in this track yet',
              message: 'Switch to another academy track to continue learning.',
              actionLabel: 'View All Lessons',
              onAction: () => academy.selectTrack(null),
            )
          else
            Column(
              children: [
                for (var i = 0; i < lessons.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  AcademyLessonCard(
                    lesson: lessons[i],
                    progress: academy.lessonProgress(lessons[i]),
                    isCompleted: academy.isLessonCompleted(lessons[i].id),
                    onTap: () => _openLesson(context, lessons[i]),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _PracticeActionCard extends StatelessWidget {
  const _PracticeActionCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrackFilterChip extends StatelessWidget {
  const _TrackFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadii.pill,
      child: AnimatedContainer(
        duration: AppConstants.stateChangeDuration,
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md + 2,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary
              : colorScheme.surfaceContainerLow,
          borderRadius: AppRadii.pill,
          border: Border.all(
            color:
                isSelected ? colorScheme.primary : colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? colorScheme.onPrimary
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
