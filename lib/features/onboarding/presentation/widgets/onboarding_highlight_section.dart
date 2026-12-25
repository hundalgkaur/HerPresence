import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/onboarding_slide.dart';

/// Tactile feature highlight cards shown on the 3 Stitch onboarding screens.
class OnboardingHighlightSection extends StatelessWidget {
  const OnboardingHighlightSection({
    super.key,
    required this.highlights,
  });

  final List<OnboardingHighlight> highlights;

  @override
  Widget build(BuildContext context) {
    if (highlights.length == 1) {
      return _WideHighlightCard(highlight: highlights.first);
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < highlights.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _CompactHighlightCard(highlight: highlights[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _WideHighlightCard extends StatelessWidget {
  const _WideHighlightCard({required this.highlight});

  final OnboardingHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(highlight.title, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(highlight.subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: Icon(
              highlight.icon,
              size: 20,
              color: highlight.useSecondaryAccent
                  ? colorScheme.secondary
                  : colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactHighlightCard extends StatelessWidget {
  const _CompactHighlightCard({required this.highlight});

  final OnboardingHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: Icon(
              highlight.icon,
              size: 18,
              color: highlight.useSecondaryAccent
                  ? colorScheme.secondary
                  : colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(highlight.title, style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(highlight.subtitle, style: theme.textTheme.bodyMedium),
            ],
          ),
        ],
      ),
    );
  }
}
