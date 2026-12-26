import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/skin_colour_entities.dart';

/// Selectable colour swatch tile with active ring, finish tag, and save toggle.
class ColourSwatchTile extends StatelessWidget {
  const ColourSwatchTile({
    super.key,
    required this.swatch,
    required this.isSelected,
    required this.isSaved,
    required this.onTap,
    this.onToggleSave,
    this.badgeText,
  });

  final StudioColourSwatch swatch;
  final bool isSelected;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback? onToggleSave;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final luminance = swatch.color.computeLuminance();
    final checkColor = luminance > 0.55 ? Colors.black87 : Colors.white;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.surfaceContainer
              : colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: swatch.color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.mutedGold
                      : colorScheme.outlineVariant,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: isSelected
                  ? Icon(Icons.check, size: 18, color: checkColor)
                  : null,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          swatch.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (badgeText != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs + 2,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            borderRadius: AppRadii.pill,
                          ),
                          child: Text(
                            badgeText!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                        ),
                    ],
                  ),
                  Text(
                    swatch.finish,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontSize: 11,
                      color: colorScheme.secondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (onToggleSave != null)
              IconButton(
                tooltip: isSaved ? 'Remove favourite' : 'Save colour',
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  isSaved ? Icons.favorite : Icons.favorite_border,
                  size: 18,
                  color: isSaved
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
                onPressed: onToggleSave,
              ),
          ],
        ),
      ),
    );
  }
}
