import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../profile/presentation/state/profile_controller.dart';
import '../../../profile/presentation/widgets/proportion_guide_banner.dart';
import '../state/fashion_controller.dart';
import '../widgets/garment_styling_card.dart';

/// Feature 3: Personalized Styling Screen covering all 7 garment categories
/// based on the user's saved profile, preferences, comfort, and optional measurements.
class PersonalizedStylingScreen extends StatelessWidget {
  const PersonalizedStylingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final profile = ProfileScope.of(context).profile;
    final fashion = FashionScope.of(context);

    final guides =
        fashion.recommendationService.buildPersonalizedGarmentGuides(profile);
    final proportionGuide = profile.measurements.computeStylingGuide();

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

                Text(
                  'TAILORED TO YOUR PRESENCE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Personalized Styling',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Thoughtful silhouette and fabric suggestions built around your comfort, style preferences, and desired presence.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Saved Profile Context Card
                if (proportionGuide != null)
                  ProportionGuideBanner(guide: proportionGuide)
                else
                  HpCard(
                    backgroundColor: colorScheme.surfaceContainer,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.auto_awesome_outlined,
                              size: 18,
                              color: AppColors.mutedGold,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                'Styled for ${profile.displayName}',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          profile.stylePreferences.isNotEmpty
                              ? 'Using your saved preferences (${profile.stylePreferences.join(', ')}). Optional garment measurements can be added anytime in Personal Profile.'
                              : 'Using your personal comfort preferences. Optional garment measurements can be added anytime in Personal Profile.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        OutlinedButton(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.editProfile),
                          child: const Text('Update Style Preferences'),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: AppSpacing.xl),

                for (var i = 0; i < guides.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  GarmentStylingCard(guide: guides[i]),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
