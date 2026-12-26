import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';

/// Tidy hairline-divided Preferences card matching Stitch `PersonalProfile.html`.
class ProfilePreferencesList extends StatelessWidget {
  const ProfilePreferencesList({
    super.key,
    required this.onPersonalInfoTap,
    required this.onWardrobePreferencesTap,
    required this.onCoachingGoalsTap,
    required this.onPrivacyTap,
    required this.onNotificationsTap,
    required this.onSignOutTap,
  });

  final VoidCallback onPersonalInfoTap;
  final VoidCallback onWardrobePreferencesTap;
  final VoidCallback onCoachingGoalsTap;
  final VoidCallback onPrivacyTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onSignOutTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Preferences',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        HpCard(
          padding: EdgeInsets.zero,
          child: ClipRRect(
            borderRadius: AppRadii.card,
            child: Column(
              children: [
                _PreferenceTile(
                  icon: Icons.person_outline,
                  label: 'Personal Info & Measurements',
                  onTap: onPersonalInfoTap,
                ),
                const Divider(),
                _PreferenceTile(
                  icon: Icons.checkroom_outlined,
                  label: 'Wardrobe Preferences',
                  onTap: onWardrobePreferencesTap,
                ),
                const Divider(),
                _PreferenceTile(
                  icon: Icons.flag_outlined,
                  label: 'Coaching Goals',
                  onTap: onCoachingGoalsTap,
                ),
                const Divider(),
                _PreferenceTile(
                  icon: Icons.notifications_outlined,
                  label: 'Notifications',
                  onTap: onNotificationsTap,
                ),
                const Divider(),
                _PreferenceTile(
                  icon: Icons.shield_outlined,
                  label: 'Privacy',
                  onTap: onPrivacyTap,
                ),
                const Divider(),
                _PreferenceTile(
                  icon: Icons.logout,
                  label: 'Sign Out',
                  iconColor: colorScheme.primary,
                  labelStyle: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.primary,
                  ),
                  showChevron: false,
                  onTap: onSignOutTap,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.labelStyle,
    this.showChevron = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final TextStyle? labelStyle;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md + 2,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: iconColor ?? colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: labelStyle ??
                      theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                ),
              ),
              if (showChevron)
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: colorScheme.onSurfaceVariant,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
