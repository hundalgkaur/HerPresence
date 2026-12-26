import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/user_profile.dart';
import 'proportion_guide_banner.dart';

/// Profile summary card displaying saved personal overview, style preferences,
/// development goals, and optional styling proportion guidance while protecting privacy.
class ProfileSummaryCard extends StatelessWidget {
  const ProfileSummaryCard({
    super.key,
    required this.profile,
    required this.onEditPressed,
  });

  final UserProfile profile;
  final VoidCallback onEditPressed;

  String _formatOptionalMeasurement(double? value) {
    if (value == null) return UserProfile.notProvidedLabel;
    final isWhole = value == value.roundToDouble();
    return isWhole ? value.toInt().toString() : value.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final proportionGuide = profile.measurements.computeStylingGuide();
    final unit = profile.measurementUnit.shortLabel;
    final hasMeasurements = profile.measurements.hasAny;

    final String measurementsDisplay;
    if (!hasMeasurements) {
      measurementsDisplay = UserProfile.notProvidedLabel;
    } else if (profile.showPrivateMetricsOnSummary) {
      measurementsDisplay =
          'S ${_formatOptionalMeasurement(profile.measurements.shoulder)} · '
          'B ${_formatOptionalMeasurement(profile.measurements.bust)} · '
          'W ${_formatOptionalMeasurement(profile.measurements.waist)} · '
          'H ${_formatOptionalMeasurement(profile.measurements.hips)} $unit';
    } else {
      measurementsDisplay = 'Hidden · Stored locally';
    }

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Style & Posture Profile',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Icon(
                Icons.auto_awesome_outlined,
                size: 18,
                color: colorScheme.secondary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(),
          const SizedBox(height: AppSpacing.md),

          // Account & personal details
          _ProfileDetailRow(
            label: 'Email',
            value: profile.formattedEmail,
          ),
          const SizedBox(height: AppSpacing.sm),
          _ProfileDetailRow(
            label: 'Location',
            value: profile.formattedLocation,
          ),
          const SizedBox(height: AppSpacing.sm),
          _ProfileDetailRow(
            label: 'Language',
            value: profile.preferredLanguage,
          ),
          const SizedBox(height: AppSpacing.sm),
          _ProfileDetailRow(
            label: 'Height',
            value: profile.formattedHeight,
          ),
          const SizedBox(height: AppSpacing.sm),
          _ProfileDetailRow(
            label: hasMeasurements && profile.showPrivateMetricsOnSummary
                ? 'Body Measurements ($unit)'
                : 'Body Measurements',
            value: measurementsDisplay,
          ),

          // Optional private metrics when explicitly revealed on summary
          if (profile.showPrivateMetricsOnSummary) ...[
            const SizedBox(height: AppSpacing.sm),
            _ProfileDetailRow(
              label: 'Age',
              value: profile.formattedAge,
            ),
            const SizedBox(height: AppSpacing.sm),
            _ProfileDetailRow(
              label: 'Weight (optional)',
              value: profile.formattedWeight,
            ),
          ] else if (profile.weightKg != null || profile.age != null) ...[
            const SizedBox(height: AppSpacing.sm),
            const _ProfileDetailRow(
              label: 'Private Metrics',
              value: 'Hidden · Stored locally',
            ),
          ],

          if (proportionGuide != null) ...[
            const SizedBox(height: AppSpacing.md),
            ProportionGuideBanner(guide: proportionGuide),
          ],

          // Selected Style Preferences
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Style Preferences',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (profile.stylePreferences.isEmpty)
            Text(
              'No style preferences selected yet.',
              style: theme.textTheme.bodyMedium,
            )
          else
            Wrap(
              spacing: AppSpacing.xs + 2,
              runSpacing: AppSpacing.xs + 2,
              children: profile.stylePreferences
                  .map((style) => _SummaryTag(label: style))
                  .toList(),
            ),

          // Selected Personal Development Goals
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Personal Development Goals',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (profile.developmentGoals.isEmpty)
            Text(
              'No development goals selected yet.',
              style: theme.textTheme.bodyMedium,
            )
          else
            Wrap(
              spacing: AppSpacing.xs + 2,
              runSpacing: AppSpacing.xs + 2,
              children: profile.developmentGoals
                  .map(
                    (goal) => _SummaryTag(
                      label: goal,
                      isAccent: true,
                    ),
                  )
                  .toList(),
            ),

          const SizedBox(height: AppSpacing.lg),
          OutlinedButton.icon(
            onPressed: onEditPressed,
            icon: const Icon(Icons.edit_outlined, size: 16),
            label: const Text('Edit Profile & Preferences'),
          ),
        ],
      ),
    );
  }
}

class _ProfileDetailRow extends StatelessWidget {
  const _ProfileDetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

class _SummaryTag extends StatelessWidget {
  const _SummaryTag({
    required this.label,
    this.isAccent = false,
  });

  final String label;
  final bool isAccent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: isAccent
            ? colorScheme.surfaceContainer
            : colorScheme.surfaceContainerLowest,
        borderRadius: AppRadii.pill,
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: isAccent ? colorScheme.primary : colorScheme.onSurface,
        ),
      ),
    );
  }
}
