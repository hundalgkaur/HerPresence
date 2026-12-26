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

/// Personal Colour Analysis screen offering TWO clear, independent options:
/// - Option A: Upload Photographs (3 separate optional slots: Face, Hand, Neck & Upper-Body)
/// - Option B: Manual Skin Tone Selection (Fair..Deep + Warm/Cool/Neutral/Olive/Unsure)
///
/// Never pre-selects a default skin tone or fabricates analysis when empty.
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
                  '• Your original photos are never altered, filtered, or uploaded externally.\n'
                  '• Photos stay temporary for this session unless you opt in to save them locally.\n'
                  '• You can replace or remove any photograph at any time.',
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
            content: Text('${zone.label} added for local analysis.'),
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
                  'PERSONAL COLOUR ANALYSIS',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Discover Your Natural Palette',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Choose how you would like to begin — upload optional daylight photographs or select your skin depth and undertone manually.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Two Clear Analysis Options Switcher (Responsive, never overflows)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainer,
                    borderRadius: AppRadii.pill,
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Row(
                    children: ColourAnalysisMethod.values.map((method) {
                      final isSelected = studio.analysisMethod == method;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => studio.setAnalysisMethod(method),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.sm + 2,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? colorScheme.primary
                                  : Colors.transparent,
                              borderRadius: AppRadii.pill,
                            ),
                            child: Text(
                              method.label,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                if (studio.analysisMethod ==
                    ColourAnalysisMethod.uploadPhotos) ...[
                  const EthicalGuidanceBanner(
                    title: 'Photo Guidelines for Best Results',
                    body:
                        '• Use natural daylight where possible\n'
                        '• Avoid beauty filters and coloured lighting\n'
                        '• Keep your face, hands & nails, or neck & upper chest clearly visible',
                    icon: Icons.wb_sunny_outlined,
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Privacy & Temporary-vs-Saved Photo Controls (Section 11)
                  HpCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: Column(
                      children: [
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'Allow local on-device photo analysis',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            'Photos stay private on your device and are never altered.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          value: studio.photoConsentGranted,
                          onChanged: studio.setPhotoConsent,
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'Keep photos saved locally (optional)',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            studio.persistUploadedPhotos
                                ? 'Saved locally on-device until you remove them.'
                                : 'Session-only — photos are not permanently stored.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          value: studio.persistUploadedPhotos,
                          onChanged: studio.setPersistUploadedPhotos,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  Text(
                    'Option A · Upload Optional Photographs',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Upload one photo first or all three — Face, Hand, and Neck are analysed independently.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),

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
                      onRemove: () async {
                        await studio.removePhoto(zone);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text('${zone.label} removed.'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],

                  const SizedBox(height: AppSpacing.sm),

                  HpPrimaryButton(
                    label: studio.isAnalyzingPhotos
                        ? 'Analysing Uploaded Photographs...'
                        : 'Analyse Uploaded Photographs',
                    leadingIcon: Icons.auto_awesome_outlined,
                    onPressed: (!studio.hasAnyPhoto || studio.isAnalyzingPhotos)
                        ? null
                        : () async {
                            final analyzed =
                                await studio.analyzeUploadedPhotos();
                            if (!context.mounted || analyzed == null) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Regional skin tone analysis complete.',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                          },
                  ),
                  if (!studio.hasAnyPhoto) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Upload at least one photograph above, or switch to Manual Selection.',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ] else ...[
                  // OPTION B: Manual Skin Tone Selection
                  Text(
                    'Option B · Manual Skin Tone Selection',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Prefer not to upload photographs? Choose your closest natural skin depth and undertone below — you can update these anytime.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),

                  HpCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '1. Skin Depth',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: SkinShadeDepth.values.map((shade) {
                            final selected = studio.manualShade == shade;
                            return ChoiceChip(
                              avatar: CircleAvatar(
                                backgroundColor: shade.previewColor,
                                radius: 10,
                              ),
                              label: Text(shade.label),
                              selected: selected,
                              onSelected: (_) =>
                                  studio.selectManualShade(shade),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          '2. Undertone',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: SkinUndertone.values.map((tone) {
                            final selected = studio.manualUndertone == tone;
                            return ChoiceChip(
                              label: Text(tone.label),
                              selected: selected,
                              onSelected: (_) =>
                                  studio.selectManualUndertone(tone),
                            );
                          }).toList(),
                        ),
                        if (studio.manualUndertone != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            studio.manualUndertone!.summary,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  HpPrimaryButton(
                    label: 'Generate Manual Colour Profile',
                    leadingIcon: Icons.palette_outlined,
                    onPressed: !studio.hasManualSelection
                        ? null
                        : () async {
                            await studio.applyManualSkinTone();
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Personal colour profile created from your manual selection.',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                          },
                  ),
                  if (!studio.hasManualSelection) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Select both a skin depth and an undertone (or "Unsure") to continue.',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],

                // Empty State vs Analysis Result
                const SizedBox(height: AppSpacing.xl),
                if (result == null)
                  HpCard(
                    backgroundColor: colorScheme.surfaceContainerLow,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ready When You Are',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'No skin tone has been assumed or pre-selected. Upload one or more photographs above or choose Manual Selection to view your personal colour profile.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  )
                else ...[
                  _RegionalAnalysisSummaryCard(result: result),
                  const SizedBox(height: AppSpacing.md),
                  HpPrimaryButton(
                    label: 'Try Colours on Your Photos',
                    leadingIcon: Icons.palette_outlined,
                    onPressed: () => Navigator.of(context)
                        .pushNamed(AppRoutes.virtualTryOn),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context)
                        .pushNamed(AppRoutes.personalColourProfile),
                    icon: const Icon(Icons.bookmarks_outlined, size: 18),
                    label: const Text('Open Full Personal Colour Profile'),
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

    final zoneIcon = switch (zone) {
      StudioPhotoZone.face => Icons.face_outlined,
      StudioPhotoZone.hand => Icons.back_hand_outlined,
      StudioPhotoZone.neck => Icons.checkroom_outlined,
    };

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppRadii.base),
                  border: Border.all(
                    color: hasPhoto
                        ? AppColors.mutedGold
                        : colorScheme.outlineVariant,
                    width: hasPhoto ? 1.4 : 1,
                  ),
                ),
                child: fileExists
                    ? Image.file(File(photoPath!), fit: BoxFit.cover)
                    : Icon(
                        hasPhoto ? Icons.check_circle_outline : zoneIcon,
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
                      hasPhoto ? 'Uploaded (original untouched)' : zone.helperText,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (hasPhoto)
                IconButton(
                  tooltip: 'Remove ${zone.label}',
                  onPressed: onRemove,
                  icon: Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: colorScheme.error,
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
                label: Text(hasPhoto ? 'Replace (Camera)' : 'Capture Photo'),
              ),
              OutlinedButton.icon(
                onPressed: onUploadPhoto,
                icon: const Icon(Icons.photo_library_outlined, size: 16),
                label: Text(hasPhoto ? 'Replace (Gallery)' : 'Upload Photo'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RegionalAnalysisSummaryCard extends StatelessWidget {
  const _RegionalAnalysisSummaryCard({required this.result});

  final SkinAnalysisResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      backgroundColor: colorScheme.surfaceContainer,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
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
                      result.confidence.label.toUpperCase(),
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
          const Divider(),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Regional Breakdown (Face · Hand · Neck)',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final region in result.regionalAnalyses) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (region.sampledColor != null) ...[
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: region.sampledColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                      ],
                      Expanded(
                        child: Text(
                          region.zone.label,
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                      Text(
                        region.provided
                            ? (region.estimatedDepth != null
                                ? '${region.estimatedDepth!.label} · ${region.estimatedUndertone?.label ?? ''}'
                                : 'Retake Suggested')
                            : 'Not provided',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: region.needsBetterPhoto
                              ? colorScheme.error
                              : colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    region.needsBetterPhoto
                        ? region.qualityWarning!
                        : region.characteristics,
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
