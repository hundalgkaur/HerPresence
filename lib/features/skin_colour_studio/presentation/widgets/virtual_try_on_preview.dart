import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/services/face_try_on_engine.dart';
import 'face_makeup_painter.dart';

/// Real-Photo-First Colour Try-On Preview widget.
///
/// Strict integrity rules:
/// - Original user photographs are NEVER brightened, smoothed, filtered, or distorted.
/// - Every shade switch renders fresh from the untouched original image.
/// - Supports one-tap **Reset Original Photo** to view the raw unmodified photo.
/// - **Lipstick, Blush, Eyeshadow:** Real on-device ML Kit facial contour
///   blending on the user's face photo (with side-by-side Lipstick comparison!).
/// - **Clothing Colour Draping:** Uses the user's Neck & Upper-Body photo (or
///   Face photo) untouched above a realistic pleated silk drape (labelled
///   clearly as a Fabric Drape Sample Preview — never faking live garment segmentation).
/// - **Nail Polish:** Displays studio manicure photography alongside the user's
///   untouched Hand photo (clearly labelled as a Studio Sample Preview until
///   fingernail segmentation ML is integrated — never colouring fingers/skin).
/// - **Jewellery:** Editorial collarbone necklace photography with side-by-side compare.
class VirtualTryOnPreview extends StatelessWidget {
  const VirtualTryOnPreview({
    super.key,
    required this.category,
    required this.skinShade,
    required this.clothingSwatch,
    required this.compareClothingSwatch,
    required this.lipstickSwatch,
    required this.compareLipstickSwatch,
    required this.blushSwatch,
    required this.eyeshadowSwatch,
    required this.nailSwatch,
    required this.jewellerySwatch,
    required this.compareJewellerySwatch,
    required this.compareMode,
    required this.lipstickCompareMode,
    required this.jewelleryCompareMode,
    required this.showMyHandComparison,
    required this.showOriginalPhotoOnly,
    required this.makeupOpacity,
    required this.faceDetection,
    this.facePhotoPath,
    this.clothingPhotoPath,
    this.handPhotoPath,
    this.onUploadFacePhotoTap,
  });

  final TryOnCategory category;
  final SkinShadeDepth? skinShade;
  final StudioColourSwatch clothingSwatch;
  final StudioColourSwatch compareClothingSwatch;
  final StudioColourSwatch lipstickSwatch;
  final StudioColourSwatch compareLipstickSwatch;
  final StudioColourSwatch blushSwatch;
  final StudioColourSwatch eyeshadowSwatch;
  final StudioColourSwatch nailSwatch;
  final StudioColourSwatch jewellerySwatch;
  final StudioColourSwatch compareJewellerySwatch;
  final bool compareMode;
  final bool lipstickCompareMode;
  final bool jewelleryCompareMode;
  final bool showMyHandComparison;
  final bool showOriginalPhotoOnly;
  final double makeupOpacity;
  final FaceDetectionResult faceDetection;
  final String? facePhotoPath;
  final String? clothingPhotoPath;
  final String? handPhotoPath;
  final VoidCallback? onUploadFacePhotoTap;

  static String jewelleryAssetFor(String swatchId) {
    return switch (swatchId) {
      'jewel_gold' => AppAssets.studioJewelleryGold,
      'jewel_silver' => AppAssets.studioJewellerySilver,
      'jewel_rose_gold' => AppAssets.studioJewelleryRoseGold,
      'jewel_pearl' => AppAssets.studioJewelleryPearl,
      _ => AppAssets.studioJewelleryGold,
    };
  }

  static String nailAssetFor(String swatchId) {
    return switch (swatchId) {
      'nail_nude' || 'nail_french' => AppAssets.studioNailNude,
      'nail_pink' || 'nail_pastel' => AppAssets.studioNailPink,
      'nail_red' => AppAssets.studioNailRed,
      'nail_wine' || 'nail_burgundy' => AppAssets.studioNailWine,
      'nail_maroon' => AppAssets.studioNailMaroon,
      'nail_chocolate' => AppAssets.studioNailChocolate,
      _ => AppAssets.studioNailWine,
    };
  }

