import 'package:flutter/material.dart';

import '../../app/theme/app_spacing.dart';

/// Semicircular architectural arch frame for editorial photography,
/// matching the Stitch Welcome and Onboarding screens.
class HpArchImageFrame extends StatelessWidget {
  const HpArchImageFrame({
    super.key,
    required this.assetPath,
    required this.aspectRatio,
    required this.borderColor,
    this.maxWidth,
    this.alignment = Alignment.center,
  });

  final String assetPath;
  final double aspectRatio;
  final Color borderColor;
  final double? maxWidth;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    const outerRadius = BorderRadius.only(
      topLeft: Radius.circular(999),
      topRight: Radius.circular(999),
      bottomLeft: Radius.circular(AppRadii.lg),
      bottomRight: Radius.circular(AppRadii.lg),
    );

    const innerRadius = BorderRadius.only(
      topLeft: Radius.circular(999),
      topRight: Radius.circular(999),
      bottomLeft: Radius.circular(AppRadii.md),
      bottomRight: Radius.circular(AppRadii.md),
    );

    Widget content = Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: outerRadius,
        border: Border.all(color: borderColor, width: 1),
      ),
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: ClipRRect(
          borderRadius: innerRadius,
          child: Container(
            color: colorScheme.surfaceContainer,
            child: Image.asset(
              assetPath,
              fit: BoxFit.cover,
              alignment: alignment,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(
                    Icons.image_outlined,
                    color: colorScheme.onSurfaceVariant,
                    size: 32,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );

    if (maxWidth != null) {
      content = ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth!),
        child: content,
      );
    }

    return content;
  }
}
