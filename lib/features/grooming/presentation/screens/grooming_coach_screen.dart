import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../data/datasources/local_grooming_mock_data.dart';
import '../../domain/entities/grooming_entities.dart';
import '../state/grooming_controller.dart';
import '../widgets/grooming_lesson_card.dart';
import '../widgets/grooming_progress_card.dart';
import '../widgets/grooming_state_view.dart';

/// Feature 1: Grooming & Beauty Coach Dashboard featuring Daily Grooming Tip,
/// Morning & Evening Routine shortcuts, Studio tracks (Makeup, Hairstyles,
/// Skincare, Gentle Masks, Personal Grooming), Daily Checklist, and Progress Tracking.
class GroomingCoachScreen extends StatelessWidget {
  const GroomingCoachScreen({super.key});

  void _openLesson(BuildContext context, GroomingLesson lesson) {
    Navigator.of(context).pushNamed(
      AppRoutes.groomingLessonDetail,
      arguments: lesson,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final grooming = GroomingScope.of(context);

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: switch (grooming.status) {
            GroomingLoadStatus.loading => const GroomingLoadingView(),
            GroomingLoadStatus.error => Padding(
                padding: AppSpacing.pageHorizontal,
                child: Center(
                  child: GroomingErrorStateCard(
                    message:
                        grooming.errorMessage ?? 'Please try again shortly.',
                    onRetry: grooming.loadGroomingData,
                  ),
                ),
              ),
            GroomingLoadStatus.ready => _buildBody(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                grooming: grooming,
              ),
          },
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required GroomingController grooming,
  }) {
    final dailyTip = grooming.dailyTip;
    final lessons = grooming.filteredLessons;
    final morningRoutine = grooming.checklists.isNotEmpty
        ? grooming.checklists[0]
        : null;
    final eveningRoutine = grooming.checklists.length > 2
        ? grooming.checklists[2]
        : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageMargin,
        vertical: AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header + Saved Beauty Tips Action
          Row(
            children: [
              Material(
                color: colorScheme.surfaceContainerLow,
                shape: CircleBorder(
                  side: BorderSide(color: colorScheme.outlineVariant, width: 1),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Navigator.of(context).maybePop(),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Grooming & Beauty',
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              Badge(
                isLabelVisible: grooming.savedTipsCount > 0,
                label: Text('${grooming.savedTipsCount}'),
                backgroundColor: colorScheme.primary,
                textColor: colorScheme.onPrimary,
                child: Material(
                  color: colorScheme.surfaceContainerLow,
                  shape: CircleBorder(
                    side: BorderSide(
                      color: colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.savedBeautyTips),
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.bookmark_outline,
                        size: 20,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xl),

          // Daily Grooming Tip Card
          if (dailyTip != null) ...[
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainer,
                borderRadius: AppRadii.card,
                border: Border.all(color: AppColors.mutedGold, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dailyTip.categoryLabel.toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.secondary,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: grooming.isTipSaved(dailyTip.id)
                            ? 'Remove saved tip'
                            : 'Save beauty tip',
                        onPressed: () => grooming.toggleTipSaved(dailyTip.id),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        icon: Icon(
                          grooming.isTipSaved(dailyTip.id)
                              ? Icons.bookmark
                              : Icons.bookmark_border,
                          size: 20,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    dailyTip.title,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    dailyTip.content,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],

          // Progress Tracking Card
          GroomingProgressCard(
            grooming: grooming,
            onSavedTipsTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.savedBeautyTips),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Morning & Evening Routine Cards
          Text(
            'Daily Routines',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (morningRoutine != null)
                  Expanded(
                    child: _RoutineQuickCard(
                      icon: Icons.wb_sunny_outlined,
                      iconColor: colorScheme.secondary,
                      title: 'Morning Routine',
                      subtitle:
                          '${grooming.checkedCountForRoutine(morningRoutine)}/${morningRoutine.items.length} steps',
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.groomingChecklist),
                    ),
                  ),
                if (morningRoutine != null && eveningRoutine != null)
                  const SizedBox(width: AppSpacing.md),
                if (eveningRoutine != null)
                  Expanded(
                    child: _RoutineQuickCard(
                      icon: Icons.nights_stay_outlined,
                      iconColor: colorScheme.primary,
                      title: 'Evening Routine',
                      subtitle:
                          '${grooming.checkedCountForRoutine(eveningRoutine)}/${eveningRoutine.items.length} steps',
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.groomingChecklist),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // Personal Grooming Checklist Banner
          HpCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.groomingChecklist),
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
                    Icons.checklist_rounded,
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
                        'Personal Grooming Checklist',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Morning · Before office · Evening · Weekly self-care',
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

          const SizedBox(height: AppSpacing.xl),

          // Explore Studios (Makeup, Hairstyles, Skincare, Gentle Masks, Grooming)
          Text(
            'Explore Beauty & Grooming',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _CategoryChip(
                  label: 'All (${grooming.totalLessonsCount})',
                  isSelected: grooming.selectedCategory == null,
                  onTap: () => grooming.selectCategory(null),
                ),
                for (final category in GroomingCategory.values) ...[
                  const SizedBox(width: AppSpacing.sm),
                  _CategoryChip(
                    label: category.shortLabel,
                    isSelected: grooming.selectedCategory == category,
                    onTap: () => grooming.selectCategory(category),
                  ),
                ],
              ],
            ),
          ),

          // Contextual Evidence-Conscious Safety Disclaimer
          if (grooming.selectedCategory == GroomingCategory.skincare) ...[
            const SizedBox(height: AppSpacing.md),
            const _SafetyNoticeCard(
              message: LocalGroomingMockData.skincareEducationalDisclaimer,
            ),
          ] else if (grooming.selectedCategory ==
              GroomingCategory.homemadeMasks) ...[
            const SizedBox(height: AppSpacing.md),
            const _SafetyNoticeCard(
              message: LocalGroomingMockData.diyMaskSafetyDisclaimer,
            ),
          ],

          const SizedBox(height: AppSpacing.lg),

          if (lessons.isEmpty)
            GroomingEmptyStateCard(
              icon: Icons.spa_outlined,
              title: 'No lessons found',
              message: 'Select another category to explore beauty guides.',
              actionLabel: 'Show All Lessons',
              onAction: () => grooming.selectCategory(null),
            )
          else
            Column(
              children: [
                for (var i = 0; i < lessons.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  GroomingLessonCard(
                    lesson: lessons[i],
                    isCompleted: grooming.isLessonCompleted(lessons[i].id),
                    isTipSaved:
                        grooming.isTipSaved('lesson_tip_${lessons[i].id}'),
                    onToggleSaveTip: () => grooming
                        .toggleTipSaved('lesson_tip_${lessons[i].id}'),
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

class _RoutineQuickCard extends StatelessWidget {
  const _RoutineQuickCard({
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
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(subtitle, style: theme.textTheme.bodyMedium),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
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

class _SafetyNoticeCard extends StatelessWidget {
  const _SafetyNoticeCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.champagneTint,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.mutedGold, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_user_outlined,
            size: 18,
            color: colorScheme.secondary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: colorScheme.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