  @override
  Widget build(BuildContext context) {
    return switch (category) {
      TryOnCategory.clothing => _ClothingDrapePreview(
          skinShade: skinShade,
          primarySwatch: clothingSwatch,
          compareSwatch: compareClothingSwatch,
          compareMode: compareMode,
          showOriginalOnly: showOriginalPhotoOnly,
          photoPath: clothingPhotoPath,
        ),
      TryOnCategory.lipstick ||
      TryOnCategory.blush ||
      TryOnCategory.eyeshadow =>
        _FaceMakeupPreview(
          category: category,
          skinShade: skinShade,
          swatch: switch (category) {
            TryOnCategory.lipstick => lipstickSwatch,
            TryOnCategory.blush => blushSwatch,
            _ => eyeshadowSwatch,
          },
          compareLipstickSwatch: compareLipstickSwatch,
          lipstickCompareMode:
              category == TryOnCategory.lipstick && lipstickCompareMode,
          showOriginalOnly: showOriginalPhotoOnly,
          opacity: makeupOpacity,
          faceDetection: faceDetection,
          facePhotoPath: facePhotoPath,
          onUploadFacePhotoTap: onUploadFacePhotoTap,
        ),
      TryOnCategory.nailPolish => _NailStudioPreview(
          nailSwatch: nailSwatch,
          handPhotoPath: handPhotoPath,
          showMyHandComparison: showMyHandComparison,
          showOriginalOnly: showOriginalPhotoOnly,
        ),
      TryOnCategory.jewellery => _JewelleryStudioPreview(
          primarySwatch: jewellerySwatch,
          compareSwatch: compareJewellerySwatch,
          compareMode: jewelleryCompareMode,
          skinShade: skinShade,
        ),
    };
  }
}

/// Lipstick, Blush & Eyeshadow preview built directly on the untouched original
/// user face photograph using real on-device ML Kit facial contours.
class _FaceMakeupPreview extends StatelessWidget {
  const _FaceMakeupPreview({
    required this.category,
    required this.skinShade,
    required this.swatch,
    required this.compareLipstickSwatch,
    required this.lipstickCompareMode,
    required this.showOriginalOnly,
    required this.opacity,
    required this.faceDetection,
    this.facePhotoPath,
    this.onUploadFacePhotoTap,
  });

  final TryOnCategory category;
  final SkinShadeDepth? skinShade;
  final StudioColourSwatch swatch;
  final StudioColourSwatch compareLipstickSwatch;
  final bool lipstickCompareMode;
  final bool showOriginalOnly;
  final double opacity;
  final FaceDetectionResult faceDetection;
  final String? facePhotoPath;
  final VoidCallback? onUploadFacePhotoTap;

