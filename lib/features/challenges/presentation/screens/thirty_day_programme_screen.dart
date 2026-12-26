import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/challenges_controller.dart';

/// Feature 2: Structured 30-Day Confidence Programme screen.
class ThirtyDayProgrammeScreen extends StatefulWidget {
  const ThirtyDayProgrammeScreen({super.key});

  @override
  State<ThirtyDayProgrammeScreen> createState() =>
      _ThirtyDayProgrammeScreenState();
}

class _ThirtyDayProgrammeScreenState extends State<ThirtyDayProgrammeScreen> {
  int? _selectedWeek; // null = All, 1..4 (Week 4 covers Days 22–30)

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final challenges = ChallengesScope.of(context);

    final days = challenges.programmeDays.where((day) {
      if (_selectedWeek == null) return true;
      if (_selectedWeek == 4) return day.dayNumber >= 22;
      return day.weekNumber == _selectedWeek;
    }).toList();

    final percent = (challenges.programmeProgress * 100).round();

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
                  'GRADUAL DAILY PRACTICE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '30-Day Confidence Programme',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Small, realistic daily practices to strengthen self-awareness, comfort, boundaries, and composed communication at your own pace.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Programme Progress Card
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${challenges.completedProgramDaysCount} of 30 days complete',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            '$percent%',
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
                          value: challenges.programmeProgress,
                          minHeight: 6,
                          backgroundColor: colorScheme.surfaceContainerHigh,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Week Filter Pills
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _WeekChip(
                        label: 'All 30 Days',
                        isSelected: _selectedWeek == null,
                        onTap: () => setState(() => _selectedWeek = null),
                      ),
                      for (var week = 1; week <= 4; week++) ...[
                        const SizedBox(width: AppSpacing.sm),
                        _WeekChip(
                          label: 'Week $week',
                          isSelected: _selectedWeek == week,
                          onTap: () => setState(() => _selectedWeek = week),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                for (var i = 0; i < days.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  Builder(
                    builder: (context) {
                      final day = days[i];
                      final isDone =
                          challenges.isProgramDayCompleted(day.dayNumber);

                      return HpCard(
                        backgroundColor: isDone
                            ? colorScheme.surfaceContainer
                            : colorScheme.surfaceContainerLow,
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.xs,
                              children: [
                                Text(
                                  '${day.dayLabel.toUpperCase()} · ${day.theme.toUpperCase()}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colorScheme.secondary,
                                  ),
                                ),
                                Text(
                                  day.durationLabel,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              day.title,
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              day.explanation,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.md),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainerLowest,
                                borderRadius:
                                    BorderRadius.circular(AppRadii.base),
                                border: Border.all(
                                  color: colorScheme.outlineVariant,
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Practical Activity',
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    day.practicalActivity,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            if (isDone)
                              OutlinedButton.icon(
                                onPressed: () => challenges
                                    .toggleProgramDayCompleted(day.dayNumber),
                                icon: const Icon(
                                  Icons.check_circle,
                                  size: 18,
                                  color: AppColors.success,
                                ),
                                label: const Text('Completed'),
                              )
                            else
                              FilledButton(
                                onPressed: () => challenges
                                    .toggleProgramDayCompleted(day.dayNumber),
                                child: Text('Complete ${day.dayLabel}'),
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

class _WeekChip extends StatelessWidget {
  const _WeekChip({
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
