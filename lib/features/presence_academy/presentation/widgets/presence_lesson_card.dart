import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/presence_entities.dart';

/// Compact visual lesson card for Presence Academy lists, recommendations,
/// and Context-Aware Coaching plans.
class PresenceLessonCard extends StatelessWidget {
  const PresenceLessonCard({
    super.key,
    required this.lesson,
    required this.isCompleted,
    required this.isSaved,
    required this.onTap,
    required this.onToggleSave,
    this.stepBadge,
  });

  final PresenceLesson lesson;
  final bool isCompleted;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;
  final String? stepBadge;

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
          // Editorial Lesson Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.base),
            child: Stack(
              children: [
                SizedBox(
                  width: 72,
                  height: 76,
                  child: Image.asset(
                    lesson.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: colorScheme.surfaceContainer,
                      alignment: Alignment.center,
                      child: Icon(
                        lesson.category.icon,
                        size: 24,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                if (isCompleted)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),

          // Concise coaching metadata
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (stepBadge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs + 2,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: AppRadii.pill,
                        ),
                        child: Text(
                          stepBadge!,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            color: colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    Text(
                      '${lesson.subgroup} · ${lesson.durationLabel}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  lesson.title,
                  style: theme.textTheme.titleMedium?.copyWith(fontSize: 15),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  lesson.shortDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: isSaved ? 'Remove saved lesson' : 'Save lesson',
            visualDensity: VisualDensity.compact,
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              size: 20,
              color:
                  isSaved ? colorScheme.primary : colorScheme.onSurfaceVariant,
            ),
            onPressed: onToggleSave,
          ),
        ],
      ),
    );
  }
}
