import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/video/hp_video_player.dart';
import '../../../../core/video/video_catalog.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../data/datasources/local_grooming_mock_data.dart';
import '../../domain/entities/grooming_entities.dart';
import '../state/grooming_controller.dart';

/// Detail screen for Everyday Makeup, Hairstyles, Skincare, Gentle DIY Masks,
/// and Personal Grooming lessons.
class GroomingLessonDetailScreen extends StatelessWidget {
  const GroomingLessonDetailScreen({
    super.key,
    required this.lesson,
  });

  final GroomingLesson lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final grooming = GroomingScope.of(context);
    final isCompleted = grooming.isLessonCompleted(lesson.id);
    final tipId = 'lesson_tip_${lesson.id}';
    final isTipSaved = grooming.isTipSaved(tipId);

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
                // Header + Save Tip Bookmark
                Row(
                  children: [
                    Material(
                      color: colorScheme.surfaceContainerLow,
                      shape: CircleBorder(
                        side: BorderSide(
                          color: colorScheme.outlineVariant,
                          width: 1,
                        ),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.of(context).maybePop(),
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: Icon(
                            Icons.arrow_back,
                            size: 20,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        lesson.category.fullLabel,
                        style: theme.textTheme.titleMedium,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Material(
                      color: colorScheme.surfaceContainerLow,
                      shape: CircleBorder(
                        side: BorderSide(
                          color: colorScheme.outlineVariant,
                          width: 1,
                        ),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => grooming.toggleTipSaved(tipId),
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: Icon(
                            isTipSaved ? Icons.bookmark : Icons.bookmark_border,
                            size: 20,
                            color: isTipSaved
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.lg),

                // Instructional Video Demonstration
                HpVideoPlayer(
                  media: VideoCatalog.forGroomingLesson(lesson),
                ),

                const SizedBox(height: AppSpacing.lg),

                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    Text(
                      '${lesson.category.shortLabel.toUpperCase()} · LESSON ${lesson.formattedNumber}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                    ),
                    Text(
                      'Practice time · ${lesson.durationLabel}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  lesson.title,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  lesson.subtitle,
                  style: theme.textTheme.bodyLarge,
                ),

                // Extra category-level safety disclaimer for Skincare & DIY Masks
                if (lesson.category == GroomingCategory.skincare ||
                    lesson.category == GroomingCategory.homemadeMasks) ...[
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.champagneTint,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                      border: Border.all(color: AppColors.mutedGold, width: 1),
                    ),
                    child: Text(
                      lesson.category == GroomingCategory.homemadeMasks
                          ? LocalGroomingMockData.diyMaskSafetyDisclaimer
                          : LocalGroomingMockData.skincareEducationalDisclaimer,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: AppSpacing.xl),

                // Required Products
                Text(
                  'Required Products & Tools',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0;
                          i < lesson.requiredProducts.length;
                          i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.sm),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: AppColors.mutedGold,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                lesson.requiredProducts[i],
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Step-by-Step Instructions
                Text(
                  'Step-by-Step Instructions',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      for (var i = 0; i < lesson.steps.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                (i + 1).toString().padLeft(2, '0'),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.secondary,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Text(
                                lesson.steps[i],
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Key Savable Beauty Tip + Safety Note
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Key Beauty Tip',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => grooming.toggleTipSaved(tipId),
                            icon: Icon(
                              isTipSaved
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              size: 16,
                            ),
                            label: Text(isTipSaved ? 'Saved' : 'Save Tip'),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        lesson.keyTip,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const Divider(),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Safety Note: ${lesson.safetyNote}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                HpPrimaryButton(
                  label: isCompleted
                      ? 'Lesson Completed'
                      : 'Mark Lesson Complete',
                  leadingIcon:
                      isCompleted ? Icons.check_circle_outline : Icons.check,
                  onPressed: () async {
                    await grooming.toggleLessonCompleted(lesson.id);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            isCompleted
                                ? 'Marked "${lesson.title}" as in progress.'
                                : 'Completed "${lesson.title}" · Progress updated!',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
