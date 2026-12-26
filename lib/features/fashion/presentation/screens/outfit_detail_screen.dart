import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/video/hp_video_player.dart';
import '../../../../core/video/video_catalog.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/entities/fashion_entities.dart';
import '../state/fashion_controller.dart';

/// Feature 5: Complete Outfit Details screen displaying outfit image,
/// clothing pieces, suggested colours, occasion, styling explanation,
/// accessories and footwear, and favourite toggle.
class OutfitDetailScreen extends StatelessWidget {
  const OutfitDetailScreen({
    super.key,
    required this.outfit,
  });

  final OutfitLook outfit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final fashion = FashionScope.of(context);
    final isSaved = fashion.isSaved(outfit.id);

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

                // Editorial Outfit Image
                ClipRRect(
                  borderRadius: AppRadii.cardLarge,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.mutedGold,
                        width: 1,
                      ),
                      borderRadius: AppRadii.cardLarge,
                    ),
                    child: AspectRatio(
                      aspectRatio: 4 / 3,
                      child: Image.asset(
                        outfit.imageAsset,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: colorScheme.surfaceContainer,
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.checkroom_outlined,
                            size: 40,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Category & Occasion Pills
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    _TagPill(
                      label: outfit.category.label,
                      isPrimary: true,
                    ),
                    _TagPill(
                      label: outfit.occasion,
                      isPrimary: false,
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.md),

                Text(
                  outfit.title,
                  style: theme.textTheme.displayLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  outfit.stylingExplanation,
                  style: theme.textTheme.bodyLarge,
                ),

                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    border: Border.all(
                      color: colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.spa_outlined,
                        size: 18,
                        color: colorScheme.secondary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          outfit.comfortNote,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Styling & Drape Video Walkthrough
                Text(
                  'Styling & Drape Video',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                HpVideoPlayer(
                  media: VideoCatalog.forFashionOutfit(outfit),
                ),

                const SizedBox(height: AppSpacing.xl),

                // Clothing Pieces Card
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Clothing Pieces',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      for (var i = 0; i < outfit.pieces.length; i++) ...[
                        if (i > 0) ...[
                          const SizedBox(height: AppSpacing.sm),
                          const Divider(),
                          const SizedBox(height: AppSpacing.sm),
                        ],
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                outfit.pieces[i].name,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Text(
                              outfit.pieces[i].role,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colorScheme.secondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Suggested Colours Card
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Suggested Colours',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: outfit.suggestedColours.map((swatch) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                right: AppSpacing.xs,
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: swatch.color,
                                      borderRadius:
                                          BorderRadius.circular(AppRadii.base),
                                      border: Border.all(
                                        color: colorScheme.outlineVariant,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    swatch.name,
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      fontSize: 11,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Accessories & Footwear Card
                HpCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Accessories & Footwear',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      for (var i = 0;
                          i < outfit.accessoriesAndFootwear.length;
                          i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.sm),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Icon(
                                Icons.diamond_outlined,
                                size: 15,
                                color: colorScheme.secondary,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                outfit.accessoriesAndFootwear[i],
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                HpPrimaryButton(
                  label: isSaved ? 'Remove from Saved' : 'Save to Favourites',
                  leadingIcon:
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                  onPressed: () async {
                    await fashion.toggleSaved(outfit.id);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            isSaved
                                ? 'Removed "${outfit.title}" from saved outfits.'
                                : 'Saved "${outfit.title}" to your lookbook.',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({
    required this.label,
    required this.isPrimary,
  });

  final String label;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: isPrimary
            ? colorScheme.primary
            : colorScheme.surfaceContainerLow,
        borderRadius: AppRadii.pill,
        border: Border.all(
          color: isPrimary ? colorScheme.primary : colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: isPrimary
              ? colorScheme.onPrimary
              : colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
