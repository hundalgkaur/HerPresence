import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_bottom_nav_bar.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../profile/presentation/state/profile_controller.dart';
import '../../domain/dashboard_mock_data.dart';
import '../widgets/daily_challenge_card.dart';
import '../widgets/practice_grid_card.dart';
import '../widgets/presence_score_card.dart';

/// 08 · Home Dashboard — Faithfully implements Stitch `HomeDashboard.html`.
class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  void _handleBottomNavTap(int index) {
    if (index == 0) return;
    if (index == 1) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.fashionStylist);
      return;
    }
    if (index == 2) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.confidenceAcademy);
      return;
    }
    if (index == 3) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.dailyChallenges);
      return;
    }
    if (index == 4) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.profile);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final modules = DashboardMockData.practiceModules;
    final profile = ProfileScope.maybeOf(context)?.profile;
    final greetingTitle =
        profile?.greetingTitle ?? DashboardMockData.greetingTitle;
    final showPhoto = profile?.showOptionalPhoto ?? false;
    final initials = profile?.initials ?? 'HP';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Responsive.constrainBody(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.xl,
              AppSpacing.pageMargin,
              AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Personalized Greeting Header
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DashboardMockData.greetingEyebrow,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colorScheme.secondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              greetingTitle,
                              style: theme.textTheme.headlineLarge,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      GestureDetector(
                        onTap: () => Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.profile),
                        child: Container(
                          width: 48,
                          height: 48,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerLow,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.mutedGold,
                              width: 1,
                            ),
                          ),
                          child: ClipOval(
                            child: showPhoto
                                ? Image.asset(
                                    DashboardMockData.avatarAsset,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            _DashboardMonogram(
                                      initials: initials,
                                    ),
                                  )
                                : _DashboardMonogram(initials: initials),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Presence Score & Streak Card
                const PresenceScoreCard(),

                const SizedBox(height: AppSpacing.xl),

                // Featured: Today's Daily Challenge
                DailyChallengeCard(
                  onBeginRitual: () => Navigator.of(context)
                      .pushReplacementNamed(AppRoutes.dailyChallenges),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Curated 2×2 Quick-Access Practice Grid
                Text(
                  'Your Practice',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: PracticeGridCard(
                          item: modules[0],
                          onTap: () => Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.fashionStylist),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: PracticeGridCard(
                          item: modules[1],
                          onTap: () => Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.confidenceAcademy),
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
                        child: PracticeGridCard(
                          item: modules[2],
                          onTap: () => Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.confidenceAcademy),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: PracticeGridCard(
                          item: modules[3],
                          onTap: () => Navigator.of(context)
                              .pushNamed(AppRoutes.communicationCoach),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.groomingCoach),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colorScheme.outlineVariant,
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.spa_outlined,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Grooming & Beauty Coach',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'Makeup, hairstyles, skincare & daily checklists',
                              style: theme.textTheme.bodyMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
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
                const SizedBox(height: AppSpacing.md),
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.skinColourStudio),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.mutedGold,
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.palette_outlined,
                          size: 18,
                          color: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Skin & Colour Studio',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'Tone guide, virtual try-on, lookbook & skincare',
                              style: theme.textTheme.bodyMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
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
                const SizedBox(height: AppSpacing.md),
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.presenceAcademy),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.mutedGold,
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.auto_awesome_outlined,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Presence Academy',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'Sitting, walking, expressions, voice & occasion coach',
                              style: theme.textTheme.bodyMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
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
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: HpBottomNavBar(
        currentIndex: 0,
        onTap: _handleBottomNavTap,
      ),
    );
  }
}

class _DashboardMonogram extends StatelessWidget {
  const _DashboardMonogram({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      color: colorScheme.surfaceContainer,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: theme.textTheme.labelLarge?.copyWith(
          color: colorScheme.primary,
        ),
      ),
    );
  }
}
