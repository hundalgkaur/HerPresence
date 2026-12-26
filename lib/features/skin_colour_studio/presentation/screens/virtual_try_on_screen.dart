import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../state/skin_colour_controller.dart';
import '../widgets/colour_swatch_tile.dart';
import '../widgets/ethical_guidance_banner.dart';
import '../widgets/studio_category_bar.dart';
import '../widgets/virtual_try_on_preview.dart';

/// Real-Photo-First Virtual Colour Try-On Studio.
/// - Always generates every new colour preview fresh from the original photo
/// - Includes **Reset Original Photo** button to view the untouched original
/// - Supports side-by-side comparison for Clothing, Lipstick (on user's face!),
///   and Jewellery
/// - Independent per-category selections + Save/Favourite confirmation feedback
class VirtualTryOnScreen extends StatefulWidget {
  const VirtualTryOnScreen({super.key});

  @override
  State<VirtualTryOnScreen> createState() => _VirtualTryOnScreenState();
}

class _VirtualTryOnScreenState extends State<VirtualTryOnScreen> {
  bool _requestedInitialContours = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_requestedInitialContours) {
      _requestedInitialContours = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        SkinColourScope.of(context).ensureFaceContoursLoaded();
      });
    }
  }

  Future<void> _handleToggleSave(
    BuildContext context,
    SkinColourController studio,
    StudioColourSwatch swatch,
  ) async {
    final isNowSaved = await studio.toggleSwatchSaved(swatch.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            isNowSaved
                ? 'Saved "${swatch.name}" (${swatch.category.label}) to your Lookbook.'
                : 'Removed "${swatch.name}" from saved colours.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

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
    final hasHandPhoto =
        (studio.photoPathFor(StudioPhotoZone.hand) ?? '').isNotEmpty;
    final hasResettablePhoto = switch (activeCategory) {
      TryOnCategory.clothing =>
        (studio.clothingPreviewPhotoPath ?? '').isNotEmpty,
      TryOnCategory.lipstick ||
      TryOnCategory.blush ||
      TryOnCategory.eyeshadow =>
        (studio.photoPathFor(StudioPhotoZone.face) ?? '').isNotEmpty,
      TryOnCategory.nailPolish => hasHandPhoto,
      TryOnCategory.jewellery => false,
    };

    final supportsSideBySide = activeCategory == TryOnCategory.clothing ||
        activeCategory == TryOnCategory.jewellery ||
        (activeCategory == TryOnCategory.lipstick &&
            studio.faceDetection.hasLiveContours);

    final foundationGuide = studio.analysisResult?.foundationGuidance;

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.pageMargin,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const HpBrandHeader(showBackButton: true),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'REAL PHOTO COLOUR STUDIO',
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
                        'Preview shades against your untouched photographs. Switch colours instantly or reset to your original photo anytime.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                // Full-bleed horizontally scrollable category tabs
                StudioCategoryBar(
                  activeCategory: activeCategory,
                  onSelect: studio.setActiveTryOnCategory,
                ),

                const SizedBox(height: AppSpacing.md),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.pageMargin,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Category-Accurate Visual Preview
                      VirtualTryOnPreview(
                        category: activeCategory,
                        skinShade: studio.selectedShade,
                        clothingSwatch: studio.selectedClothingSwatch,
                        compareClothingSwatch: studio.compareClothingSwatch,
                        lipstickSwatch: studio.selectedLipstickSwatch,
                        compareLipstickSwatch: studio.compareLipstickSwatch,
                        blushSwatch: studio.selectedBlushSwatch,
                        eyeshadowSwatch: studio.selectedEyeshadowSwatch,
                        nailSwatch: studio.selectedNailSwatch,
                        jewellerySwatch: studio.selectedJewellerySwatch,
                        compareJewellerySwatch: studio.compareJewellerySwatch,
                        compareMode: studio.compareModeEnabled,
                        lipstickCompareMode: studio.lipstickCompareModeEnabled,
                        jewelleryCompareMode: studio.jewelleryCompareModeEnabled,
                        showMyHandComparison: studio.showMyHandComparison,
                        showOriginalPhotoOnly: studio.showOriginalPhotoOnly,
                        makeupOpacity:
                            studio.opacityForCategory(activeCategory),
                        faceDetection: studio.faceDetection,
                        facePhotoPath:
                            studio.photoPathFor(StudioPhotoZone.face),
                        clothingPhotoPath: studio.clothingPreviewPhotoPath,
                        handPhotoPath:
                            studio.photoPathFor(StudioPhotoZone.hand),
                        onUploadFacePhotoTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.skinToneScanner),
                      ),

                      // Reset Original Photo Control (Section 8)
                      if (hasResettablePhoto) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton.icon(
                            onPressed: studio.toggleResetOriginalPhoto,
                            icon: Icon(
                              studio.showOriginalPhotoOnly
                                  ? Icons.auto_fix_high_outlined
                                  : Icons.restore_outlined,
                              size: 16,
                            ),
                            label: Text(
                              studio.showOriginalPhotoOnly
                                  ? 'Show Colour Preview'
                                  : 'Reset Original Photo',
                            ),
                          ),
                        ),
                      ],

                      // Adjustable Intensity Slider for Live Makeup Try-On
                      if (isMakeupCategory &&
                          studio.faceDetection.hasLiveContours &&
                          !studio.showOriginalPhotoOnly) ...[
                        const SizedBox(height: AppSpacing.sm),
                        HpCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: Row(
                            children: [
                              Text(
                                'Intensity',
                                style: theme.textTheme.labelMedium,
                              ),
                              Expanded(
                                child: Slider(
                                  value: studio
                                      .opacityForCategory(activeCategory),
                                  min: 0.15,
                                  max: 0.85,
                                  activeColor: colorScheme.primary,
                                  thumbColor: AppColors.mutedGold,
                                  onChanged: (val) =>
                                      studio.setOpacityForCategory(
                                    activeCategory,
                                    val,
                                  ),
                                ),
                              ),
                              Text(
                                '${(studio.opacityForCategory(activeCategory) * 100).round()}%',
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ],

                      // Prompt to add a front-facing photo when live contours unavailable
                      if (isMakeupCategory &&
                          !studio.faceDetection.hasLiveContours) ...[
                        const SizedBox(height: AppSpacing.sm),
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.skinToneScanner),
                          icon: const Icon(
                            Icons.photo_camera_outlined,
                            size: 16,
                          ),
                          label: Text(
                            studio.photoPathFor(StudioPhotoZone.face) == null
                                ? 'Upload Face Photo for Live Try-On'
                                : 'Upload a Clearer Daylight Face Photo',
                          ),
                        ),
                      ],

                      // Optional Hand Photo Side-by-Side Toggle
                      if (activeCategory == TryOnCategory.nailPolish &&
                          hasHandPhoto) ...[
                        const SizedBox(height: AppSpacing.md),
                        HpCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Compare Alongside My Hand Photo',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                              ),
                            ),
                            subtitle: Text(
                              'View your untouched hand photo next to the studio manicure sample',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                              ),
                            ),
                            value: studio.showMyHandComparison,
                            onChanged: studio.setShowMyHandComparison,
                          ),
                        ),
                      ],

                      // Side-by-Side Comparison Toggle (Clothing, Lipstick, Jewellery)
                      if (supportsSideBySide) ...[
                        const SizedBox(height: AppSpacing.md),
                        HpCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              switch (activeCategory) {
                                TryOnCategory.clothing =>
                                  'Compare Two Clothing Colours Side-by-Side',
                                TryOnCategory.lipstick =>
                                  'Compare Two Lipstick Shades Side-by-Side',
                                _ =>
                                  'Compare Two Jewellery Styles Side-by-Side',
                              },
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                              ),
                            ),
                            subtitle: Text(
                              switch (activeCategory) {
                                TryOnCategory.clothing => studio
                                        .compareModeEnabled
                                    ? 'Comparing ${studio.selectedClothingSwatch.name} vs ${studio.compareClothingSwatch.name}'
                                    : 'Compare Option A and Option B on your same photo',
                                TryOnCategory.lipstick => studio
                                        .lipstickCompareModeEnabled
                                    ? 'Comparing ${studio.selectedLipstickSwatch.name} vs ${studio.compareLipstickSwatch.name}'
                                    : 'Compare two lipstick shades on your face photo',
                                _ => studio.jewelleryCompareModeEnabled
                                    ? 'Comparing ${studio.selectedJewellerySwatch.name} vs ${studio.compareJewellerySwatch.name}'
                                    : 'Compare two jewellery finishes side-by-side',
                              },
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                              ),
                            ),
                            value: switch (activeCategory) {
                              TryOnCategory.clothing =>
                                studio.compareModeEnabled,
                              TryOnCategory.lipstick =>
                                studio.lipstickCompareModeEnabled,
                              _ => studio.jewelleryCompareModeEnabled,
                            },
                            onChanged: switch (activeCategory) {
                              TryOnCategory.clothing => studio.setCompareMode,
                              TryOnCategory.lipstick =>
                                studio.setLipstickCompareMode,
                              _ => studio.setJewelleryCompareMode,
                            },
                          ),
                        ),
                      ],

                      const SizedBox(height: AppSpacing.md),

                      // Active Selected Shade Card + Save Heart
                      HpCard(
                        backgroundColor: colorScheme.surfaceContainer,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: activeSwatch.color,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.mutedGold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: Text(
                                    '${activeSwatch.name} · ${activeSwatch.finish}',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () => _handleToggleSave(
                                    context,
                                    studio,
                                    activeSwatch,
                                  ),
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
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              activeSwatch.note,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),

                      if (isMakeupCategory && foundationGuide != null) ...[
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

                      // Independent Swatches List
                      for (final swatch in swatches) ...[
                        Builder(
                          builder: (context) {
                            final isClothingCompare =
                                activeCategory == TryOnCategory.clothing &&
                                    studio.compareModeEnabled;
                            final isLipstickCompare =
                                activeCategory == TryOnCategory.lipstick &&
                                    studio.lipstickCompareModeEnabled &&
                                    studio.faceDetection.hasLiveContours;
                            final isJewelCompare =
                                activeCategory == TryOnCategory.jewellery &&
                                    studio.jewelleryCompareModeEnabled;
                            final isComparing = isClothingCompare ||
                                isLipstickCompare ||
                                isJewelCompare;

                            final compareId = isClothingCompare
                                ? studio.compareClothingSwatch.id
                                : (isLipstickCompare
                                    ? studio.compareLipstickSwatch.id
                                    : studio.compareJewellerySwatch.id);

                            String? badge;
                            if (isComparing) {
                              if (swatch.id == activeSwatch.id) {
                                badge = 'A';
                              } else if (swatch.id == compareId) {
                                badge = 'B';
                              }
                            }

                            return Column(
                              children: [
                                ColourSwatchTile(
                                  swatch: swatch,
                                  isSelected: activeSwatch.id == swatch.id,
                                  isSaved: studio.isSwatchSaved(swatch.id),
                                  badgeText: badge,
                                  onTap: () => studio.selectSwatch(swatch),
                                  onToggleSave: () => _handleToggleSave(
                                    context,
                                    studio,
                                    swatch,
                                  ),
                                ),
                                if (isComparing &&
                                    swatch.id != activeSwatch.id)
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () => studio.selectSwatch(
                                        swatch,
                                        asCompare: true,
                                      ),
                                      child: Text(
                                        swatch.id == compareId
                                            ? 'Selected as Option B'
                                            : 'Set as Option B',
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],

                      const SizedBox(height: AppSpacing.md),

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
                                  'Saved current colour combination to your Lookbook.',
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
