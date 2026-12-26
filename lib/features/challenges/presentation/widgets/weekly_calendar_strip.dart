import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';

/// Weekly M–S calendar strip matching Stitch `DailyChallenges.html`.
class WeeklyCalendarStrip extends StatelessWidget {
  const WeeklyCalendarStrip({
    super.key,
    required this.completedDays,
    this.todayIndex = 4,
  });

  final List<bool> completedDays;
  final int todayIndex;

  static const List<String> _dayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  static const List<String> _dayNumbers = [
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: List.generate(7, (index) {
          final isCompleted =
              index < completedDays.length && completedDays[index];
          final isToday = index == todayIndex;

          return Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _dayLetters[index],
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isToday
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted
                        ? colorScheme.primary
                        : isToday
                            ? AppColors.champagneTint
                            : colorScheme.surfaceContainer,
                    border: isCompleted
                        ? null
                        : Border.all(
                            color: isToday
                                ? AppColors.mutedGold
                                : colorScheme.outlineVariant,
                            width: 1,
                          ),
                  ),
                  child: isCompleted
                      ? Icon(
                          Icons.check,
                          size: 14,
                          color: colorScheme.onPrimary,
                        )
                      : Text(
                          _dayNumbers[index],
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontSize: 11,
                            color: isToday
                                ? colorScheme.onSecondaryContainer
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
