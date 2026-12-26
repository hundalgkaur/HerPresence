import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/fashion_entities.dart';

/// Reusable Stitch-styled outfit card displaying image, occasion, pieces,
/// suggested colour swatches, styling explanation, accessories, and favourite toggle.
class OutfitCard extends StatelessWidget {
  const OutfitCard({
    super.key,
    required this.outfit,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
    this.eyebrowLabel,
    this.isHero = false,
  });

  final OutfitLook outfit;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;
  final String? eyebrowLabel;
  final bool isHero;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final displayedPieces =
        isHero ? outfit.pieces.take(3).toList() : outfit.pieces.take(2).toList();

    return Material(
      color: isHero
          ? colorScheme.surfaceContainer
          : colorScheme.surfaceContainerLow,
      borderRadius: AppRadii.card,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: AppRadii.card,
            border: Border.all(color: colorScheme.outlineVariant, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Editorial Outfit Image + Occasion Pill + Bookmark Button
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: isHero ? 4 / 3 : 16 / 10,
                    child: Image.asset(
                      outfit.imageAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: colorScheme.surfaceContainerHigh,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.checkroom_outlined,
                          size: 32,
                          color: colorScheme.onSurfaceVariant,
                        ),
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
                        color: colorScheme.surface.withValues(alpha: 0.92),
                        borderRadius: AppRadii.pill,
                        border: Border.all(
                          color: colorScheme.outlineVariant,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        outfit.category.label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurface,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: Semantics(
                      button: true,
                      label: isSaved
                          ? 'Remove ${outfit.title} from saved outfits'
                          : 'Save ${outfit.title} to favourites',
                      child: Material(
                        color: colorScheme.surface.withValues(alpha: 0.92),
                        shape: CircleBorder(
                          side: BorderSide(
                            color: colorScheme.outlineVariant,
                            width: 1,
                          ),
                        ),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: onToggleSave,
                          child: SizedBox(
                            width: 36,
                            height: 36,
                            child: Icon(
                              isSaved ? Icons.bookmark : Icons.bookmark_border,
                              size: 18,
                              color: isSaved
                                  ? colorScheme.primary
                                  : colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Editorial Content Breakdown
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                eyebrowLabel ?? outfit.occasion,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colorScheme.secondary,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                outfit.title,
                                style: theme.textTheme.headlineMedium,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        // Suggested Colour Harmony Swatches
                        Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.xs),
                          child: Wrap(
                            spacing: AppSpacing.xs,
                            children: outfit.suggestedColours.map((swatch) {
                              return Tooltip(
                                message: swatch.name,
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    color: swatch.color,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: colorScheme.outlineVariant,
                                      width: 1,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      outfit.stylingExplanation,
                      style: theme.textTheme.bodyMedium,
                      maxLines: isHero ? 3 : 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: AppSpacing.md),
                    const Divider(),
                    const SizedBox(height: AppSpacing.sm),

                    // Clothing Pieces Breakdown
                    for (var i = 0; i < displayedPieces.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              displayedPieces[i].name,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            displayedPieces[i].role,
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: AppSpacing.sm),
                    // Accessories & Footwear preview
                    Row(
                      children: [
                        Icon(
                          Icons.diamond_outlined,
                          size: 14,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            outfit.accessoriesAndFootwear.first,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: colorScheme.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
