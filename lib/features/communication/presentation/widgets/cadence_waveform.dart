import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';

/// Subtle 10-bar vocal cadence waveform matching Stitch `CommunicationCoach.html`.
class CadenceWaveform extends StatelessWidget {
  const CadenceWaveform({
    super.key,
    this.isActive = false,
  });

  final bool isActive;

  static const List<double> _idleHeights = [
    16,
    24,
    36,
    20,
    32,
    24,
    16,
    28,
    20,
    12,
  ];

  static const List<double> _activeHeights = [
    22,
    34,
    26,
    38,
    20,
    36,
    28,
    18,
    30,
    20,
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = [
      colorScheme.outlineVariant,
      AppColors.dustyRose,
      colorScheme.primary,
      AppColors.mutedGold,
      colorScheme.primary,
      AppColors.dustyRose,
      AppColors.mutedGold,
      colorScheme.primary,
      AppColors.dustyRose,
      colorScheme.outlineVariant,
    ];
    final heights = isActive ? _activeHeights : _idleHeights;

    return SizedBox(
      height: 40,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(heights.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            margin: EdgeInsets.only(
              right: index < heights.length - 1 ? AppSpacing.xs : 0,
            ),
            width: 4,
            height: heights[index],
            decoration: BoxDecoration(
              color: colors[index],
              borderRadius: AppRadii.pill,
            ),
          );
        }),
      ),
    );
  }
}
