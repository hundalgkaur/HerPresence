import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_bottom_nav_bar.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../profile/presentation/state/profile_controller.dart';
import '../../domain/entities/fashion_entities.dart';
import '../state/fashion_controller.dart';
import '../widgets/fashion_state_view.dart';
import '../widgets/outfit_card.dart';

/// 10 · Fashion Stylist — Fashion Dashboard faithfully matching Stitch
/// `FashionStylist.html`, with personalized greeting, Today's Outfit Inspiration,
/// 6 Outfit Categories, Styling Studio tools, Recently Viewed, and Saved Outfits.
class FashionStylistScreen extends StatefulWidget {
  const FashionStylistScreen({super.key});

  @override
  State<FashionStylistScreen> createState() => _FashionStylistScreenState();
}

class _FashionStylistScreenState extends State<FashionStylistScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openOutfitDetail(BuildContext context, OutfitLook look) {
    FashionScope.of(context).recordView(look.id);
    Navigator.of(context).pushNamed(
      AppRoutes.outfitDetail,
      arguments: look,
    );
  }

  void _handleBottomNavTap(BuildContext context, int index) {
    if (index == 1) return;
    if (index == 0) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
      return;
    }
    if (index == 2) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.confidenceAcademy);
      return;
    }
    if (index == 3) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.dailyChallenges);
      return;
    }
    if (index == 4) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.profile);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final profile = ProfileScope.of(context).profile;
    final fashion = FashionScope.of(context);

    final welcomeSubtitle =
        fashion.recommendationService.buildWelcomeSubtitle(profile);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Responsive.constrainBody(
          child: switch (fashion.status) {
            FashionLoadStatus.loading => const FashionLoadingView(),
            FashionLoadStatus.error => Padding(
                padding: AppSpacing.pageHorizontal,
                child: Center(
                  child: FashionErrorStateCard(
                    message: fashion.errorMessage ?? 'Please try again shortly.',
                    onRetry: fashion.loadCatalog,
                  ),
                ),
              ),
            FashionLoadStatus.ready => _buildDashboardBody(
                context: context,
                theme: theme,
                colorScheme: colorScheme,
                welcomeSubtitle: welcomeSubtitle,
                fashion: fashion,
                todaysLook: fashion.getTodaysInspiration(profile),
              ),
          },
        ),
      ),
      bottomNavigationBar: HpBottomNavBar(
        currentIndex: 1,
        onTap: (index) => _handleBottomNavTap(context, index),
      ),
    );
  }

  Widget _buildDashboardBody({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required String welcomeSubtitle,
    required FashionController fashion,
    required OutfitLook? todaysLook,
  }) {
    final filteredOutfits = fashion.filteredOutfits;
    final recentlyViewed = fashion.recentlyViewedOutfits;
    final savedOutfits = fashion.savedOutfits;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.xl,
        AppSpacing.pageMargin,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stitch Editorial Header + Saved Outfits Bookmark Button
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PERSONAL STYLING',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Fashion Stylist',
                      style: theme.textTheme.headlineLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Badge(
                isLabelVisible: savedOutfits.isNotEmpty,
                label: Text('${savedOutfits.length}'),
                backgroundColor: colorScheme.primary,
                textColor: colorScheme.onPrimary,
                child: Material(
                  color: colorScheme.surfaceContainerLow,
                  shape: CircleBorder(
                    side: BorderSide(
                      color: colorScheme.outlineVariant,
                      width: 1,
                    ),
                  ),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () =>
                        Navigator.of(context).pushNamed(AppRoutes.savedOutfits),
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.bookmark_outline,
                        size: 20,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xs),
          Text(
            welcomeSubtitle,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: AppSpacing.lg),

          // Today's Outfit Inspiration (Hero Stitch Editorial Card)
          if (todaysLook != null &&
              fashion.selectedCategory == null &&
              fashion.searchQuery.isEmpty) ...[
            OutfitCard(
              outfit: todaysLook,
              isHero: true,
              eyebrowLabel: "Today's Curated Look",
              isSaved: fashion.isSaved(todaysLook.id),
              onToggleSave: () => fashion.toggleSaved(todaysLook.id),
              onTap: () => _openOutfitDetail(context, todaysLook),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],

          // Styling Studio Quick Cards (Wardrobe Capsule / Personalized Styling / Colour Styling / Saved)
          Text(
            'Styling Studio',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StudioQuickTile(
                    icon: Icons.checkroom_outlined,
                    iconColor: colorScheme.primary,
                    title: 'Personal Fit',
                    subtitle: '7 garment guides',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.personalizedStyling),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _StudioQuickTile(
                    icon: Icons.palette_outlined,
                    iconColor: colorScheme.secondary,
                    title: 'Colour Studio',
                    subtitle: 'Palettes & harmony',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.colourStyling),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _StudioQuickTile(
                    icon: Icons.bookmark_outline,
                    iconColor: colorScheme.primary,
                    title: 'Saved Looks',
                    subtitle: '${savedOutfits.length} saved',
                    onTap: () =>
                        Navigator.of(context).pushNamed(AppRoutes.savedOutfits),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Ask Your Stylist / Filter Input Bar (from Stitch FashionStylist.html)
          Container(
            padding: const EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.xs,
              top: AppSpacing.xs,
              bottom: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              borderRadius: AppRadii.pill,
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: fashion.updateSearchQuery,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Filter by piece, colour, or occasion…',
                      hintStyle: theme.textTheme.bodyMedium,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      filled: false,
                    ),
                  ),
                ),
                if (fashion.searchQuery.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () {
                      _searchController.clear();
                      fashion.updateSearchQuery('');
                    },
                  ),
                FilledButton(
                  onPressed: () =>
                      fashion.updateSearchQuery(_searchController.text),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(64, 38),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                  ),
                  child: const Text('Find'),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Explore Fashion Categories (All + 6 Required Categories)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Explore Fashion Categories',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              if (fashion.selectedCategory != null ||
                  fashion.searchQuery.isNotEmpty)
                TextButton(
                  onPressed: () {
                    _searchController.clear();
                    fashion.clearFilters();
                  },
                  child: const Text('Reset'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _CategoryChip(
                  label: 'All',
                  isSelected: fashion.selectedCategory == null,
                  onTap: () => fashion.selectCategory(null),
                ),
                for (final category in OutfitCategory.values) ...[
                  const SizedBox(width: AppSpacing.sm),
                  _CategoryChip(
                    label: category.label,
                    isSelected: fashion.selectedCategory == category,
                    onTap: () => fashion.selectCategory(category),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Filtered Outfits Feed (with Empty State Handling)
          if (filteredOutfits.isEmpty)
            FashionEmptyStateCard(
              icon: Icons.search_off_outlined,
              title: 'No matching outfits found',
              message:
                  'Try clearing your filter or exploring another wardrobe category.',
              actionLabel: 'Show All Outfits',
              onAction: () {
                _searchController.clear();
                fashion.clearFilters();
              },
            )
          else
            Column(
              children: [
                for (var i = 0; i < filteredOutfits.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.md),
                  OutfitCard(
                    outfit: filteredOutfits[i],
                    isSaved: fashion.isSaved(filteredOutfits[i].id),
                    onToggleSave: () =>
                        fashion.toggleSaved(filteredOutfits[i].id),
                    onTap: () => _openOutfitDetail(context, filteredOutfits[i]),
                  ),
                ],
              ],
            ),

          // Recently Viewed Outfits
          if (recentlyViewed.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text(
              'Recently Viewed Outfits',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 176,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: recentlyViewed.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: AppSpacing.md),
                itemBuilder: (context, index) {
                  final look = recentlyViewed[index];
                  return _CompactHorizontalOutfitTile(
                    outfit: look,
                    onTap: () => _openOutfitDetail(context, look),
                  );
                },
              ),
            ),
          ],

          // Saved Outfits Quick Preview
          const SizedBox(height: AppSpacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Saved Outfits',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              TextButton(
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.savedOutfits),
                child: Text(
                  savedOutfits.isEmpty ? 'Open Collection' : 'View all',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (savedOutfits.isEmpty)
            const FashionEmptyStateCard(
              icon: Icons.bookmark_border,
              title: 'Your saved collection is empty',
              message:
                  'Tap the bookmark icon on any outfit card to curate your personal lookbook.',
            )
          else
            SizedBox(
              height: 176,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: savedOutfits.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: AppSpacing.md),
                itemBuilder: (context, index) {
                  final look = savedOutfits[index];
                  return _CompactHorizontalOutfitTile(
                    outfit: look,
                    onTap: () => _openOutfitDetail(context, look),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _StudioQuickTile extends StatelessWidget {
  const _StudioQuickTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HpCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: AppSpacing.xs),
          Text(
            title,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadii.pill,
      child: AnimatedContainer(
        duration: AppConstants.stateChangeDuration,
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md + 2,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary
              : colorScheme.surfaceContainerLow,
          borderRadius: AppRadii.pill,
          border: Border.all(
            color:
                isSelected ? colorScheme.primary : colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? colorScheme.onPrimary
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _CompactHorizontalOutfitTile extends StatelessWidget {
  const _CompactHorizontalOutfitTile({
    required this.outfit,
    required this.onTap,
  });

  final OutfitLook outfit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SizedBox(
      width: 168,
      child: Material(
        color: colorScheme.surfaceContainerLow,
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
                Expanded(
                  child: Image.asset(
                    outfit.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: colorScheme.surfaceContainerHigh,
                      child: const Icon(Icons.checkroom_outlined),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm + 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        outfit.title,
                        style: theme.textTheme.labelLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        outfit.category.label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
