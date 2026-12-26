import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_bottom_nav_bar.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../../profile/presentation/state/profile_controller.dart';
import '../state/challenges_controller.dart';
import '../widgets/challenges_state_view.dart';
import '../widgets/weekly_calendar_strip.dart';

/// 14 · Daily Challenges — Feature 1 Confidence Dashboard faithfully matching
/// Stitch `DailyChallenges.html` with Today's Confidence Activity, Daily Motivational
/// Message, Current Progress, Personal Development Goals, Daily Confidence Tasks,
/// and entry cards into 30-Day Programme, Growth Journal, Affirmations, and Progress.
class DailyChallengesScreen extends StatefulWidget {
  const DailyChallengesScreen({super.key});

  @override
  State<DailyChallengesScreen> createState() => _DailyChallengesScreenState();
}

class _DailyChallengesScreenState extends State<DailyChallengesScreen> {
  final _reflectionController = TextEditingController();

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

  void _handleBottomNavTap(BuildContext context, int index) {
    if (index == 3) return;
    final route = switch (index) {
      0 => AppRoutes.dashboard,
      1 => AppRoutes.fashionStylist,
      2 => AppRoutes.confidenceAcademy,
      4 => AppRoutes.profile,
      _ => AppRoutes.dailyChallenges,
    };
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final challenges = ChallengesScope.of(context);
    final profile = ProfileScope.of(context).profile;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Responsive.constrainBody(
          child: switch (challenges.status) {
            ChallengesLoadStatus.loading => const ChallengesLoadingView(),
            ChallengesLoadStatus.error => Padding(
                padding: AppSpacing.pageHorizontal,
                child: Center(
                  child: ChallengesErrorStateCard(
                    message:
                        challenges.errorMessage ?? 'Please try again shortly.',
                    onRetry: challenges.load,
                  ),
                ),
              ),
            ChallengesLoadStatus.ready => _buildBody(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                challenges: challenges,
                personalGoals: profile.developmentGoals,
              ),
          },
        ),
      ),
      bottomNavigationBar: HpBottomNavBar(
        currentIndex: 3,
        onTap: (index) => _handleBottomNavTap(context, index),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required ChallengesController challenges,
    required List<String> personalGoals,
  }) {
    final spotlight = challenges.todaysActivity;
    final isSpotlightDone =
        challenges.isProgramDayCompleted(spotlight.dayNumber);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.xl,
        AppSpacing.pageMargin,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stitch Header + Streak Pill
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PRESENCE RITUALS',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Daily Challenges',
                    style: theme.textTheme.headlineLarge,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs + 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.champagneTint,
                  borderRadius: AppRadii.pill,
                  border: Border.all(color: AppColors.mutedGold, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_fire_department_outlined,
                      size: 16,
                      color: colorScheme.secondary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      '${challenges.dailyStreak} days',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // Weekly Progress Summary Strip
          WeeklyCalendarStrip(
            completedDays: challenges.weeklyCompletedDays,
          ),

          const SizedBox(height: AppSpacing.lg),

          // Today's Confidence Activity Spotlight Card (Stitch DailyChallenges.html)
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: AppRadii.card,
              border: Border.all(color: AppColors.mutedGold, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Today's Spotlight · ${spotlight.dayLabel}",
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            spotlight.title,
                            style: theme.textTheme.headlineMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.mutedGold, width: 1),
                      ),
                      child: Icon(
                        Icons.wb_twilight_outlined,
                        size: 20,
                        color: colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  spotlight.practicalActivity,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Quick reflection',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                TextField(
                  controller: _reflectionController,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'How did the practice shift your composure?',
                    hintStyle: theme.textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                HpPrimaryButton(
                  label: isSpotlightDone ? 'Completed' : 'Mark Complete',
                  leadingIcon: Icons.check_circle_outline,
                  onPressed: () async {
                    await challenges.toggleProgramDayCompleted(
                      spotlight.dayNumber,
                      reflection: _reflectionController.text,
                    );
                    if (!context.mounted) return;
                    _reflectionController.clear();
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            isSpotlightDone
                                ? 'Updated ${spotlight.dayLabel} status.'
                                : 'Completed ${spotlight.dayLabel}: ${spotlight.title}!',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Daily Motivational Message
          HpCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DAILY NOTE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  challenges.motivationalMessage,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Growth Hub Navigation Cards (30-Day Programme, Journal, Affirmations, Progress)
          Text(
            'Personal Growth Studio',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _GrowthHubCard(
                    icon: Icons.calendar_today_outlined,
                    iconColor: colorScheme.primary,
                    title: '30-Day Programme',
                    subtitle: '${challenges.completedProgramDaysCount}/30 days',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.thirtyDayProgramme),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _GrowthHubCard(
                    icon: Icons.book_outlined,
                    iconColor: colorScheme.secondary,
                    title: 'Growth Journal',
                    subtitle: '${challenges.journalEntries.length} private notes',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.growthJournal),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _GrowthHubCard(
                    icon: Icons.auto_awesome_outlined,
                    iconColor: colorScheme.secondary,
                    title: 'Daily Affirmations',
                    subtitle:
                        '${challenges.savedAffirmations.length} favourites',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.dailyAffirmations),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _GrowthHubCard(
                    icon: Icons.insights_outlined,
                    iconColor: colorScheme.primary,
                    title: 'Progress Dashboard',
                    subtitle:
                        '${(challenges.programmeProgress * 100).round()}% programme',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.growthProgress),
                  ),
                ),
              ],
            ),
          ),

          // Personal Development Goals (Synced from Personal Profile)
          if (personalGoals.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text(
              'Your Personal Development Goals',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs + 2,
              runSpacing: AppSpacing.xs + 2,
              children: personalGoals.map((goal) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs + 2,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: AppRadii.pill,
                    border: Border.all(
                      color: colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    goal,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],

          const SizedBox(height: AppSpacing.xl),

          // Feature 3: Daily Confidence Tasks (Stitch Presence Habits Card)
          Row(
            children: [
              Expanded(
                child: Text(
                  'Daily Confidence Tasks',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Text(
                '${challenges.completedTasksCount}/${challenges.dailyTasks.length}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          HpCard(
            padding: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: AppRadii.card,
              child: Column(
                children: [
                  for (var i = 0; i < challenges.dailyTasks.length; i++) ...[
                    if (i > 0) const Divider(),
                    Builder(
                      builder: (context) {
                        final task = challenges.dailyTasks[i];
                        final isDone = challenges.isTaskCompleted(task.id);
                        return InkWell(
                          onTap: () => challenges.toggleTaskCompleted(task.id),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.lg,
                              vertical: AppSpacing.md,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Icon(
                                    isDone
                                        ? Icons.check_circle
                                        : Icons.radio_button_unchecked,
                                    size: 20,
                                    color: isDone
                                        ? AppColors.success
                                        : colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        task.title,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        task.description,
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  '+${task.points} pts',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: isDone
                                        ? AppColors.success
                                        : colorScheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GrowthHubCard extends StatelessWidget {
  const _GrowthHubCard({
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

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
