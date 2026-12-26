import 'package:flutter/material.dart';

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

/// Personal Colour Profile Report & Personal Colour Lookbook.
/// Displays an honest empty state if no analysis or manual selection has been
/// performed yet — never fabricating a skin tone from profile defaults.
class PersonalColourProfileScreen extends StatelessWidget {
  const PersonalColourProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final report = studio.analysisResult;

    final savedClothing =
        studio.savedSwatchesForCategory(TryOnCategory.clothing);
    final savedLipsticks =
        studio.savedSwatchesForCategory(TryOnCategory.lipstick);
    final savedBlush = studio.savedSwatchesForCategory(TryOnCategory.blush);
    final savedEyeshadow =
        studio.savedSwatchesForCategory(TryOnCategory.eyeshadow);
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
                  'PERSONAL COLOUR PROFILE & LOOKBOOK',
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
                  'Independent regional skin analysis, recommended colours that harmonize with your natural complexion, and your saved favourites.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                if (report == null) ...[
                  // Honest Empty State (Section 1: never auto-select skin tone!)
                  HpCard(
                    backgroundColor: colorScheme.surfaceContainer,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Icon(
                          Icons.palette_outlined,
                          size: 36,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Personal Colour Profile Not Set Yet',
                          style: theme.textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Upload optional Face, Hand, or Neck photographs — or select your skin depth and undertone manually — to generate your tailored colour profile.',
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        HpPrimaryButton(
                          label: 'Start Personal Colour Analysis',
                          onPressed: () => Navigator.of(context)
                              .pushNamed(AppRoutes.skinToneScanner),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  _FullReportSection(report: report, studio: studio),
                ],

                const SizedBox(height: AppSpacing.xl),

                // Personal Colour Lookbook (always accessible for saved shades)
                Text(
                  'Personal Colour Lookbook',
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Your saved clothing, lipstick, blush, eyeshadow, nail polish, jewellery swatches, and colour combinations.',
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
                  title: 'Saved Blush Shades',
                  swatches: savedBlush,
                  onRemove: (id) => studio.toggleSwatchSaved(id),
                ),
                const SizedBox(height: AppSpacing.sm),
                _SavedSwatchGroup(
                  title: 'Saved Eyeshadow Shades',
                  swatches: savedEyeshadow,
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
                  title: 'Saved Jewellery Metals',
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
                          'Open Virtual Colour Try-On Studio to test shades on your own photographs and save combinations here.',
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
                  title: 'Celebrating Your Natural Complexion',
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

class _FullReportSection extends StatelessWidget {
  const _FullReportSection({
    required this.report,
    required this.studio,
  });

  final SkinAnalysisResult report;
  final SkinColourController studio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final handUndertone =
        report.analysisForZone(StudioPhotoZone.hand)?.estimatedUndertone ??
            report.undertone;
    final neckUndertone =
        report.analysisForZone(StudioPhotoZone.neck)?.estimatedUndertone ??
            report.undertone;

    final suggestedClothing = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.clothing,
      undertone: neckUndertone,
    );
    final suggestedLips = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.lipstick,
      undertone: report.undertone,
    );
    final suggestedNails = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.nailPolish,
      undertone: handUndertone,
    );
    final suggestedJewellery = studio.analysisService.recommendedSwatchesFor(
      catalog: studio.catalog,
      category: TryOnCategory.jewellery,
      undertone: report.undertone,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Overall Approximate Undertone Card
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
                          report.confidence.label.toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.secondary,
                          ),
                        ),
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
              if (report.faceNeckRelationship.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                const Divider(),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Face & Neck Relationship',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  report.faceNeckRelationship,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Separate Regional Cards: Face, Hand, Neck
        for (final region in report.regionalAnalyses) ...[
          HpCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (region.sampledColor != null) ...[
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: region.sampledColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.mutedGold),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    Expanded(
                      child: Text(
                        region.zone.label,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    Text(
                      region.provided && region.estimatedDepth != null
                          ? '${region.estimatedDepth!.label} · ${region.estimatedUndertone?.label ?? ''}'
                          : (region.provided ? 'Retake Suggested' : 'Not provided'),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: region.needsBetterPhoto
                            ? colorScheme.error
                            : colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  region.needsBetterPhoto
                      ? region.qualityWarning!
                      : region.characteristics,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  region.guidanceNote,
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],

        const SizedBox(height: AppSpacing.md),

        // Section 3 Required Card: "Colours that complement your natural complexion"
        EthicalGuidanceBanner(
          title: 'Colours that complement your natural complexion',
          body: report.complimentComplexionNarrative,
          icon: Icons.auto_awesome_outlined,
        ),

        const SizedBox(height: AppSpacing.lg),

        _PaletteSectionCard(
          title: 'Recommended Clothing Colours',
          swatches: suggestedClothing,
          studio: studio,
        ),
        const SizedBox(height: AppSpacing.md),
        _PaletteSectionCard(
          title: 'Recommended Lipstick Colours',
          swatches: suggestedLips,
          studio: studio,
        ),
        const SizedBox(height: AppSpacing.md),
        _PaletteSectionCard(
          title: 'Recommended Nail Polish Colours',
          swatches: suggestedNails,
          studio: studio,
        ),
        const SizedBox(height: AppSpacing.md),
        _PaletteSectionCard(
          title: 'Recommended Jewellery Metals',
          swatches: suggestedJewellery,
          studio: studio,
        ),
      ],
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
              'None saved yet — tap any heart icon in Virtual Try-On.',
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