  bool get _supportsActiveRegion {
    final c = faceDetection.contours;
    if (c == null) return false;
    return switch (category) {
      TryOnCategory.lipstick => c.hasLipContours,
      TryOnCategory.blush => c.hasCheekAnchors,
      TryOnCategory.eyeshadow => c.hasEyelidContours,
      _ => false,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasLiveTryOn =
        faceDetection.hasLiveContours && _supportsActiveRegion;
    final hasFile = facePhotoPath != null &&
        facePhotoPath!.isNotEmpty &&
        File(facePhotoPath!).existsSync();

    // Reset Original Photo view: displays the 100% raw untouched user photo
    if (showOriginalOnly && hasFile) {
      return _StudioPreviewCard(
        badgeText: 'Original Photo (Unmodified)',
        isLiveTryOn: false,
        footerText:
            'Showing your untouched original photograph with zero overlays or filters. Tap any shade to preview.',
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: Container(
            color: colorScheme.surfaceContainer,
            child: Image.file(File(facePhotoPath!), fit: BoxFit.contain),
          ),
        ),
      );
    }

    // Side-by-side Lipstick Comparison directly on the SAME original face photo!
    if (hasLiveTryOn && lipstickCompareMode) {
      return _StudioPreviewCard(
        badgeText:
            'Compare · ${swatch.name} vs ${compareLipstickSwatch.name}',
        isLiveTryOn: true,
        footerText:
            'Comparing two lipstick shades side-by-side on your same original face photo (strictly within detected lip contours).',
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: Row(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: colorScheme.surfaceContainer,
                      child: CustomPaint(
                        painter: FaceMakeupPainter(
                          image: faceDetection.image!,
                          contours: faceDetection.contours!,
                          activeCategory: TryOnCategory.lipstick,
                          shadeColor: swatch.color,
                          opacity: opacity,
                        ),
                      ),
                    ),
                    _BottomCornerPill(text: 'A · ${swatch.name}'),
                  ],
                ),
              ),
              const VerticalDivider(width: 2, thickness: 2),
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: colorScheme.surfaceContainer,
                      child: CustomPaint(
                        painter: FaceMakeupPainter(
                          image: faceDetection.image!,
                          contours: faceDetection.contours!,
                          activeCategory: TryOnCategory.lipstick,
                          shadeColor: compareLipstickSwatch.color,
                          opacity: opacity,
                        ),
                      ),
                    ),
                    _BottomCornerPill(
                      text: 'B · ${compareLipstickSwatch.name}',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return _StudioPreviewCard(
      badgeText: hasLiveTryOn
          ? 'Live Landmark Try-On · ${swatch.name}'
          : 'Sample Shade Preview · ${swatch.name}',
      isLiveTryOn: hasLiveTryOn,
      footerText: hasLiveTryOn
          ? 'Applied strictly inside detected ${category.regionLabel.toLowerCase()} contours on your untouched original photo (${(opacity * 100).round()}% intensity).'
          : (faceDetection.status == FaceDetectionStatus.processing
              ? 'Detecting facial contours on your photo...'
              : (faceDetection.message ??
                  'Non-AR colour swatch preview. Upload a clear front-facing daylight photo in Personal Colour Analysis for real landmark try-on.')),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: hasLiveTryOn
            ? Container(
                color: colorScheme.surfaceContainer,
                child: CustomPaint(
                  painter: FaceMakeupPainter(
                    image: faceDetection.image!,
                    contours: faceDetection.contours!,
                    activeCategory: category,
                    shadeColor: swatch.color,
                    opacity: opacity,
                  ),
                ),
              )
            : _NonArMakeupHarmonyCard(
                skinShade: skinShade,
                swatch: swatch,
                isProcessing:
                    faceDetection.status == FaceDetectionStatus.processing,
                facePhotoPath: facePhotoPath,
              ),
      ),
    );
  }
}

class _NonArMakeupHarmonyCard extends StatelessWidget {
  const _NonArMakeupHarmonyCard({
    required this.skinShade,
    required this.swatch,
    required this.isProcessing,
    this.facePhotoPath,
  });

  final SkinShadeDepth? skinShade;
  final StudioColourSwatch swatch;
  final bool isProcessing;
  final String? facePhotoPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasFile = facePhotoPath != null &&
        facePhotoPath!.isNotEmpty &&
        File(facePhotoPath!).existsSync();

