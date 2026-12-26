import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/services/skin_colour_analysis_service.dart';
import '../state/skin_colour_controller.dart';
import '../widgets/ethical_guidance_banner.dart';

/// Features 3 & 6: Personal Colour Profile Report & Personal Colour Lookbook.
/// Displays approximate skin shade, undertone, suggested clothing/makeup/nail/
/// jewellery palettes, saved favourite colours, and saved lookbook combinations.
class PersonalColourProfileScreen extends StatelessWidget {
  const PersonalColourProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);

    final report = studio.analysisResult ??
        studio.analysisService.buildAnalysis(
          selectedShade: studio.selectedShade,
          selectedUndertone: studio.selectedUndertone,
          capturedPhotos: studio.photoPaths,
        );

    final suggestedClothing = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.clothing,
      undertone: report.undertone,
    );
    final suggestedLips = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.lipstick,
      undertone: report.undertone,
    );
    final suggestedNails = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.nailPolish,
      undertone: report.undertone,
    );
    final suggestedJewellery = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.jewellery,
      undertone: report.undertone,
    );

    final savedClothing =
        studio.savedSwatchesForCategory(TryOnCategory.clothing);
    final savedLipsticks =
        studio.savedSwatchesForCategory(TryOnCategory.lipstick);
    final savedNails =
        studio.savedSwatchesForCategory(TryOnCategory.nailPolish);
    final savedJewellery =
        studio.savedSwatchesForCategory(TryOnCategory.jewellery);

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
                  'PERSONAL COLOUR REPORT & LOOKBOOK',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Your Colour Profile',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'A calm reference of colours that complement your natural depth and undertone, alongside your saved lookbook favourites.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Personal Colour Report Card
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: report.approximateShade.previewColor,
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
                                  '${report.approximateShade.label} · ${report.undertone.label} Undertone',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  report.seasonStyleFamily,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        report.paletteSummary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Foundation & Base Note',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        report.foundationGuidance,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Suggested Palette Sections
                _PaletteSectionCard(
                  title: 'Suggested Clothing Colours',
                  swatches: suggestedClothing,
                  studio: studio,
                ),
                const SizedBox(height: AppSpacing.md),
                _PaletteSectionCard(
                  title: 'Suggested Lipstick & Makeup Shades',
                  swatches: suggestedLips,
                  studio: studio,
                ),
                const SizedBox(height: AppSpacing.md),
                _PaletteSectionCard(
                  title: 'Suggested Nail Polish Shades',
                  swatches: suggestedNails,
                  studio: studio,
                ),
                const SizedBox(height: AppSpacing.md),
                _PaletteSectionCard(
                  title: 'Suggested Jewellery Metals & Pearls',
                  swatches: suggestedJewellery,
                  studio: studio,
                ),

                const SizedBox(height: AppSpacing.xl),

                // Feature 6: Personal Colour Lookbook
                Text(
                  'Personal Colour Lookbook',
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Your saved favourite clothing, lipstick, nail polish, jewellery swatches, and curated colour combinations.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),

                _SavedSwatchGroup(
                  title: 'Saved Clothing Colours',
                  swatches: savedClothing,
                  onRemove: (id) => studio.toggleSwatchSaved(id),
                ),
                const SizedBox(height: AppSpacing.sm),
                _SavedSwatchGroup(
                  title: 'Saved Lipstick Shades',
                  swatches: savedLipsticks,
                  onRemove: (id) => studio.toggleSwatchSaved(id),
                ),
                const SizedBox(height: AppSpacing.sm),
                _SavedSwatchGroup(
                  title: 'Saved Nail Polish Shades',
                  swatches: savedNails,
                  onRemove: (id) => studio.toggleSwatchSaved(id),
                ),
                const SizedBox(height: AppSpacing.sm),
                _SavedSwatchGroup(
                  title: 'Saved Jewellery Finishes',
                  swatches: savedJewellery,
                  onRemove: (id) => studio.toggleSwatchSaved(id),
                ),

                const SizedBox(height: AppSpacing.lg),

                Text(
                  'Saved Colour Combinations',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                if (studio.savedCombinations.isEmpty)
                  HpCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'No saved colour combinations yet',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Open Virtual Colour Try-On Studio to pair clothing, lipstick, nail polish, and jewellery, then tap Save Full Colour Combination.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.virtualTryOn),
                          icon: const Icon(Icons.palette_outlined, size: 16),
                          label: const Text('Open Virtual Try-On'),
                        ),
                      ],
                    ),
                  )
                else
                  for (final combo in studio.savedCombinations) ...[
                    _SavedCombinationCard(
                      combo: combo,
                      studio: studio,
                      onDelete: () => studio.removeSavedCombination(combo.id),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],

                const SizedBox(height: AppSpacing.lg),

                const EthicalGuidanceBanner(
                  title: 'Inspiration, Not Rules',
                  body: SkinColourAnalysisService.ethicalPrinciplesNote,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PaletteSectionCard extends StatelessWidget {
  const _PaletteSectionCard({
    required this.title,
    required this.swatches,
    required this.studio,
  });

  final String title;
  final List<StudioColourSwatch> swatches;
  final SkinColourController studio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: swatches.map((swatch) {
              final saved = studio.isSwatchSaved(swatch.id);
              return InputChip(
                avatar: CircleAvatar(backgroundColor: swatch.color, radius: 10),
                label: Text(swatch.name),
                selected: saved,
                selectedColor: colorScheme.surfaceContainer,
                onPressed: () => studio.toggleSwatchSaved(swatch.id),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Tap any swatch to save or remove from your Lookbook.',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedSwatchGroup extends StatelessWidget {
  const _SavedSwatchGroup({
    required this.title,
    required this.swatches,
    required this.onRemove,
  });

  final String title;
  final List<StudioColourSwatch> swatches;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          if (swatches.isEmpty)
            Text(
              'None saved yet — tap any swatch above or in Virtual Try-On.',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
            )
          else
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: swatches.map((s) {
                return Chip(
                  avatar: CircleAvatar(backgroundColor: s.color, radius: 9),
                  label: Text(s.name),
                  onDeleted: () => onRemove(s.id),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class _SavedCombinationCard extends StatelessWidget {
  const _SavedCombinationCard({
    required this.combo,
    required this.studio,
    required this.onDelete,
  });

  final SavedColourCombination combo;
  final SkinColourController studio;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cloth = studio.swatchById(combo.clothingSwatchId);
    final lip = studio.swatchById(combo.lipstickSwatchId);
    final nail = studio.swatchById(combo.nailSwatchId);
    final jewel = studio.swatchById(combo.jewellerySwatchId);

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(combo.title, style: theme.textTheme.titleMedium),
              ),
              IconButton(
                tooltip: 'Remove combination',
                icon: const Icon(Icons.delete_outline, size: 18),
                onPressed: onDelete,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              for (final item in [
                ('Clothing', cloth),
                ('Lip', lip),
                ('Nail', nail),
                ('Jewellery', jewel),
              ])
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: item.$2.color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.$1,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        item.$2.name,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
