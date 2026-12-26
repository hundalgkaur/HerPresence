import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/skin_colour_entities.dart';

/// Region-targeted Virtual Colour Try-On preview canvas.
///
/// IMPORTANT DESIGN CHOICE:
/// - Never tints or washes the entire photograph.
/// - Clothing swatches render as a tailored shoulder/collar drape below the face.
/// - Makeup swatches render as subtle localized accents (lip band, cheek glow,
///   upper-lid veil) keeping surrounding skin untouched.
/// - Nail polish swatches render on dedicated manicure tips beside the hand/skin.
/// - Jewellery swatches render as localized neckline pendant & drop accents.
class VirtualTryOnPreview extends StatelessWidget {
  const VirtualTryOnPreview({
    super.key,
    required this.category,
    required this.skinShade,
    required this.clothingSwatch,
    required this.compareClothingSwatch,
    required this.lipstickSwatch,
    required this.blushSwatch,
    required this.eyeshadowSwatch,
    required this.nailSwatch,
    required this.jewellerySwatch,
    required this.compareMode,
    this.facePhotoPath,
    this.handPhotoPath,
  });

  final TryOnCategory category;
  final SkinShadeDepth skinShade;
  final StudioColourSwatch clothingSwatch;
  final StudioColourSwatch compareClothingSwatch;
  final StudioColourSwatch lipstickSwatch;
  final StudioColourSwatch blushSwatch;
  final StudioColourSwatch eyeshadowSwatch;
  final StudioColourSwatch nailSwatch;
  final StudioColourSwatch jewellerySwatch;
  final bool compareMode;
  final String? facePhotoPath;
  final String? handPhotoPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (category == TryOnCategory.nailPolish) {
      return _NailManicurePreview(
        skinColor: skinShade.previewColor,
        nailSwatch: nailSwatch,
        handPhotoPath: handPhotoPath,
      );
    }