    return Container(
      color: colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xxl + AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: isProcessing
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(
                    color: AppColors.mutedGold,
                    strokeWidth: 2.5,
                  ),
                  SizedBox(height: AppSpacing.md),
                  Text('Detecting facial contours...'),
                ],
              ),
            )
          : Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 94,
                        height: 94,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: skinShade?.previewColor ??
                              colorScheme.surfaceContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.mutedGold,
                            width: 1.5,
                          ),
                        ),
                        child: hasFile
                            ? Image.file(
                                File(facePhotoPath!),
                                fit: BoxFit.cover,
                              )
                            : (skinShade == null
                                ? Icon(
                                    Icons.face_outlined,
                                    size: 30,
                                    color: colorScheme.onSurfaceVariant,
                                  )
                                : null),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        hasFile
                            ? 'Your Photo'
                            : (skinShade?.label ?? 'Not Set Yet'),
                        style: theme.textTheme.labelMedium,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  child: Icon(
                    Icons.compare_arrows_rounded,
                    color: colorScheme.secondary,
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 94,
                        height: 94,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            center: const Alignment(-0.3, -0.35),
                            radius: 0.9,
                            colors: [
                              Color.lerp(swatch.color, Colors.white, 0.24) ??
                                  swatch.color,
                              swatch.color,
                              Color.lerp(swatch.color, Colors.black, 0.22) ??
                                  swatch.color,
                            ],
                          ),
                          border: Border.all(
                            color: AppColors.mutedGold,
                            width: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        swatch.name,
                        style: theme.textTheme.labelMedium,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        swatch.finish,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.secondary,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/// Nail Polish preview: displays clean studio manicure sample photography
/// alongside the user's untouched Hand photo (honest disclosure: fingernail
/// segmentation on custom hand photos requires a dedicated hand/nail ML model).
class _NailStudioPreview extends StatelessWidget {
  const _NailStudioPreview({
    required this.nailSwatch,
    required this.showMyHandComparison,
    required this.showOriginalOnly,
    this.handPhotoPath,
  });

  final StudioColourSwatch nailSwatch;
  final bool showMyHandComparison;
  final bool showOriginalOnly;
  final String? handPhotoPath;

  bool get _hasHandPhoto =>
      handPhotoPath != null &&
      handPhotoPath!.isNotEmpty &&
      File(handPhotoPath!).existsSync();

  @override
  Widget build(BuildContext context) {
    final assetPath = VirtualTryOnPreview.nailAssetFor(nailSwatch.id);

    if (showOriginalOnly && _hasHandPhoto) {
      return _StudioPreviewCard(
        badgeText: 'Original Hand Photo (Unmodified)',
        isLiveTryOn: false,
        footerText:
            'Showing your untouched original hand photograph with zero overlays.',
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: Image.file(File(handPhotoPath!), fit: BoxFit.cover),
        ),
      );
    }

    return _StudioPreviewCard(
      badgeText: 'Sample Manicure Preview · ${nailSwatch.name}',
      isLiveTryOn: false,
      footerText:
          '${nailSwatch.note} (Sample preview — live fingernail boundary segmentation on custom hand photos requires a dedicated hand/nail segmentation model, so your skin and fingers stay untouched.)',
      child: (showMyHandComparison && _hasHandPhoto)
          ? AspectRatio(
              aspectRatio: 4 / 3,
              child: Row(
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.file(File(handPhotoPath!), fit: BoxFit.cover),
                        const _BottomCornerPill(text: 'Your Hand (Original)'),
                      ],
                    ),
                  ),
                  const VerticalDivider(width: 2, thickness: 2),
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _NailPhotoWithFallback(
                          assetPath: assetPath,
                          swatch: nailSwatch,
                        ),
                        _BottomCornerPill(text: nailSwatch.name),
                      ],
                    ),
                  ),
                ],
              ),
            )
          : AspectRatio(
              aspectRatio: 4 / 3,
              child: _NailPhotoWithFallback(
                assetPath: assetPath,
                swatch: nailSwatch,
              ),
            ),
    );
  }
}

class _NailPhotoWithFallback extends StatelessWidget {
  const _NailPhotoWithFallback({
    required this.assetPath,
    required this.swatch,
  });

  final String assetPath;
  final StudioColourSwatch swatch;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      errorBuilder: (context, _, _) => Image.asset(
        AppAssets.studioNailWine,
        fit: BoxFit.cover,
        errorBuilder: (context, _, _) => Container(
          color: Theme.of(context).colorScheme.surfaceContainer,
          alignment: Alignment.center,
          child: Icon(
            Icons.back_hand_outlined,
            size: 40,
            color: swatch.color,
          ),
        ),
      ),
    );
  }
}

