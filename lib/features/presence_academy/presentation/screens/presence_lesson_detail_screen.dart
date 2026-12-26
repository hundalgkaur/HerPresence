import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/video/hp_video_player.dart';
import '../../../../core/video/video_catalog.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/entities/presence_entities.dart';
import '../state/presence_controller.dart';

/// Interactive Presence Coaching Lesson Detail screen.
/// Includes verified `HpVideoPlayer` (or labelled static guide), posture &
/// hand/leg cues, step-by-step coaching, interactive Q&A practice prompts,
/// mirror cues, common mistakes to avoid, interactive practice exercise,
/// bookmarking, and completion tracking.
class PresenceLessonDetailScreen extends StatefulWidget {
  const PresenceLessonDetailScreen({
    super.key,
    required this.lesson,
  });

  final PresenceLesson lesson;

  @override
  State<PresenceLessonDetailScreen> createState() =>
      _PresenceLessonDetailScreenState();
}

class _PresenceLessonDetailScreenState
    extends State<PresenceLessonDetailScreen> {
  final Set<int> _revealedPromptIndices = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final presence = PresenceScope.of(context);
    final lesson = widget.lesson;
    final isCompleted = presence.isLessonCompleted(lesson.id);
    final isSaved = presence.isLessonSaved(lesson.id);
    final isExerciseDone = presence.isExerciseCompleted(lesson.id);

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
                // Header + Save Bookmark
                Row(
                  children: [
                    Material(
                      color: colorScheme.surfaceContainerLow,
                      shape: CircleBorder(
                        side: BorderSide(color: colorScheme.outlineVariant),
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
                        lesson.category.shortTitle,
                        style: theme.textTheme.titleMedium,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Material(
                      color: colorScheme.surfaceContainerLow,
                      shape: CircleBorder(
                        side: BorderSide(color: colorScheme.outlineVariant),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => presence.toggleLessonSaved(lesson.id),
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: Icon(
                            isSaved ? Icons.bookmark : Icons.bookmark_border,
                            size: 20,
                            color: isSaved
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.lg),

                // Verified Video Player OR Clearly Labelled Visual Demonstration
                if (lesson.hasVerifiedVideo)
                  HpVideoPlayer(
                    media: VideoCatalog.forPresenceLesson(lesson),
                  )
                else
                  ClipRRect(
                    borderRadius: AppRadii.card,
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        lesson.imageAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                const SizedBox(height: AppSpacing.lg),

                Text(
                  '${lesson.subgroup.toUpperCase()} · ${lesson.durationLabel.toUpperCase()}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  lesson.title,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  lesson.shortDescription,
                  style: theme.textTheme.bodyLarge,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Recommended Posture & Hand/Leg Positioning
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recommended Posture',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        lesson.recommendedPosture,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Hand & Leg Positioning',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        lesson.handAndLegPositioning,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Step-by-Step Instructions
                Text(
                  'Step-by-Step Coaching',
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

                // Mirror Practice Cue (Smile & Expressions)
                if (lesson.mirrorPracticeCue != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.champagneTint,
                      borderRadius: AppRadii.card,
                      border: Border.all(color: AppColors.mutedGold),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.sentiment_satisfied_alt_outlined,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Mirror Practice Cue',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colorScheme.secondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                lesson.mirrorPracticeCue!,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSecondaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // Example Situations
                if (lesson.exampleSituations.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Example Situations',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: lesson.exampleSituations
                        .map((sit) => Chip(label: Text(sit)))
                        .toList(),
                  ),
                ],

                // Interactive Speaking Q&A Practice Prompts
                if (lesson.speakingPrompts.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Interactive Speaking Practice',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  for (var i = 0; i < lesson.speakingPrompts.length; i++) ...[
                    _SpeakingPromptCard(
                      prompt: lesson.speakingPrompts[i],
                      isRevealed: _revealedPromptIndices.contains(i),
                      onToggle: () {
                        setState(() {
                          if (_revealedPromptIndices.contains(i)) {
                            _revealedPromptIndices.remove(i);
                          } else {
                            _revealedPromptIndices.add(i);
                          }
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                ],

                const SizedBox(height: AppSpacing.lg),

                // Common Mistakes to Avoid
                Text(
                  'Common Mistakes to Avoid',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0;
                          i < lesson.commonMistakesToAvoid.length;
                          i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.sm),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 17,
                              color: colorScheme.secondary,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                lesson.commonMistakesToAvoid[i],
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Short Interactive Practice Exercise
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
                              lesson.practiceExerciseTitle,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Checkbox(
                            value: isExerciseDone,
                            activeColor: colorScheme.primary,
                            onChanged: (_) =>
                                presence.toggleExerciseCompleted(lesson.id),
                          ),
                        ],
                      ),
                      Text(
                        lesson.practiceExerciseInstruction,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        isExerciseDone
                            ? 'Practice exercise completed!'
                            : 'Try this short exercise, then check the box.',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.secondary,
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
                    await presence.toggleLessonCompleted(lesson.id);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            isCompleted
                                ? 'Marked "${lesson.title}" as in progress.'
                                : 'Completed "${lesson.title}" · Progress saved!',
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

class _SpeakingPromptCard extends StatelessWidget {
  const _SpeakingPromptCard({
    required this.prompt,
    required this.isRevealed,
    required this.onToggle,
  });

  final SpeakingPracticePrompt prompt;
  final bool isRevealed;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(prompt.question, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          TextButton.icon(
            onPressed: onToggle,
            icon: Icon(
              isRevealed ? Icons.expand_less : Icons.expand_more,
              size: 18,
            ),
            label: Text(
              isRevealed ? 'Hide sample response' : 'View sample response',
            ),
          ),
          if (isRevealed) ...[
            const Divider(),
            const SizedBox(height: AppSpacing.xs),
            Text(
              prompt.sampleAnswer,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            if (prompt.coachingNote.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                prompt.coachingNote,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