    if (category == TryOnCategory.clothing && compareMode) {
      return Row(
        children: [
          Expanded(
            child: _SinglePortraitTryOnFrame(
              label: 'Option A · ${clothingSwatch.name}',
              category: category,
              skinColor: skinShade.previewColor,
              drapeColor: clothingSwatch.color,
              lipstickColor: lipstickSwatch.color,
              blushColor: blushSwatch.color,
              eyeshadowColor: eyeshadowSwatch.color,
              jewellerySwatch: jewellerySwatch,
              facePhotoPath: facePhotoPath,
              compact: true,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: _SinglePortraitTryOnFrame(
              label: 'Option B · ${compareClothingSwatch.name}',
              category: category,
              skinColor: skinShade.previewColor,
              drapeColor: compareClothingSwatch.color,
              lipstickColor: lipstickSwatch.color,
              blushColor: blushSwatch.color,
              eyeshadowColor: eyeshadowSwatch.color,
              jewellerySwatch: jewellerySwatch,
              facePhotoPath: facePhotoPath,
              compact: true,
            ),
          ),
        ],
      );
    }

    final activeName = switch (category) {
      TryOnCategory.clothing => clothingSwatch.name,
      TryOnCategory.lipstick => lipstickSwatch.name,
      TryOnCategory.blush => blushSwatch.name,
      TryOnCategory.eyeshadow => eyeshadowSwatch.name,
      TryOnCategory.nailPolish => nailSwatch.name,
      TryOnCategory.jewellery => jewellerySwatch.name,
    };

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
          _SinglePortraitTryOnFrame(
            label: '${category.regionLabel} · $activeName',
            category: category,
            skinColor: skinShade.previewColor,
            drapeColor: clothingSwatch.color,
            lipstickColor: lipstickSwatch.color,
            blushColor: blushSwatch.color,
            eyeshadowColor: eyeshadowSwatch.color,
            jewellerySwatch: jewellerySwatch,
            facePhotoPath: facePhotoPath,
            compact: false,
          ),
          Container(
            color: colorScheme.surfaceContainerLowest,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.tune_outlined,
                  size: 15,
                  color: colorScheme.secondary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    'Localized preview prototype · Surrounding natural skin tone stays unaltered.',
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontSize: 11,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SinglePortraitTryOnFrame extends StatelessWidget {
  const _SinglePortraitTryOnFrame({
    required this.label,
    required this.category,
    required this.skinColor,
    required this.drapeColor,
    required this.lipstickColor,
    required this.blushColor,
    required this.eyeshadowColor,
    required this.jewellerySwatch,
    required this.facePhotoPath,
    required this.compact,
  });

  final String label;
  final TryOnCategory category;
  final Color skinColor;
  final Color drapeColor;
  final Color lipstickColor;
  final Color blushColor;
  final Color eyeshadowColor;
  final StudioColourSwatch jewellerySwatch;
  final String? facePhotoPath;
  final bool compact;

  bool get _hasValidLocalPhoto {
    final path = facePhotoPath;
    if (path == null || path.isEmpty) return false;
    return File(path).existsSync();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final showMakeup = category == TryOnCategory.lipstick ||
        category == TryOnCategory.blush ||
        category == TryOnCategory.eyeshadow;
    final showJewellery = category == TryOnCategory.jewellery;

    return Container(
      height: compact ? 220 : 270,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: compact ? AppRadii.card : null,
        border: compact
            ? Border.all(color: colorScheme.outlineVariant, width: 1)
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background: optional user photo (unaltered!) OR editorial studio backdrop
          if (_hasValidLocalPhoto)
            Image.file(
              File(facePhotoPath!),
              fit: BoxFit.cover,
            )
          else
            _EditorialSkinHarmonySilhouette(
              skinColor: skinColor,
              drapeColor: drapeColor,
              lipstickColor: lipstickColor,
              blushColor: blushColor,
              eyeshadowColor: eyeshadowColor,
              showMakeup: showMakeup,
            ),

          // Region-targeted clothing collar drape over lower shoulder frame
          if (_hasValidLocalPhoto)
            Align(
              alignment: Alignment.bottomCenter,
              child: ClipPath(
                clipper: _CollarDrapeClipper(),
                child: Container(
                  height: compact ? 64 : 78,
                  color: drapeColor,
                ),
              ),
            ),

          // Region-targeted makeup accents on uploaded photo (strictly localized!)
          if (_hasValidLocalPhoto && showMakeup) ...[
            if (category == TryOnCategory.eyeshadow)
              Positioned(
                top: compact ? 74 : 92,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SoftCosmeticAccent(
                      width: 28,
                      height: 9,
                      color: eyeshadowColor.withValues(alpha: 0.45),
                    ),
                    const SizedBox(width: 24),
                    _SoftCosmeticAccent(
                      width: 28,
                      height: 9,
                      color: eyeshadowColor.withValues(alpha: 0.45),
                    ),
                  ],
                ),
              ),
            if (category == TryOnCategory.blush)
              Positioned(
                top: compact ? 104 : 126,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SoftCosmeticAccent(
                      width: 26,
                      height: 16,
                      color: blushColor.withValues(alpha: 0.36),
                    ),
                    const SizedBox(width: 48),
                    _SoftCosmeticAccent(
                      width: 26,
                      height: 16,
                      color: blushColor.withValues(alpha: 0.36),
                    ),
                  ],
                ),
              ),
            if (category == TryOnCategory.lipstick)
              Positioned(
                top: compact ? 128 : 156,
                left: 0,
                right: 0,
                child: Center(
                  child: _SoftCosmeticAccent(
                    width: 34,
                    height: 12,
                    color: lipstickColor.withValues(alpha: 0.65),
                  ),
                ),
              ),
          ],

          // Region-targeted jewellery neckline + earring accents
          if (showJewellery)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: compact ? 38 : 48),
                child: _JewelleryNecklaceOverlay(
                  swatch: jewellerySwatch,
                ),
              ),
            ),

          // Top label pill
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
                      .withValues(alpha: 0.92),
                  borderRadius: AppRadii.pill,
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorialSkinHarmonySilhouette extends StatelessWidget {
  const _EditorialSkinHarmonySilhouette({
    required this.skinColor,
    required this.drapeColor,
    required this.lipstickColor,
    required this.blushColor,
    required this.eyeshadowColor,
    required this.showMakeup,
  });

  final Color skinColor;
  final Color drapeColor;
  final Color lipstickColor;
  final Color blushColor;
  final Color eyeshadowColor;
  final bool showMakeup;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      color: colorScheme.surface,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft studio vignette behind silhouette
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.2),
                  radius: 0.9,
                  colors: [
                    colorScheme.surfaceContainerLow,
                    colorScheme.surfaceContainer,
                  ],
                ),
              ),
            ),
          ),
          // Tailored shoulder drape
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipPath(
              clipper: _CollarDrapeClipper(),
              child: Container(
                height: 82,
                color: drapeColor,
              ),
            ),
          ),
          // Neck column
          Positioned(
            bottom: 62,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: skinColor,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          // Face oval (natural selected skin tone)
          Positioned(
            top: 44,
            child: Container(
              width: 108,
              height: 132,
              decoration: BoxDecoration(
                color: skinColor,
                borderRadius: BorderRadius.circular(56),
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.08),
                  width: 1,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Soft lid accents
                  Positioned(
                    top: 48,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _SoftCosmeticAccent(
                          width: 24,
                          height: 8,
                          color: showMakeup
                              ? eyeshadowColor.withValues(alpha: 0.65)
                              : Colors.black.withValues(alpha: 0.14),
                        ),
                        const SizedBox(width: 18),
                        _SoftCosmeticAccent(
                          width: 24,
                          height: 8,
                          color: showMakeup
                              ? eyeshadowColor.withValues(alpha: 0.65)
                              : Colors.black.withValues(alpha: 0.14),
                        ),
                      ],
                    ),
                  ),
                  // Soft cheek blush accents
                  if (showMakeup)
                    Positioned(
                      top: 72,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _SoftCosmeticAccent(
                            width: 22,
                            height: 13,
                            color: blushColor.withValues(alpha: 0.45),
                          ),
                          const SizedBox(width: 34),
                          _SoftCosmeticAccent(
                            width: 22,
                            height: 13,
                            color: blushColor.withValues(alpha: 0.45),
                          ),
                        ],
                      ),
                    ),
                  // Lip shade accent
                  Positioned(
                    bottom: 24,
                    child: _SoftCosmeticAccent(
                      width: 30,
                      height: 11,
                      color: showMakeup
                          ? lipstickColor.withValues(alpha: 0.85)
                          : const Color(0xFF9C5D5E).withValues(alpha: 0.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SoftCosmeticAccent extends StatelessWidget {
  const _SoftCosmeticAccent({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadii.pill,
      ),
    );
  }
}

class _JewelleryNecklaceOverlay extends StatelessWidget {
  const _JewelleryNecklaceOverlay({required this.swatch});

  final StudioColourSwatch swatch;

  @override
  Widget build(BuildContext context) {
    final isPearl = swatch.id == 'jewel_pearl';
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 7; i++) ...[
          if (i > 0) const SizedBox(width: 5),
          Transform.translate(
            offset: Offset(0, (3 - (i - 3).abs()) * 4.5),
            child: Container(
              width: isPearl ? 10 : (i == 3 ? 13 : 8),
              height: isPearl ? 10 : (i == 3 ? 13 : 8),
              decoration: BoxDecoration(
                color: swatch.color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.7),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _NailManicurePreview extends StatelessWidget {
  const _NailManicurePreview({
    required this.skinColor,
    required this.nailSwatch,
    required this.handPhotoPath,
  });

  final Color skinColor;
  final StudioColourSwatch nailSwatch;
  final String? handPhotoPath;

  bool get _hasHandPhoto =>
      handPhotoPath != null &&
      handPhotoPath!.isNotEmpty &&
      File(handPhotoPath!).existsSync();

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
          Container(
            height: 220,
            color: colorScheme.surfaceContainerLow,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_hasHandPhoto)
                  Image.file(File(handPhotoPath!), fit: BoxFit.cover)
                else
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (final height in [96.0, 114.0, 122.0, 110.0])
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Container(
                              width: 30,
                              height: height,
                              decoration: BoxDecoration(
                                color: skinColor,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                  bottom: Radius.circular(8),
                                ),
                                border: Border.all(
                                  color: Colors.black.withValues(alpha: 0.08),
                                ),
                              ),
                              alignment: Alignment.topCenter,
                              padding: const EdgeInsets.only(top: 5),
                              child: Container(
                                width: 20,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: nailSwatch.color,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(11),
                                    bottom: Radius.circular(6),
                                  ),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.35),
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                // Localized manicure chip bar over optional hand photo
                if (_hasHandPhoto)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      margin: const EdgeInsets.all(AppSpacing.md),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLowest
                            .withValues(alpha: 0.94),
                        borderRadius: AppRadii.pill,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < 4; i++) ...[
                            if (i > 0) const SizedBox(width: 6),
                            Container(
                              width: 16,
                              height: 22,
                              decoration: BoxDecoration(
                                color: nailSwatch.color,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(9),
                                  bottom: Radius.circular(5),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            nailSwatch.name,
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  top: AppSpacing.sm,
                  left: AppSpacing.sm,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLowest
                          .withValues(alpha: 0.92),
                      borderRadius: AppRadii.pill,
                    ),
                    child: Text(
                      'Manicure Preview · ${nailSwatch.name}',
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: colorScheme.surfaceContainerLowest,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              nailSwatch.note,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _CollarDrapeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height * 0.25)
      ..quadraticBezierTo(
        size.width * 0.25,
        0,
        size.width * 0.36,
        size.height * 0.08,
      )
      ..quadraticBezierTo(
        size.width * 0.50,
        size.height * 0.55,
        size.width * 0.64,
        size.height * 0.08,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        0,
        size.width,
        size.height * 0.25,
      )
      ..lineTo(size.width, size.height)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
