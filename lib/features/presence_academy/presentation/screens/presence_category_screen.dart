import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/presence_entities.dart';
import '../state/presence_controller.dart';
import '../widgets/presence_lesson_card.dart';

/// Category curriculum screen displaying lessons cleanly grouped by subgroup
/// (e.g. Western Clothing, Traditional Indian Clothing, Professional Situations)
/// plus direct access to "Things to Avoid" inside Body Language.
class PresenceCategoryScreen extends StatelessWidget {
  const PresenceCategoryScreen({
    super.key,
    required this.category,
  });

  final PresenceCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final presence = PresenceScope.of(context);
    final lessons = presence.lessonsForCategory(category);
    final completed = presence.completedCountForCategory(category);
    final progress = lessons.isEmpty ? 0.0 : completed / lessons.length;

    // Group lessons cleanly by subgroup preserving insertion order
    final subgroups = <String, List<PresenceLesson>>{};
    for (final lesson in lessons) {
      subgroups.putIfAbsent(lesson.subgroup, () => []).add(lesson);
    }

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
                  'PRESENCE ACADEMY',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  category.fullTitle,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  category.subtitle,
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Category Progress Strip
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Category Progress',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            '$completed / ${lessons.length} completed',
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
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.mutedGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Dedicated "Things to Avoid" entry card inside Body Language
                if (category == PresenceCategory.bodyLanguage) ...[
                  const SizedBox(height: AppSpacing.md),
                  HpCard(
                    backgroundColor: AppColors.champagneTint,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.presenceThingsToAvoid),
                    child: Row(
                      children: [
                        Icon(
                          Icons.lightbulb_outline,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Things to Avoid',
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                'Gentle alternatives for common nervous habits — without shame',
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
                ],

                const SizedBox(height: AppSpacing.xl),

                for (final entry in subgroups.entries) ...[
                  Text(
                    entry.key,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (final lesson in entry.value) ...[
                    PresenceLessonCard(
                      lesson: lesson,
                      isCompleted: presence.isLessonCompleted(lesson.id),
                      isSaved: presence.isLessonSaved(lesson.id),
                      onToggleSave: () => presence.toggleLessonSaved(lesson.id),
                      onTap: () {
                        presence.markLessonViewed(lesson.id);
                        Navigator.of(context).pushNamed(
                          AppRoutes.presenceLessonDetail,
                          arguments: lesson,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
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
