import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../state/grooming_controller.dart';
import '../widgets/grooming_state_view.dart';

/// Feature 8: Saved Beauty Tips collection screen.
class SavedBeautyTipsScreen extends StatelessWidget {
  const SavedBeautyTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final grooming = GroomingScope.of(context);
    final savedTips = grooming.savedTips;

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
                  'SAVED NOTES',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Saved Beauty Tips',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  savedTips.isEmpty
                      ? 'Bookmark beauty, skincare, or grooming tips to keep them close.'
                      : '${savedTips.length} saved ${savedTips.length == 1 ? 'tip' : 'tips'} stored locally.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                if (savedTips.isEmpty)
                  GroomingEmptyStateCard(
                    icon: Icons.bookmark_border,
                    title: 'No saved beauty tips yet',
                    message:
                        'Tap the bookmark icon on your daily tip or any grooming lesson to save takeaways here.',
                    actionLabel: 'Back to Grooming Studio',
                    onAction: () => Navigator.of(context).maybePop(),
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < savedTips.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.md),
                        HpCard(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      savedTips[i].categoryLabel.toUpperCase(),
                                      style:
                                          theme.textTheme.labelSmall?.copyWith(
                                        color: colorScheme.secondary,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Remove saved tip',
                                    onPressed: () async {
                                      final tip = savedTips[i];
                                      await grooming.toggleTipSaved(tip.id);
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(context)
                                        ..hideCurrentSnackBar()
                                        ..showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Removed "${tip.title}" from Saved Tips.',
                                            ),
                                            behavior: SnackBarBehavior.floating,
                                            action: SnackBarAction(
                                              label: 'Undo',
                                              onPressed: () =>
                                                  grooming.toggleTipSaved(
                                                tip.id,
                                              ),
                                            ),
                                          ),
                                        );
                                    },
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                    icon: Icon(
                                      Icons.bookmark,
                                      size: 20,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                savedTips[i].title,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                savedTips[i].content,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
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
