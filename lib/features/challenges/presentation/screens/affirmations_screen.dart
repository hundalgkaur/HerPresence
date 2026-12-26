import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/challenge_entities.dart';
import '../state/challenges_controller.dart';
import '../widgets/challenges_state_view.dart';

/// Feature 5: Daily Affirmations screen covering all 6 themes + Favourites filter.
class AffirmationsScreen extends StatefulWidget {
  const AffirmationsScreen({super.key});

  @override
  State<AffirmationsScreen> createState() => _AffirmationsScreenState();
}

class _AffirmationsScreenState extends State<AffirmationsScreen> {
  AffirmationCategory? _selectedCategory;
  bool _favouritesOnly = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final challenges = ChallengesScope.of(context);

    final items = challenges.affirmations.where((item) {
      if (_favouritesOnly && !challenges.isAffirmationSaved(item.id)) {
        return false;
      }
      if (_selectedCategory != null && item.category != _selectedCategory) {
        return false;
      }
      return true;
    }).toList();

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
                  'GROUNDED SELF-TALK',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Daily Affirmations',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Save your favourite reminders on self-respect, calm confidence, communication, and healthy boundaries.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: 'All',
                        isSelected:
                            !_favouritesOnly && _selectedCategory == null,
                        onTap: () => setState(() {
                          _favouritesOnly = false;
                          _selectedCategory = null;
                        }),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _FilterChip(
                        label:
                            'Favourites (${challenges.savedAffirmations.length})',
                        isSelected: _favouritesOnly,
                        onTap: () => setState(() {
                          _favouritesOnly = true;
                          _selectedCategory = null;
                        }),
                      ),
                      for (final category in AffirmationCategory.values) ...[
                        const SizedBox(width: AppSpacing.sm),
                        _FilterChip(
                          label: category.label,
                          isSelected:
                              !_favouritesOnly && _selectedCategory == category,
                          onTap: () => setState(() {
                            _favouritesOnly = false;
                            _selectedCategory = category;
                          }),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                if (items.isEmpty)
                  ChallengesEmptyStateCard(
                    icon: Icons.favorite_border,
                    title: 'No favourite affirmations yet',
                    message:
                        'Tap the heart icon on any affirmation to build your personal collection.',
                    actionLabel: 'Browse All Affirmations',
                    onAction: () => setState(() {
                      _favouritesOnly = false;
                      _selectedCategory = null;
                    }),
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.md),
                        Builder(
                          builder: (context) {
                            final item = items[i];
                            final isSaved =
                                challenges.isAffirmationSaved(item.id);
                            return HpCard(
                              backgroundColor: isSaved
                                  ? colorScheme.surfaceContainer
                                  : colorScheme.surfaceContainerLow,
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.category.label.toUpperCase(),
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: colorScheme.secondary,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: isSaved
                                            ? 'Remove favourite affirmation'
                                            : 'Save favourite affirmation',
                                        onPressed: () => challenges
                                            .toggleAffirmationSaved(item.id),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 32,
                                          minHeight: 32,
                                        ),
                                        icon: Icon(
                                          isSaved
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          size: 20,
                                          color: isSaved
                                              ? colorScheme.primary
                                              : colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text(
                                    '“${item.text}”',
                                    style:
                                        theme.textTheme.headlineMedium?.copyWith(
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                  if (isSaved) ...[
                                    const SizedBox(height: AppSpacing.sm),
                                    Text(
                                      'Saved to Favourites',
                                      style:
                                          theme.textTheme.labelMedium?.copyWith(
                                        color: AppColors.mutedGold,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          },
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

class _FilterChip extends StatelessWidget {
  const _FilterChip({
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
