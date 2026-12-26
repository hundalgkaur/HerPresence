import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/academy_entities.dart';
import '../state/academy_controller.dart';

/// Feature 4: Interactive Real-Life Practice Scenarios screen.
class RealLifePracticeScreen extends StatelessWidget {
  const RealLifePracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final academy = AcademyScope.of(context);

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
                  'INTERACTIVE PRACTICE · ${academy.practicedScenariosCount}/${academy.scenarios.length} PRACTICED',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Real-Life Practice',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Read each everyday situation, select a response, and explore why calm, composed habits build natural presence.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                for (var i = 0; i < academy.scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.lg),
                  _ScenarioCard(
                    scenario: academy.scenarios[i],
                    selectedOptionId: academy
                        .selectedOptionForScenario(academy.scenarios[i].id),
                    onSelectOption: (optionId) => academy.selectScenarioOption(
                      academy.scenarios[i].id,
                      optionId,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.scenario,
    required this.selectedOptionId,
    required this.onSelectOption,
  });

  final PracticeScenario scenario;
  final String? selectedOptionId;
  final ValueChanged<String> onSelectOption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    ScenarioOption? chosenOption;
    if (selectedOptionId != null) {
      for (final opt in scenario.options) {
        if (opt.id == selectedOptionId) {
          chosenOption = opt;
          break;
        }
      }
    }

    return HpCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            scenario.contextTag.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.secondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            scenario.title,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            scenario.situation,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          for (var i = 0; i < scenario.options.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            _ScenarioOptionButton(
              option: scenario.options[i],
              isSelected: scenario.options[i].id == selectedOptionId,
              onTap: () => onSelectOption(scenario.options[i].id),
            ),
          ],

          if (chosenOption != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: chosenOption.isRecommended
                    ? AppColors.champagneTint
                    : colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadii.md),
                border: Border.all(
                  color: chosenOption.isRecommended
                      ? AppColors.mutedGold
                      : colorScheme.outlineVariant,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        chosenOption.isRecommended
                            ? Icons.check_circle_outline
                            : Icons.lightbulb_outline,
                        size: 16,
                        color: chosenOption.isRecommended
                            ? AppColors.success
                            : colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          chosenOption.isRecommended
                              ? 'Composed & Confident Choice'
                              : 'Coaching Insight',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: chosenOption.isRecommended
                                ? AppColors.success
                                : colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    chosenOption.explanation,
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
    );
  }
}

class _ScenarioOptionButton extends StatelessWidget {
  const _ScenarioOptionButton({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final ScenarioOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: isSelected
          ? colorScheme.primary.withValues(alpha: 0.08)
          : colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(
              color:
                  isSelected ? colorScheme.primary : colorScheme.outlineVariant,
              width: isSelected ? 1.4 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  option.label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
