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

/// Section 9 Differentiator: Context-Aware Coaching.
/// Users choose an Occasion (8 options) and Clothing type (6 options) and
/// receive a strictly relevant, step-by-step coaching plan + tailored habits to avoid.
class ContextCoachingScreen extends StatelessWidget {
  const ContextCoachingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final presence = PresenceScope.of(context);
    final plan = presence.activeContextPlan;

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
                  'CONTEXT-AWARE COACHING',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Coach My Moment',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Select your occasion and clothing to see only the coaching lessons and habits that matter for this moment.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // 1. Occasion Picker
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '1. Select Occasion',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: PresenceOccasion.values.map((occasion) {
                          final selected = presence.selectedOccasion == occasion;
                          return ChoiceChip(
                            avatar: Icon(occasion.icon, size: 16),
                            label: Text(occasion.label),
                            selected: selected,
                            onSelected: (_) =>
                                presence.selectContext(occasion: occasion),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const Divider(),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        '2. Select Clothing',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: PresenceClothing.values.map((clothing) {
                          final selected = presence.selectedClothing == clothing;
                          return ChoiceChip(
                            avatar: Icon(clothing.icon, size: 16),
                            label: Text(clothing.label),
                            selected: selected,
                            onSelected: (_) =>
                                presence.selectContext(clothing: clothing),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Tailored Coaching Plan Header
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.champagneTint,
                    borderRadius: AppRadii.card,
                    border: Border.all(color: AppColors.mutedGold),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOUR TAILORED COACHING PLAN',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        plan.headline,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        plan.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                Text(
                  'Recommended Step-by-Step Lessons (${plan.relevantLessons.length})',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),

                for (var i = 0; i < plan.relevantLessons.length; i++) ...[
                  PresenceLessonCard(
                    lesson: plan.relevantLessons[i],
                    stepBadge: 'Step ${i + 1}',
                    isCompleted:
                        presence.isLessonCompleted(plan.relevantLessons[i].id),
                    isSaved: presence.isLessonSaved(plan.relevantLessons[i].id),
                    onToggleSave: () =>
                        presence.toggleLessonSaved(plan.relevantLessons[i].id),
                    onTap: () {
                      presence.markLessonViewed(plan.relevantLessons[i].id);
                      Navigator.of(context).pushNamed(
                        AppRoutes.presenceLessonDetail,
                        arguments: plan.relevantLessons[i],
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],

                if (plan.habitsToAvoid.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Things to Keep in Mind',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context)
                            .pushNamed(AppRoutes.presenceThingsToAvoid),
                        child: const Text('View all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  for (final habit in plan.habitsToAvoid.take(3)) ...[
                    HpCard(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            habit.habitTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Instead: ${habit.kindAlternative}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
