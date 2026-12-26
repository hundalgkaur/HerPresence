import 'package:flutter/material.dart';

import '../../app/theme/app_spacing.dart';
import '../constants/app_constants.dart';

/// Reusable multi-select pill chip group styled to match Stitch `DESIGN.md`.
class HpSelectableChipGroup extends StatelessWidget {
  const HpSelectableChipGroup({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onToggle,
    this.showCheckmark = false,
  });

  final List<String> options;
  final Set<String> selectedValues;
  final ValueChanged<String> onToggle;
  final bool showCheckmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: options.map((option) {
        final isSelected = selectedValues.contains(option);
        return Semantics(
          button: true,
          selected: isSelected,
          label: option,
          child: InkWell(
            onTap: () => onToggle(option),
            borderRadius: AppRadii.pill,
            child: AnimatedContainer(
              duration: AppConstants.stateChangeDuration,
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.surfaceContainerLow,
                borderRadius: AppRadii.pill,
                border: Border.all(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.outlineVariant,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showCheckmark && isSelected) ...[
                    Icon(
                      Icons.check,
                      size: 14,
                      color: colorScheme.onPrimary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Flexible(
                    child: Text(
                      option,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
