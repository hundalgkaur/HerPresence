import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../state/skin_colour_controller.dart';
import '../widgets/colour_swatch_tile.dart';
import '../widgets/ethical_guidance_banner.dart';
import '../widgets/virtual_try_on_preview.dart';

/// Feature 2: Virtual Colour Try-On Studio.
/// Supports Clothing, Makeup (Lipstick, Blush, Eyeshadow + Foundation Guidance),
/// Nail Polish, and Jewellery try-on with side-by-side comparison and saving.
class VirtualTryOnScreen extends StatelessWidget {
  const VirtualTryOnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final activeCategory = studio.activeTryOnCategory;
    final swatches = studio.swatchesForCategory(activeCategory);
    final activeSwatch = studio.activeSwatchForCategory(activeCategory);
    final isMakeupCategory = activeCategory == TryOnCategory.lipstick ||
        activeCategory == TryOnCategory.blush ||
        activeCategory == TryOnCategory.eyeshadow;

    final foundationGuide = studio.analysisResult?.foundationGuidance ??
        studio.analysisService
            .buildAnalysis(
              selectedShade: studio.selectedShade,
              selectedUndertone: studio.selectedUndertone,
              capturedPhotos: studio.photoPaths,
            )
            .foundationGuidance;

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
                  'INTERACTIVE COLOUR EXPERIMENTATION',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Virtual Colour Try-On Studio',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Explore clothing drapes, makeup accents, nail lacquers, and jewellery metals with localized colour overlays.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Category Selector Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: TryOnCategory.values.map((category) {
                      final selected = category == activeCategory;
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        child: ChoiceChip(
                          label: Text(category.label),
                          selected: selected,
                          onSelected: (_) =>
                              studio.setActiveTryOnCategory(category),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                // Region-Targeted Virtual Preview
                VirtualTryOnPreview(
                  category: activeCategory,
                  skinShade: studio.selectedShade,
                  clothingSwatch: studio.selectedClothingSwatch,
                  compareClothingSwatch: studio.compareClothingSwatch,
                  lipstickSwatch: studio.selectedLipstickSwatch,
                  blushSwatch: studio.selectedBlushSwatch,
                  eyeshadowSwatch: studio.selectedEyeshadowSwatch,
                  nailSwatch: studio.selectedNailSwatch,
                  jewellerySwatch: studio.selectedJewellerySwatch,
                  compareMode: studio.compareModeEnabled,
                  facePhotoPath: studio.photoPathFor(StudioPhotoZone.face),
                  handPhotoPath: studio.photoPathFor(StudioPhotoZone.hand),
                ),

                const SizedBox(height: AppSpacing.md),

                // Side-by-side comparison toggle for Clothing drapes
                if (activeCategory == TryOnCategory.clothing)
                  HpCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Compare Two Clothing Colours Side-by-Side',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Text(
                        studio.compareModeEnabled
                            ? 'Comparing ${studio.selectedClothingSwatch.name} vs ${studio.compareClothingSwatch.name}'
                            : 'Toggle on to compare Option A and Option B together',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                        ),
                      ),
                      value: studio.compareModeEnabled,
                      onChanged: studio.setCompareMode,
                    ),
                  ),

                const SizedBox(height: AppSpacing.md),

                // Selected Swatch Styling Note
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${activeSwatch.name} · ${activeSwatch.finish}',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () =>
                                studio.toggleSwatchSaved(activeSwatch.id),
                            icon: Icon(
                              studio.isSwatchSaved(activeSwatch.id)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 16,
                            ),
                            label: Text(
                              studio.isSwatchSaved(activeSwatch.id)
                                  ? 'Saved'
                                  : 'Save',
                            ),
                          ),
                        ],
                      ),
                      Text(
                        activeSwatch.note,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                // Foundation Shade Guidance for Makeup Categories
                if (isMakeupCategory) ...[
                  const SizedBox(height: AppSpacing.md),
                  EthicalGuidanceBanner(
                    title: 'Foundation Shade Guidance',
                    body: foundationGuide,
                    icon: Icons.face_retouching_natural_outlined,
                  ),
                ],

                const SizedBox(height: AppSpacing.lg),

                Text(
                  'Select ${activeCategory.label} Swatch',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),

                // Swatches list
                for (final swatch in swatches) ...[
                  ColourSwatchTile(
                    swatch: swatch,
                    isSelected: activeSwatch.id == swatch.id,
                    isSaved: studio.isSwatchSaved(swatch.id),
                    badgeText: (activeCategory == TryOnCategory.clothing &&
                            studio.compareModeEnabled)
                        ? (swatch.id == studio.selectedClothingSwatch.id
                            ? 'A'
                            : (swatch.id == studio.compareClothingSwatch.id
                                ? 'B'
                                : null))
                        : null,
                    onTap: () => studio.selectSwatch(swatch),
                    onToggleSave: () => studio.toggleSwatchSaved(swatch.id),
                  ),
                  if (activeCategory == TryOnCategory.clothing &&
                      studio.compareModeEnabled &&
                      swatch.id != studio.selectedClothingSwatch.id)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () =>
                            studio.selectSwatch(swatch, asCompare: true),
                        child: Text(
                          swatch.id == studio.compareClothingSwatch.id
                              ? 'Selected as Option B'
                              : 'Set as Option B',
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.sm),
                ],

                const SizedBox(height: AppSpacing.md),

                const EthicalGuidanceBanner(
                  title: 'Virtual Try-On Prototype Disclosure',
                  body:
                      'This studio provides localized region previews and colour comparison without altering your whole photograph. Precision AR facial landmark segmentation (exact lip, eyelid, and nail contours) requires future computer-vision / backend integration.',
                  icon: Icons.info_outline,
                ),

                const SizedBox(height: AppSpacing.lg),

                HpPrimaryButton(
                  label: 'Save Full Colour Combination',
                  leadingIcon: Icons.bookmark_add_outlined,
                  onPressed: () async {
                    await studio.saveCurrentCombination();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Saved current clothing, lip, nail & jewellery combination to your Lookbook.',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context)
                      .pushNamed(AppRoutes.personalColourProfile),
                  icon: const Icon(Icons.bookmarks_outlined, size: 18),
                  label: const Text('View Personal Colour Lookbook'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
