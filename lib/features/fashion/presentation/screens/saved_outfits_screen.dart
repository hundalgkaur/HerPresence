import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../domain/entities/fashion_entities.dart';
import '../state/fashion_controller.dart';
import '../widgets/fashion_state_view.dart';
import '../widgets/outfit_card.dart';

/// Feature 6: Saved Outfits / Favourites Collection screen.
class SavedOutfitsScreen extends StatelessWidget {
  const SavedOutfitsScreen({super.key});

  void _openOutfit(BuildContext context, OutfitLook look) {
    FashionScope.of(context).recordView(look.id);
    Navigator.of(context).pushNamed(
      AppRoutes.outfitDetail,
      arguments: look,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final fashion = FashionScope.of(context);
    final savedOutfits = fashion.savedOutfits;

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
                const SizedBox(height: AppSpacing.xl),

                Text(
                  'YOUR LOOKBOOK',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Saved Outfits',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  savedOutfits.isEmpty
                      ? 'Save looks you love to build your personal wardrobe capsule.'
                      : '${savedOutfits.length} curated ${savedOutfits.length == 1 ? 'look' : 'looks'} saved locally.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                if (savedOutfits.isEmpty)
                  FashionEmptyStateCard(
                    icon: Icons.bookmark_border,
                    title: 'No saved outfits yet',
                    message:
                        'Explore our Western, Formal, Smart Casual, Traditional Indian, Party, and Wedding collections and bookmark your favourites.',
                    actionLabel: 'Explore Outfits',
                    onAction: () => Navigator.of(context).maybePop(),
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < savedOutfits.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.md),
                        OutfitCard(
                          outfit: savedOutfits[i],
                          isSaved: true,
                          onToggleSave: () async {
                            final removed = savedOutfits[i];
                            await fashion.toggleSaved(removed.id);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Removed "${removed.title}" from Saved Outfits.',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                  action: SnackBarAction(
                                    label: 'Undo',
                                    onPressed: () =>
                                        fashion.toggleSaved(removed.id),
                                  ),
                                ),
                              );
                          },
                          onTap: () => _openOutfit(context, savedOutfits[i]),
                        ),
                      ],
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
