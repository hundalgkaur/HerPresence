import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/grooming_entities.dart';

/// Reusable Stitch-styled lesson card for Makeup, Hairstyles, Skincare,
/// Gentle DIY Masks, and Personal Grooming.
class GroomingLessonCard extends StatelessWidget {
  const GroomingLessonCard({
    super.key,
    required this.lesson,
    required this.isCompleted,
    required this.isTipSaved,
    required this.onToggleSaveTip,
    required this.onTap,
  });

  final GroomingLesson lesson;
  final bool isCompleted;
  final bool isTipSaved;
  final VoidCallback onToggleSaveTip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.base),
            child: SizedBox(
              width: 72,
              height: 72,
              child: Image.asset(
                lesson.imageAsset,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: colorScheme.surfaceContainer,
                  child: Icon(
                    Icons.spa_outlined,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      '${lesson.category.shortLabel.toUpperCase()} · ${lesson.durationLabel.toUpperCase()}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                        fontSize: 10,
                      ),
                    ),
                    if (isCompleted)
                      const Icon(
                        Icons.check_circle,
                        size: 16,
                        color: AppColors.success,
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  lesson.title,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  lesson.subtitle,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          IconButton(
            tooltip: isTipSaved ? 'Remove saved tip' : 'Save beauty tip',
            onPressed: onToggleSaveTip,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            icon: Icon(
              isTipSaved ? Icons.bookmark : Icons.bookmark_border,
              size: 18,
              color: isTipSaved
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