/// Jewellery preview using genuine editorial collarbone necklace photography.
class _JewelleryStudioPreview extends StatelessWidget {
  const _JewelleryStudioPreview({
    required this.primarySwatch,
    required this.compareSwatch,
    required this.compareMode,
    required this.skinShade,
  });

  final StudioColourSwatch primarySwatch;
  final StudioColourSwatch compareSwatch;
  final bool compareMode;
  final SkinShadeDepth? skinShade;

  @override
  Widget build(BuildContext context) {
    if (compareMode) {
      return _StudioPreviewCard(
        badgeText: 'Compare · ${primarySwatch.name} vs ${compareSwatch.name}',
        isLiveTryOn: false,
        footerText:
            'Studio necklace comparison across refined metals and pearls.',
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: Row(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      VirtualTryOnPreview.jewelleryAssetFor(primarySwatch.id),
                      fit: BoxFit.cover,
                    ),
                    _BottomCornerPill(text: 'A · ${primarySwatch.name}'),
                  ],
                ),
              ),
              const VerticalDivider(width: 2, thickness: 2),
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      VirtualTryOnPreview.jewelleryAssetFor(compareSwatch.id),
                      fit: BoxFit.cover,
                    ),
                    _BottomCornerPill(text: 'B · ${compareSwatch.name}'),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return _StudioPreviewCard(
      badgeText: 'Sample Jewellery Preview · ${primarySwatch.name}',
      isLiveTryOn: false,
      footerText: '${primarySwatch.note} (Editorial studio collarbone preview.)',
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Image.asset(
          VirtualTryOnPreview.jewelleryAssetFor(primarySwatch.id),
          fit: BoxFit.cover,
          errorBuilder: (context, _, _) => Container(
            color: Theme.of(context).colorScheme.surfaceContainer,
            alignment: Alignment.center,
            child: const Icon(Icons.diamond_outlined, size: 40),
          ),
        ),
      ),
    );
  }
}

/// Clothing Colour Draping built around the user's uploaded Neck & Upper-Body
/// photograph (or Face photo), placing a realistic pleated silk drape cleanly
/// below the untouched photo without covering the face or neck.
class _ClothingDrapePreview extends StatelessWidget {
  const _ClothingDrapePreview({
    required this.skinShade,
    required this.primarySwatch,
    required this.compareSwatch,
    required this.compareMode,
    required this.showOriginalOnly,
    this.photoPath,
  });

  final SkinShadeDepth? skinShade;
  final StudioColourSwatch primarySwatch;
  final StudioColourSwatch compareSwatch;
  final bool compareMode;
  final bool showOriginalOnly;
  final String? photoPath;

