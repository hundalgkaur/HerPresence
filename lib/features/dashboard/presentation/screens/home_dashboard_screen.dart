import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_bottom_nav_bar.dart';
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
  static const List<String> _tabNames = [
    'Home',
    'Fashion Stylist',
    'Confidence Academy',
    'Daily Challenges',
    'Personal Profile',
  ];

  void _showNextModuleNotice(String featureName) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$featureName will be implemented in the next module.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _handleBottomNavTap(int index) {
    if (index == 0) return;
    _showNextModuleNotice(_tabNames[index]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final modules = DashboardMockData.practiceModules;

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
                              DashboardMockData.greetingTitle,
                              style: theme.textTheme.headlineLarge,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      GestureDetector(
                        onTap: () => _showNextModuleNotice('Personal Profile'),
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
                            child: Image.asset(
                              DashboardMockData.avatarAsset,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(
                                Icons.person_outline,
                                color: colorScheme.primary,
                              ),
                            ),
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
                  onBeginRitual: () =>
                      _showNextModuleNotice('Daily Challenges'),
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
                          onTap: () => _showNextModuleNotice(modules[0].title),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: PracticeGridCard(
                          item: modules[1],
                          onTap: () => _showNextModuleNotice(modules[1].title),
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
                          onTap: () => _showNextModuleNotice(modules[2].title),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: PracticeGridCard(
                          item: modules[3],
                          onTap: () => _showNextModuleNotice(modules[3].title),
                        ),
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
