import 'package:flutter/material.dart';

import '../../app/theme/app_spacing.dart';

/// Reusable hairline-bordered tonal card matching Stitch `DESIGN.md`.
class HpCard extends StatelessWidget {
  const HpCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.backgroundColor,
    this.borderRadius = AppRadii.card,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final BorderRadius borderRadius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedColor = backgroundColor ?? colorScheme.surfaceContainerLow;

    final cardContent = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: resolvedColor,
        borderRadius: borderRadius,
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: child,
    );

    if (onTap == null) {
      return cardContent;
    }

    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: cardContent,
      ),
    );
  }
}