  bool get _hasPhoto =>
      photoPath != null &&
      photoPath!.isNotEmpty &&
      File(photoPath!).existsSync();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (showOriginalOnly && _hasPhoto) {
      return _StudioPreviewCard(
        badgeText: 'Original Photo (Unmodified)',
        isLiveTryOn: false,
        footerText:
            'Showing your untouched original photograph with zero clothing drape overlay.',
        child: SizedBox(
          height: 290,
          child: Image.file(
            File(photoPath!),
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
      );
    }

    if (compareMode) {
      return _StudioPreviewCard(
        badgeText:
            'Option A · ${primarySwatch.name}  vs  Option B · ${compareSwatch.name}',
        isLiveTryOn: false,
        footerText:
            'Side-by-side pleated silk fabric drape preview on the same original photo — your face, neck, and background stay unaltered.',
        child: SizedBox(
          height: 290,
          child: Row(
            children: [
              Expanded(
                child: _SingleSilkDrapeColumn(
                  label: 'Option A · ${primarySwatch.name}',
                  swatch: primarySwatch,
                  skinShade: skinShade,
                  photoPath: _hasPhoto ? photoPath : null,
                ),
              ),
              VerticalDivider(
                width: 2,
                thickness: 2,
                color: colorScheme.outlineVariant,
              ),
              Expanded(
                child: _SingleSilkDrapeColumn(
                  label: 'Option B · ${compareSwatch.name}',
                  swatch: compareSwatch,
                  skinShade: skinShade,
                  photoPath: _hasPhoto ? photoPath : null,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return _StudioPreviewCard(
      badgeText: 'Fabric Drape Sample · ${primarySwatch.name}',
      isLiveTryOn: false,
      footerText:
          '${primarySwatch.note} (Sample silk fabric drape positioned cleanly below your untouched neck/portrait — full garment segmentation requires a dedicated backend/CV model.)',
      child: SizedBox(
        height: 290,
        child: _SingleSilkDrapeColumn(
          label: '${primarySwatch.name} · ${primarySwatch.finish}',
          swatch: primarySwatch,
          skinShade: skinShade,
          photoPath: _hasPhoto ? photoPath : null,
        ),
      ),
    );
  }
}

class _SingleSilkDrapeColumn extends StatelessWidget {
  const _SingleSilkDrapeColumn({
    required this.label,
    required this.swatch,
    required this.skinShade,
    this.photoPath,
  });

  final String label;
  final StudioColourSwatch swatch;
  final SkinShadeDepth? skinShade;
  final String? photoPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 62,
          child: photoPath != null
              ? Image.file(
                  File(photoPath!),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                )
              : Container(
                  color: colorScheme.surfaceContainerLow,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(top: AppSpacing.lg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: skinShade?.previewColor ??
                              colorScheme.surfaceContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.mutedGold,
                            width: 1.4,
                          ),
                        ),
                        child: skinShade == null
                            ? Icon(
                                Icons.checkroom_outlined,
                                color: colorScheme.onSurfaceVariant,
                              )
                            : null,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        skinShade != null
                            ? '${skinShade!.label} Tone'
                            : 'Upload Neck Photo',
                        style: theme.textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
        ),
        Expanded(
          flex: 38,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _RealisticSilkFabricTile(color: swatch.color),
              _BottomCornerPill(text: label),
            ],
          ),
        ),
      ],
    );
  }
}

class _RealisticSilkFabricTile extends StatelessWidget {
  const _RealisticSilkFabricTile({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final isVeryDark = color.computeLuminance() < 0.06;
    return Stack(
      fit: StackFit.expand,
      children: [
        ColorFiltered(
          colorFilter: ColorFilter.mode(
            isVeryDark
                ? Color.lerp(color, const Color(0xFF44413F), 0.28) ?? color
                : color,
            BlendMode.multiply,
          ),
          child: Image.asset(
            AppAssets.studioFabricSilkDrape,
            fit: BoxFit.cover,
            errorBuilder: (context, _, _) => Container(color: color),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.16),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StudioPreviewCard extends StatelessWidget {
  const _StudioPreviewCard({
    required this.badgeText,
    required this.isLiveTryOn,
    required this.footerText,
    required this.child,
  });

  final String badgeText;
  final bool isLiveTryOn;
  final String footerText;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadii.cardLarge,
        border: Border.all(color: AppColors.mutedGold, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              child,
              Positioned(
                top: AppSpacing.sm,
                left: AppSpacing.sm,
                right: AppSpacing.sm,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLowest
                          .withValues(alpha: 0.94),
                      borderRadius: AppRadii.pill,
                      border: Border.all(
                        color: isLiveTryOn
                            ? AppColors.success
                            : colorScheme.outlineVariant,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isLiveTryOn) ...[
                          const Icon(
                            Icons.auto_fix_high_outlined,
                            size: 13,
                            color: AppColors.success,
                          ),
                          const SizedBox(width: 4),
                        ],
                        Flexible(
                          child: Text(
                            badgeText,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(
            color: colorScheme.surfaceContainerLowest,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              footerText,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomCornerPill extends StatelessWidget {
  const _BottomCornerPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Positioned(
      left: AppSpacing.sm,
      right: AppSpacing.sm,
      bottom: AppSpacing.sm,
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 2,
            vertical: 3,
          ),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest.withValues(alpha: 0.92),
            borderRadius: AppRadii.pill,
          ),
          child: Text(
            text,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
