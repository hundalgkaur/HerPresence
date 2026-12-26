import 'package:flutter/material.dart';

import '../../app/theme/app_spacing.dart';
import '../constants/app_constants.dart';
import 'hp_starburst.dart';

/// Compact editorial masthead (`✦ HerPresence`) with optional circular back button.
class HpBrandHeader extends StatelessWidget {
  const HpBrandHeader({
    super.key,
    this.showBackButton = false,
    this.onBack,
  });

  final bool showBackButton;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final brandTitle = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const HpStarburst(size: 16),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            AppConstants.appName,
            style: theme.textTheme.headlineMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    if (!showBackButton) {
      return Center(child: brandTitle);
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Material(
          color: colorScheme.surfaceContainerLow,
          shape: CircleBorder(
            side: BorderSide(color: colorScheme.outlineVariant, width: 1),
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onBack ?? () => Navigator.of(context).maybePop(),
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(
                Icons.arrow_back,
                size: 20,
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(child: Center(child: brandTitle)),
        const SizedBox(width: 40, height: 40),
      ],
    );
  }
}
