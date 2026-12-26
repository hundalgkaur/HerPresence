import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/communication_entities.dart';
import '../state/communication_controller.dart';
import '../widgets/cadence_waveform.dart';

/// Feature 7: Daily Speaking Challenges screen with explicit consent-gated
/// local timed speaking practice and zero audio storage without consent.
class DailySpeakingChallengesScreen extends StatefulWidget {
  const DailySpeakingChallengesScreen({super.key});

  @override
  State<DailySpeakingChallengesScreen> createState() =>
      _DailySpeakingChallengesScreenState();
}

class _DailySpeakingChallengesScreenState
    extends State<DailySpeakingChallengesScreen> {
  String? _activeChallengeId;
  int _elapsedSeconds = 0;
  Timer? _timer;

  void _stopPracticeTimer() {
    _timer?.cancel();
    _timer = null;
    if (mounted) {
      setState(() {
        _activeChallengeId = null;
        _elapsedSeconds = 0;
      });
    }
  }

  Future<void> _togglePracticeSession(
    CommunicationController coach,
    SpeakingChallenge challenge,
  ) async {
    if (_activeChallengeId == challenge.id) {
      _stopPracticeTimer();
      return;
    }

    if (!coach.hasVoicePracticeConsent) {
      final allowed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          final theme = Theme.of(dialogContext);
          return AlertDialog(
            backgroundColor: theme.colorScheme.surface,
            title: Text(
              'Local Voice Practice Consent',
              style: theme.textTheme.headlineMedium,
            ),
            content: Text(
              'Begin a timed aloud practice session? HerPresence respects your privacy and never stores or uploads voice recordings without your explicit permission.',
              style: theme.textTheme.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                style: FilledButton.styleFrom(minimumSize: const Size(120, 44)),
                child: const Text('Allow Practice'),
              ),
            ],
          );
        },
      );

      if (allowed != true || !mounted) return;
      coach.grantVoicePracticeConsent();
    }

    _timer?.cancel();
    setState(() {
      _activeChallengeId = challenge.id;
      _elapsedSeconds = 0;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() => _elapsedSeconds += 1);
    });
  }

  String _formatClock(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final coach = CommunicationScope.of(context);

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
                      'SPEAKING CHALLENGES · ${coach.completedChallengesCount}/${coach.totalChallengesCount} DONE',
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
                        '${coach.practiceStreak}-day streak',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Daily Speaking Challenges',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Short daily prompts to strengthen clarity, vocal warmth, and grounded pacing. No audio is saved without your consent.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                for (var i = 0; i < coach.speakingChallenges.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.lg),
                  Builder(
                    builder: (context) {
                      final challenge = coach.speakingChallenges[i];
                      final isDone = coach.isChallengeCompleted(challenge.id);
                      final isActive = _activeChallengeId == challenge.id;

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
                                Expanded(
                                  child: Text(
                                    challenge.title,
                                    style: theme.textTheme.headlineMedium,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  challenge.durationLabel,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colorScheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              challenge.prompt,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),

                            // Sample Opening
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
                              child: Text(
                                'Starter: ${challenge.sampleOpening}',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),

                            const SizedBox(height: AppSpacing.md),

                            for (var tipIdx = 0;
                                tipIdx < challenge.deliveryTips.length;
                                tipIdx++) ...[
                              if (tipIdx > 0)
                                const SizedBox(height: AppSpacing.xs),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '0${tipIdx + 1}',
                                    style:
                                        theme.textTheme.labelSmall?.copyWith(
                                      color: colorScheme.secondary,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Text(
                                      challenge.deliveryTips[tipIdx],
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ),
                                ],
                              ),
                            ],

                            const SizedBox(height: AppSpacing.md),

                            // Consent-Gated Local Timed Practice Box
                            if (isActive) ...[
                              Container(
                                padding: const EdgeInsets.all(AppSpacing.md),
                                decoration: BoxDecoration(
                                  color: AppColors.champagneTint,
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.md),
                                  border: Border.all(
                                    color: AppColors.mutedGold,
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const CadenceWaveform(isActive: true),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      'Practicing aloud · ${_formatClock(_elapsedSeconds)} / ${_formatClock(challenge.suggestedSeconds)}',
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: colorScheme.onSecondaryContainer,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),
                            ],

                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () => _togglePracticeSession(
                                    coach,
                                    challenge,
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(0, 44),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.lg,
                                    ),
                                  ),
                                  icon: Icon(
                                    isActive ? Icons.stop : Icons.mic_none,
                                    size: 18,
                                  ),
                                  label: Text(
                                    isActive
                                        ? 'Stop Practice'
                                        : 'Practice Aloud',
                                  ),
                                ),
                                FilledButton.icon(
                                  onPressed: () {
                                    if (isActive) _stopPracticeTimer();
                                    coach
                                        .toggleChallengeCompleted(challenge.id);
                                  },
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size(0, 44),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.lg,
                                    ),
                                    backgroundColor: isDone
                                        ? AppColors.success
                                        : colorScheme.primary,
                                  ),
                                  icon: Icon(
                                    isDone
                                        ? Icons.check_circle_outline
                                        : Icons.check,
                                    size: 18,
                                  ),
                                  label: Text(
                                    isDone
                                        ? 'Completed'
                                        : 'Mark Complete',
                                  ),
                                ),
                              ],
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
