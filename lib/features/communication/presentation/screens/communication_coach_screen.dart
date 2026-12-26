import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/communication_entities.dart';
import '../state/communication_controller.dart';
import '../widgets/cadence_waveform.dart';
import '../widgets/communication_lesson_card.dart';
import '../widgets/communication_progress_card.dart';
import '../widgets/communication_state_view.dart';

/// 13 · Communication Coach — Communication Dashboard faithfully matching
/// Stitch `CommunicationCoach.html` with Daily Communication Tip, Speaking
/// Confidence Progress, 4 Lesson Tracks, Conversation Simulator, and Daily Speaking Challenges.
class CommunicationCoachScreen extends StatefulWidget {
  const CommunicationCoachScreen({super.key});

  @override
  State<CommunicationCoachScreen> createState() =>
      _CommunicationCoachScreenState();
}

class _CommunicationCoachScreenState extends State<CommunicationCoachScreen> {
  bool _isPracticingAloud = false;

  Future<void> _handlePracticeMicTap(CommunicationController coach) async {
    if (_isPracticingAloud) {
      setState(() => _isPracticingAloud = false);
      return;
    }

    if (!coach.hasVoicePracticeConsent) {
      final granted = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          final theme = Theme.of(dialogContext);
          return AlertDialog(
            backgroundColor: theme.colorScheme.surface,
            title: Text(
              'Voice Practice Permission',
              style: theme.textTheme.headlineMedium,
            ),
            content: Text(
              'Start a local aloud practice session? HerPresence does not record, store, or upload your voice without explicit permission.',
              style: theme.textTheme.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Not Now'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                style: FilledButton.styleFrom(minimumSize: const Size(110, 44)),
                child: const Text('Allow Practice'),
              ),
            ],
          );
        },
      );

      if (granted != true || !mounted) return;
      coach.grantVoicePracticeConsent();
    }

    setState(() => _isPracticingAloud = true);
  }

  void _openLesson(BuildContext context, CommunicationLesson lesson) {
    Navigator.of(context).pushNamed(
      AppRoutes.communicationLessonDetail,
      arguments: lesson,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final coach = CommunicationScope.of(context);

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: switch (coach.status) {
            CommunicationLoadStatus.loading => const CommunicationLoadingView(),
            CommunicationLoadStatus.error => Padding(
                padding: AppSpacing.pageHorizontal,
                child: Center(
                  child: CommunicationErrorStateCard(
                    message: coach.errorMessage ?? 'Please try again shortly.',
                    onRetry: coach.loadCommunicationData,
                  ),
                ),
              ),
            CommunicationLoadStatus.ready => _buildDashboardBody(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                coach: coach,
              ),
          },
        ),
      ),
    );
  }

  Widget _buildDashboardBody({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required CommunicationController coach,
  }) {
    final tip = coach.dailyTip;
    final lessons = coach.filteredLessons;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageMargin,
        vertical: AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stitch Back Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Material(
                color: colorScheme.surfaceContainerLow,
                shape: CircleBorder(
                  side: BorderSide(color: colorScheme.outlineVariant, width: 1),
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
                  'Communication Coach',
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 40, height: 40),
            ],
          ),

          const SizedBox(height: AppSpacing.xl),

          // Daily Communication Tip + Stitch Active Practice Card
          if (tip != null) ...[
            HpCard(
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
                        'Daily Communication Tip',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                      Text(
                        tip.scenarioLabel,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    tip.title,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Read aloud at a steady pace: “${tip.promptQuote}”',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    tip.guidance,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Stitch Interactive Voice Practice Prompt + Cadence Bars
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      borderRadius: AppRadii.card,
                      border: Border.all(
                        color: _isPracticingAloud
                            ? AppColors.mutedGold
                            : colorScheme.outlineVariant,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        CadenceWaveform(isActive: _isPracticingAloud),
                        const SizedBox(height: AppSpacing.md),
                        Semantics(
                          button: true,
                          label: _isPracticingAloud
                              ? 'Stop aloud practice'
                              : 'Tap to practice aloud',
                          child: Material(
                            color: colorScheme.primary,
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => _handlePracticeMicTap(coach),
                              child: SizedBox(
                                width: 56,
                                height: 56,
                                child: Icon(
                                  _isPracticingAloud ? Icons.stop : Icons.mic,
                                  color: colorScheme.onPrimary,
                                  size: 26,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          _isPracticingAloud
                              ? 'Practicing aloud · No audio stored without consent'
                              : 'Tap to practice aloud',
                          style: theme.textTheme.labelMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],

          // Speaking Confidence & Learning Progress
          CommunicationProgressCard(coach: coach),

          const SizedBox(height: AppSpacing.xl),

          // Stitch Conversation Practice & Daily Speaking Challenge Section
          Text(
            'Interactive Practice',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          HpCard(
            padding: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: AppRadii.card,
              child: Column(
                children: [
                  _PracticeNavRow(
                    icon: Icons.forum_outlined,
                    iconColor: colorScheme.primary,
                    title: 'Conversation Simulator',
                    subtitle:
                        '6 realistic scenarios · ${coach.completedScenariosCount}/${coach.totalScenariosCount} practiced',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.conversationSimulator),
                  ),
                  const Divider(),
                  _PracticeNavRow(
                    icon: Icons.record_voice_over_outlined,
                    iconColor: colorScheme.secondary,
                    title: 'Daily Speaking Challenges',
                    subtitle:
                        '5 timed prompts · ${coach.completedChallengesCount}/${coach.totalChallengesCount} done',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.dailySpeakingChallenges),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Curriculum Filter Chips across all 4 Tracks
          Text(
            'Communication Lessons',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _TrackPill(
                  label: 'All (${coach.totalLessonsCount})',
                  isSelected: coach.selectedTrack == null,
                  onTap: () => coach.selectTrack(null),
                ),
                for (final track in CommunicationTrack.values) ...[
                  const SizedBox(width: AppSpacing.sm),
                  _TrackPill(
                    label: track.shortLabel,
                    isSelected: coach.selectedTrack == track,
                    onTap: () => coach.selectTrack(track),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          if (lessons.isEmpty)
            CommunicationEmptyStateCard(
              icon: Icons.record_voice_over_outlined,
              title: 'No lessons found in this track',
              message: 'Switch back to All to browse all 28 lessons.',
              actionLabel: 'Show All Lessons',
              onAction: () => coach.selectTrack(null),
            )
          else
            Column(
              children: [
                for (var i = 0; i < lessons.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  CommunicationLessonCard(
                    lesson: lessons[i],
                    isCompleted: coach.isLessonCompleted(lessons[i].id),
                    onTap: () => _openLesson(context, lessons[i]),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _PracticeNavRow extends StatelessWidget {
  const _PracticeNavRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colorScheme.outlineVariant,
                    width: 1,
                  ),
                ),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(subtitle, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrackPill extends StatelessWidget {
  const _TrackPill({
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
        curve: Curves.easeOut,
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
