import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/services/skin_colour_analysis_service.dart';
import '../state/skin_colour_controller.dart';
import '../widgets/ethical_guidance_banner.dart';

/// Hub dashboard for Module 8: Skin & Colour Studio.
/// Connects Skin Tone Scanner, Virtual Colour Try-On, Personal Colour Report
/// & Lookbook, Face & Hand Skincare Education, and Skincare Routine Builder.
class SkinColourStudioScreen extends StatelessWidget {
  const SkinColourStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final analysis = studio.analysisResult;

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
                const SizedBox(height: AppSpacing.lg),

                Text(
                  'INCLUSIVE COLOUR & CARE ATELIER',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Skin & Colour Studio',
                  style: theme.textTheme.displayLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Discover shades that harmonize with your natural tone, experiment with clothing, makeup, nails, and jewellery, and build calm daily skincare rituals.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                const EthicalGuidanceBanner(
                  title: 'Celebrating Every Natural Skin Tone',
                  body: SkinColourAnalysisService.ethicalPrinciplesNote,
                ),

                const SizedBox(height: AppSpacing.xl),

                // Active Personal Colour Summary Card
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: (analysis?.approximateShade ??
                                      studio.selectedShade)
                                  .previewColor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.mutedGold,
                                width: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  analysis != null
                                      ? '${analysis.approximateShade.label} · ${analysis.undertone.label} Undertone'
                                      : 'Personal Colour Profile',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  analysis != null
                                      ? analysis.seasonStyleFamily
                                      : 'Run optional scanner or choose your shade manually',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: HpPrimaryButton(
                              label: analysis != null
                                  ? 'View Colour Report'
                                  : 'Open Skin Tone Scanner',
                              onPressed: () => Navigator.of(context).pushNamed(
                                analysis != null
                                    ? AppRoutes.personalColourProfile
                                    : AppRoutes.skinToneScanner,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                Text(
                  'Studio Features',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),

                _StudioNavCard(
                  icon: Icons.camera_alt_outlined,
                  title: 'Skin Tone Scanner',
                  subtitle:
                      'Optional face, neck & hand photos in natural light + undertone analysis',
                  meta: studio.photoPaths.isEmpty
                      ? 'Photo optional'
                      : '${studio.photoPaths.length} local photo(s) added',
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.skinToneScanner),
                ),
                const SizedBox(height: AppSpacing.md),

                _StudioNavCard(
                  icon: Icons.palette_outlined,
                  title: 'Virtual Colour Try-On Studio',
                  subtitle:
                      'Experiment with clothing, lipstick, blush, eyeshadow, nails & jewellery',
                  meta: 'Compare colours side by side',
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.virtualTryOn),
                ),
                const SizedBox(height: AppSpacing.md),

                _StudioNavCard(
                  icon: Icons.bookmarks_outlined,
                  title: 'Personal Colour Profile & Lookbook',
                  subtitle:
                      'Your personalized colour report, favourite swatches & saved combinations',
                  meta:
                      '${studio.savedSwatchIds.length} swatches · ${studio.savedCombinations.length} combinations',
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.personalColourProfile),
                ),
                const SizedBox(height: AppSpacing.md),

                _StudioNavCard(
                  icon: Icons.spa_outlined,
                  title: 'Face & Hand Skincare Education',
                  subtitle:
                      'Hand care, dark circles, mouth-area care, hydration & screen self-care',
                  meta: '${studio.skincareTopics.length} gentle guides',
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.skincareEducation),
                ),
                const SizedBox(height: AppSpacing.md),

                _StudioNavCard(
                  icon: Icons.checklist_outlined,
                  title: 'Skincare Routine Builder',
                  subtitle:
                      'Morning, evening, hand-care & weekly self-care checklists',
                  meta:
                      '${studio.totalCompletedRoutineSteps}/${studio.totalRoutineSteps} completed',
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.skincareRoutineBuilder),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StudioNavCard extends StatelessWidget {
  const _StudioNavCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String meta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.mutedGold, width: 1),
            ),
            child: Icon(icon, size: 20, color: colorScheme.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(subtitle, style: theme.textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  meta,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Icon(
            Icons.chevron_right_rounded,
            color: colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
