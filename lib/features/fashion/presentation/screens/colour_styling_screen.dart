import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../domain/entities/fashion_entities.dart';
import '../state/fashion_controller.dart';
import '../widgets/colour_palette_card.dart';
import '../widgets/fashion_state_view.dart';

/// Feature 4: Colour Styling Screen covering colour combinations, neutral palettes,
/// outfit matching, and occasion-based colours.
class ColourStylingScreen extends StatefulWidget {
  const ColourStylingScreen({super.key});

  @override
  State<ColourStylingScreen> createState() => _ColourStylingScreenState();
}

class _ColourStylingScreenState extends State<ColourStylingScreen> {
  ColourGuideType? _selectedType;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final fashion = FashionScope.of(context);

    final guides = _selectedType == null
        ? fashion.colourGuides
        : fashion.colourGuides
            .where((g) => g.type == _selectedType)
            .toList();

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
                  'PALETTE HARMONY',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Colour Styling',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Explore timeless colour combinations, neutral foundations, outfit matching principles, and occasion-ready palettes.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Pillar Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterPill(
                        label: 'All',
                        isSelected: _selectedType == null,
                        onTap: () => setState(() => _selectedType = null),
                      ),
                      for (final type in ColourGuideType.values) ...[
                        const SizedBox(width: AppSpacing.sm),
                        _FilterPill(
                          label: type.label,
                          isSelected: _selectedType == type,
                          onTap: () => setState(() => _selectedType = type),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                if (guides.isEmpty)
                  const FashionEmptyStateCard(
                    icon: Icons.palette_outlined,
                    title: 'No colour guides available',
                    message: 'Select another colour category to view palettes.',
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < guides.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.md),
                        ColourPaletteCard(guide: guides[i]),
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

class _FilterPill extends StatelessWidget {
  const _FilterPill({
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
