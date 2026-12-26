import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/skin_colour_entities.dart';

/// Full-bleed horizontally scrollable category navigation bar for Colour Studio.
/// Ensures zero clipped labels, smooth scrolling, clear active highlight,
/// and automatic centering of the selected tab across all screen widths.
class StudioCategoryBar extends StatefulWidget {
  const StudioCategoryBar({
    super.key,
    required this.activeCategory,
    required this.onSelect,
  });

  final TryOnCategory activeCategory;
  final ValueChanged<TryOnCategory> onSelect;

  @override
  State<StudioCategoryBar> createState() => _StudioCategoryBarState();
}

class _StudioCategoryBarState extends State<StudioCategoryBar> {
  final Map<TryOnCategory, GlobalKey> _itemKeys = {
    for (final c in TryOnCategory.values) c: GlobalKey(),
  };

  IconData _iconFor(TryOnCategory category) {
    return switch (category) {
      TryOnCategory.clothing => Icons.checkroom_outlined,
      TryOnCategory.lipstick => Icons.brush_outlined,
      TryOnCategory.blush => Icons.wb_sunny_outlined,
      TryOnCategory.eyeshadow => Icons.visibility_outlined,
      TryOnCategory.nailPolish => Icons.back_hand_outlined,
      TryOnCategory.jewellery => Icons.diamond_outlined,
    };
  }

  void _scrollActiveIntoView(TryOnCategory category) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _itemKeys[category]?.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: 0.35,
        );
      }
    });
  }

  @override
  void didUpdateWidget(covariant StudioCategoryBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeCategory != widget.activeCategory) {
      _scrollActiveIntoView(widget.activeCategory);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageMargin,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          for (var i = 0; i < TryOnCategory.values.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.sm),
            Builder(
              builder: (context) {
                final category = TryOnCategory.values[i];
                final isSelected = category == widget.activeCategory;
                return KeyedSubtree(
                  key: _itemKeys[category],
                  child: Material(
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.surfaceContainerLowest,
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.mutedGold
                            : colorScheme.outlineVariant,
                        width: isSelected ? 1.4 : 1,
                      ),
                    ),
                    child: InkWell(
                      customBorder: const StadiumBorder(),
                      onTap: () {
                        widget.onSelect(category);
                        _scrollActiveIntoView(category);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md + 2,
                          vertical: AppSpacing.sm + 2,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _iconFor(category),
                              size: 16,
                              color: isSelected
                                  ? colorScheme.onPrimary
                                  : colorScheme.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs + 2),
                            Text(
                              category.label,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurface,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
