import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/academy_controller.dart';

/// Feature 5: Daily Practice screen covering Five-minute walking practice,
/// Five-minute posture practice, Mirror practice, and Daily confidence challenge.
class DailyPracticeScreen extends StatelessWidget {
  const DailyPracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final academy = AcademyScope.of(context);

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
                      'DAILY PRACTICE RITUALS',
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
                        '${academy.dailyStreak}-day streak',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Daily Practice',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${academy.completedDailyPracticesTodayCount} of ${academy.dailyPractices.length} routines completed today · ${academy.practiceSessionsCount} total sessions logged.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                for (var i = 0; i < academy.dailyPractices.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  Builder(
                    builder: (context) {
                      final routine = academy.dailyPractices[i];
                      final isDone =
                          academy.isDailyPracticeCompleted(routine.id);

                      return HpCard(
                        backgroundColor: isDone
                            ? colorScheme.surfaceContainer
                            : colorScheme.surfaceContainerLow,
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: isDone
                                        ? AppColors.champagneTint
                                        : colorScheme.surfaceContainer,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isDone
                                          ? AppColors.mutedGold
                                          : colorScheme.outlineVariant,
                                      width: 1,
                                    ),
                                  ),
                                  child: Icon(
                                    routine.icon,
                                    size: 20,
                                    color: colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        routine.title,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        routine.subtitle,
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  '${routine.durationMinutes} min',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colorScheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                            const Divider(),
                            const SizedBox(height: AppSpacing.sm),
                            for (var stepIdx = 0;
                                stepIdx < routine.guidedSteps.length;
                                stepIdx++) ...[
                              if (stepIdx > 0)
                                const SizedBox(height: AppSpacing.xs + 2),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '0${stepIdx + 1}',
                                    style:
                                        theme.textTheme.labelSmall?.copyWith(
                                      color: colorScheme.secondary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Text(
                                      routine.guidedSteps[stepIdx],
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: AppSpacing.md),
                            if (isDone)
                              OutlinedButton.icon(
                                onPressed: () => academy
                                    .toggleDailyPracticeCompleted(routine.id),
                                icon: const Icon(
                                  Icons.check_circle,
                                  size: 18,
                                  color: AppColors.success,
                                ),
                                label: const Text('Completed Today'),
                              )
                            else
                              FilledButton(
                                onPressed: () {
                                  academy
                                      .toggleDailyPracticeCompleted(routine.id);
                                  ScaffoldMessenger.of(context)
                                    ..hideCurrentSnackBar()
                                    ..showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Logged "${routine.title}" · Practice session saved.',
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                },
                                child: const Text('Log Practice Session'),
                              ),
                          ],
                        ),
                      );
                    },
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
