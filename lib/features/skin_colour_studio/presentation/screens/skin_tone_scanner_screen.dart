import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/services/skin_colour_analysis_service.dart';
import '../state/skin_colour_controller.dart';
import '../widgets/ethical_guidance_banner.dart';

/// Feature 1: Skin Tone Scanner with optional Face, Neck, and Back-of-Hand
/// capture/upload, explicit privacy consent, daylight guidance, and inclusive
/// non-diagnostic approximate colour analysis results.
class SkinToneScannerScreen extends StatelessWidget {
  const SkinToneScannerScreen({super.key});

  Future<bool> _ensurePhotoConsent(
    BuildContext context,
    SkinColourController studio,
  ) async {
    if (studio.photoConsentGranted) return true;

    final agreed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        return AlertDialog(
          title: Text(
            'Photo Privacy & Permission',
            style: theme.textTheme.headlineMedium,
          ),
          content: const SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(SkinColourAnalysisService.privacyNotice),
                SizedBox(height: AppSpacing.md),
                Text(
                  '• Uploading a photo is completely optional.\n'
                  '• Photos are never used for medical diagnosis.\n'
                  '• You can remove any captured photo at any time.',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Not Now'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('I Consent'),
            ),
          ],
        );
      },
    );

    if (agreed == true) {
      await studio.setPhotoConsent(true);
      return true;
    }
    return false;
  }

  Future<void> _handlePhotoAction(
    BuildContext context,
    SkinColourController studio,
    StudioPhotoZone zone,
    ImageSource source,
  ) async {
    final consented = await _ensurePhotoConsent(context, studio);
    if (!consented) return;

    final error = await studio.captureOrPickPhoto(zone: zone, source: source);
    if (!context.mounted) return;
    if (error != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(error), behavior: SnackBarBehavior.floating),
        );
    } else if (studio.photoPathFor(zone) != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('${zone.label} saved locally on your device.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final result = studio.analysisResult;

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
                  'OPTIONAL PHOTO & UNDERTONE GUIDE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Skin Tone Scanner',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Optionally capture or upload face, neck, and hand photos — or select your closest natural depth and undertone directly.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                const EthicalGuidanceBanner(
                  title: 'Natural Indirect Daylight Tip',
                  body:
                      '${SkinColourAnalysisService.daylightGuidance}\n\n${SkinColourAnalysisService.singlePhotoDisclaimer}',
                  icon: Icons.wb_sunny_outlined,
                ),

                const SizedBox(height: AppSpacing.xl),

                // Privacy & Consent Card
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      'Local Photo Consent (Optional)',
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(
                      SkinColourAnalysisService.privacyNotice,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                    value: studio.photoConsentGranted,
                    onChanged: (val) => studio.setPhotoConsent(val),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Optional Photo Capture Slots: Face, Neck, Back of Hand
                Text(
                  '1. Optional Photographs',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                for (final zone in StudioPhotoZone.values) ...[
                  _PhotoZoneCard(
                    zone: zone,
                    photoPath: studio.photoPathFor(zone),
                    onTakePhoto: () => _handlePhotoAction(
                      context,
                      studio,
                      zone,
                      ImageSource.camera,
                    ),
                    onUploadPhoto: () => _handlePhotoAction(
                      context,
                      studio,
                      zone,
                      ImageSource.gallery,
                    ),
                    onRemove: () => studio.removePhoto(zone),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                const SizedBox(height: AppSpacing.sm),

                // Approximate Shade & Undertone Calibration Selector (works with or without photos)
                Text(
                  '2. Approximate Shade & Undertone',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Choose the tone closest to your natural skin in indirect daylight. Automated AI lighting calibration will be added in a future backend release.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),

                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Approximate Skin Shade',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: SkinShadeDepth.values.map((shade) {
                          final selected = studio.selectedShade == shade;
                          return ChoiceChip(
                            avatar: CircleAvatar(
                              backgroundColor: shade.previewColor,
                              radius: 10,
                            ),
                            label: Text(shade.label),
                            selected: selected,
                            onSelected: (_) => studio.selectShade(shade),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Undertone',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: SkinUndertone.values.map((tone) {
                          final selected = studio.selectedUndertone == tone;
                          return ChoiceChip(
                            label: Text(tone.label),
                            selected: selected,
                            onSelected: (_) => studio.selectUndertone(tone),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        studio.selectedUndertone.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                HpPrimaryButton(
                  label: 'Generate Colour Analysis',
                  leadingIcon: Icons.auto_awesome_outlined,
                  onPressed: () async {
                    await studio.runSkinToneAnalysis();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Approximate personal colour profile generated locally.',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                ),

                // Analysis Result Interface
                if (result != null) ...[
                  const SizedBox(height: AppSpacing.xl),
                  _SkinAnalysisResultCard(result: result),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context)
                        .pushNamed(AppRoutes.virtualTryOn),
                    icon: const Icon(Icons.palette_outlined, size: 18),
                    label: const Text('Try On Suggested Colours'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context)
                        .pushNamed(AppRoutes.personalColourProfile),
                    icon: const Icon(Icons.bookmarks_outlined, size: 18),
                    label: const Text('Open Full Colour Report & Lookbook'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoZoneCard extends StatelessWidget {
  const _PhotoZoneCard({
    required this.zone,
    required this.photoPath,
    required this.onTakePhoto,
    required this.onUploadPhoto,
    required this.onRemove,
  });

  final StudioPhotoZone zone;
  final String? photoPath;
  final VoidCallback onTakePhoto;
  final VoidCallback onUploadPhoto;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasPhoto = photoPath != null && photoPath!.isNotEmpty;
    final fileExists = hasPhoto && File(photoPath!).existsSync();

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppRadii.base),
                  border: Border.all(
                    color: hasPhoto
                        ? AppColors.mutedGold
                        : colorScheme.outlineVariant,
                  ),
                ),
                child: fileExists
                    ? Image.file(File(photoPath!), fit: BoxFit.cover)
                    : Icon(
                        hasPhoto
                            ? Icons.check_circle_outline
                            : (zone == StudioPhotoZone.hand
                                ? Icons.back_hand_outlined
                                : Icons.face_outlined),
                        color: hasPhoto
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant,
                      ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(zone.label, style: theme.textTheme.titleMedium),
                    Text(
                      hasPhoto ? 'Added locally on device' : zone.helperText,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (hasPhoto)
                IconButton(
                  tooltip: 'Remove photo',
                  onPressed: onRemove,
                  icon: Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              OutlinedButton.icon(
                onPressed: onTakePhoto,
                icon: const Icon(Icons.photo_camera_outlined, size: 16),
                label: Text(hasPhoto ? 'Retake' : 'Take Photo'),
              ),
              OutlinedButton.icon(
                onPressed: onUploadPhoto,
                icon: const Icon(Icons.photo_library_outlined, size: 16),
                label: const Text('Upload Photo'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SkinAnalysisResultCard extends StatelessWidget {
  const _SkinAnalysisResultCard({required this.result});

  final SkinAnalysisResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final suggestedClothing = studio.analysisService
        .recommendedSwatchesFor(
          catalog: studio.catalog,
          category: TryOnCategory.clothing,
          undertone: result.undertone,
        )
        .take(6)
        .toList();

    return HpCard(
      backgroundColor: colorScheme.surfaceContainer,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: result.approximateShade.previewColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.mutedGold, width: 1.5),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Analysis Result (Approximate)',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                    ),
                    Text(
                      '${result.approximateShade.label} · ${result.undertone.label} Undertone',
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      result.seasonStyleFamily,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            result.paletteSummary,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Suggested Palette Preview',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: suggestedClothing.map((swatch) {
              return Chip(
                avatar: CircleAvatar(backgroundColor: swatch.color, radius: 9),
                label: Text(swatch.name),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Face, Neck & Hand Shade Comparison',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final item in result.zoneComparisons) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.zone.label,
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                      Text(
                        item.captured ? 'Captured' : 'Not provided',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: item.captured
                              ? colorScheme.primary
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    item.observation,
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xs),
          Text(
            SkinColourAnalysisService.singlePhotoDisclaimer,
            style: theme.textTheme.labelSmall?.copyWith(
              fontSize: 11,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
