import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_bottom_nav_bar.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/profile_controller.dart';
import '../widgets/profile_preferences_list.dart';
import '../widgets/profile_stats_row.dart';
import '../widgets/profile_summary_card.dart';

/// 09 · Personal Profile — Profile Summary screen faithfully implementing
/// Stitch `PersonalProfile.html` with local editing & privacy controls.
class PersonalProfileScreen extends StatelessWidget {
  const PersonalProfileScreen({super.key});

  void _openEditProfile(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.editProfile);
  }

  void _showModuleNotice(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label will be implemented in an upcoming module.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _showPrivacySheet(BuildContext context) {
    final controller = ProfileScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl)),
      ),
      builder: (sheetContext) {
        return AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            final profile = controller.profile;
            final theme = Theme.of(context);
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Privacy & Local Data',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'All personal information, optional measurements, and preferences stay strictly local on your device.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Show profile photograph (optional)',
                        style: theme.textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        'Turn off to display your initials monogram instead.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      value: profile.showOptionalPhoto,
                      onChanged: controller.setOptionalPhotoVisible,
                    ),
                    const Divider(),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Show private metrics on summary',
                        style: theme.textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        'Controls visibility of age, optional weight, and measurements.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      value: profile.showPrivateMetricsOnSummary,
                      onChanged: controller.setPrivateMetricsVisibleOnSummary,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _handleBottomNavTap(BuildContext context, int index) {
    if (index == 4) return;
    if (index == 0) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
      return;
    }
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
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final profile = ProfileScope.of(context).profile;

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
                // Editorial Profile Header
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerLow,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.mutedGold,
                            width: 1,
                          ),
                        ),
                        child: ClipOval(
                          child: profile.showOptionalPhoto
                              ? Image.asset(
                                  AppAssets.avatarElena,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      _MonogramAvatar(
                                    initials: profile.initials,
                                  ),
                                )
                              : _MonogramAvatar(initials: profile.initials),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        profile.displayName,
                        style: theme.textTheme.headlineLarge,
                        textAlign: TextAlign.center,
                      ),
                      if (profile.email.trim().isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          profile.email.trim(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.primary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        (profile.location != null &&
                                profile.location!.trim().isNotEmpty)
                            ? '${profile.location!.trim()} · Member since ${profile.memberSince}'
                            : 'Member since ${profile.memberSince}',
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Presence Streak & Milestone Stats
                ProfileStatsRow(profile: profile),

                const SizedBox(height: AppSpacing.xl),

                // Style & Posture Profile Summary Card
                ProfileSummaryCard(
                  profile: profile,
                  onEditPressed: () => _openEditProfile(context),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Saved Looks & Saved Lessons Shortcuts
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _ShortcutCard(
                          title: 'Saved Looks',
                          subtitle: '${profile.savedLooksCount} curated',
                          icon: Icons.bookmark_outline,
                          iconColor: colorScheme.primary,
                          onTap: () => Navigator.of(context)
                              .pushNamed(AppRoutes.savedOutfits),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _ShortcutCard(
                          title: 'Saved Lessons',
                          subtitle: '${profile.savedLessonsCount} practices',
                          icon: Icons.auto_stories_outlined,
                          iconColor: colorScheme.secondary,
                          onTap: () =>
                              _showModuleNotice(context, 'Saved Lessons'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Preferences List
                ProfilePreferencesList(
                  onPersonalInfoTap: () => _openEditProfile(context),
                  onWardrobePreferencesTap: () => _openEditProfile(context),
                  onCoachingGoalsTap: () => _openEditProfile(context),
                  onPrivacyTap: () => _showPrivacySheet(context),
                  onNotificationsTap: () =>
                      _showModuleNotice(context, 'Notifications'),
                  onSignOutTap: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.login,
                      (_) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: HpBottomNavBar(
        currentIndex: 4,
        onTap: (index) => _handleBottomNavTap(context, index),
      ),
    );
  }
}

class _MonogramAvatar extends StatelessWidget {
  const _MonogramAvatar({required this.initials});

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
        style: theme.textTheme.headlineMedium?.copyWith(
          color: colorScheme.primary,
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Icon(icon, size: 20, color: iconColor),
        ],
      ),
    );
  }
}
