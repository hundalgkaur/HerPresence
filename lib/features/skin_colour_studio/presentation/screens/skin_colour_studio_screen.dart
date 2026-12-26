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

/// Hub dashboard for Skin & Colour Studio.
/// Shows a clean empty state when no skin analysis has been performed yet
/// (never auto-selecting a default skin tone!).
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
                  'PERSONAL COLOUR & REAL PHOTO STUDIO',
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
                  'Analyse your natural skin tone from your own photographs or select manually, then try recommended colours without altering your complexion.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                const EthicalGuidanceBanner(
                  title: 'Your Original Photo Stays Natural',
                  body: SkinColourAnalysisService.ethicalPrinciplesNote,
                ),

                const SizedBox(height: AppSpacing.xl),

                // Active Personal Colour Profile Card OR Clean Empty State
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: analysis != null
                                  ? analysis.approximateShade.previewColor
                                  : colorScheme.surfaceContainerLowest,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.mutedGold,
                                width: 1.5,
                              ),
                            ),
                            child: analysis == null
                                ? Icon(
                                    Icons.palette_outlined,
                                    size: 20,
                                    color: colorScheme.primary,
                                  )
                                : null,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  analysis != null
                                      ? '${analysis.approximateShade.label} · ${analysis.undertone.label} Undertone'
                                      : 'No Skin Analysis Yet',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  analysis != null
                                      ? '${analysis.seasonStyleFamily} · ${analysis.confidence.label}'
                                      : 'Upload optional photographs or select your skin tone manually to begin.',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      HpPrimaryButton(
                        label: analysis != null
                            ? 'View Personal Colour Profile'
                            : 'Start Personal Colour Analysis',
                        onPressed: () => Navigator.of(context).pushNamed(
                          analysis != null
                              ? AppRoutes.personalColourProfile
                              : AppRoutes.skinToneScanner,
                        ),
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
                  title: 'Personal Colour Analysis',
                  subtitle:
                      'Option A: Upload Face, Hand & Neck photos · Option B: Manual skin tone selection',
                  meta: studio.photoPaths.isEmpty
                      ? 'Not yet started'
                      : '${studio.photoPaths.length} photo(s) uploaded',
                  onTap: () => Navigator.of(context)
                      .pushNamed(AppRoutes.skinToneScanner),
                ),
                const SizedBox(height: AppSpacing.md),

                _StudioNavCard(
                  icon: Icons.palette_outlined,
                  title: 'Virtual Colour Try-On Studio',
                  subtitle:
                      'Try clothing drapes, lipstick, blush, eyeshadow, nails & jewellery on your photos',
                  meta: 'Compare side-by-side & reset anytime',
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.virtualTryOn),
                ),
                const SizedBox(height: AppSpacing.md),

                _StudioNavCard(
                  icon: Icons.bookmarks_outlined,
                  title: 'Personal Colour Profile & Lookbook',
                  subtitle:
                      'Regional Face/Hand/Neck analysis, complementary colours & saved favourites',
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
