import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/grooming_entities.dart';
import '../state/grooming_controller.dart';

/// Feature 7: Interactive Daily Grooming Checklists covering Morning grooming,
/// Before office, Evening skincare, and Weekly self-care.
class GroomingChecklistScreen extends StatelessWidget {
  const GroomingChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final grooming = GroomingScope.of(context);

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

                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      'ROUTINES · ${grooming.completedRoutinesCount}/${grooming.checklists.length} COMPLETE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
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
                        border: Border.all(color: AppColors.mutedGold, width: 1),
                      ),
                      child: Text(
                        '${grooming.dailyStreak}-day streak',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Daily Grooming Checklist',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Calm, repeatable self-care habits for mornings, workdays, evenings, and weekly resets.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                for (var i = 0; i < grooming.checklists.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.lg),
                  _RoutineChecklistCard(
                    routine: grooming.checklists[i],
                    grooming: grooming,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoutineChecklistCard extends StatelessWidget {
  const _RoutineChecklistCard({
    required this.routine,
    required this.grooming,
  });

  final GroomingRoutine routine;
  final GroomingController grooming;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final checkedCount = grooming.checkedCountForRoutine(routine);
    final total = routine.items.length;
    final isDone = grooming.isRoutineCompleted(routine);

    return HpCard(
      backgroundColor:
          isDone ? colorScheme.surfaceContainer : colorScheme.surfaceContainerLow,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      routine.cadenceLabel,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                    ),
                    Text(
                      isDone ? 'Routine Complete' : '$checkedCount/$total done',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: isDone
                            ? AppColors.success
                            : colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  routine.title,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  routine.subtitle,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                ClipRRect(
                  borderRadius: AppRadii.pill,
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : checkedCount / total,
                    minHeight: 5,
                    backgroundColor: colorScheme.surfaceContainerHigh,
                    color: isDone ? AppColors.success : colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          for (var i = 0; i < routine.items.length; i++) ...[
            if (i > 0) const Divider(),
            Builder(
              builder: (context) {
                final item = routine.items[i];
                final isChecked = grooming.isChecklistItemChecked(item.id);
                return InkWell(
                  onTap: () => grooming.toggleChecklistItem(item.id),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Icon(
                            isChecked
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            size: 20,
                            color: isChecked
                                ? AppColors.success
                                : colorScheme.outlineVariant,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.label,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                  decoration: isChecked
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.detail,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
