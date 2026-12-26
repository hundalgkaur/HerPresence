import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/communication_entities.dart';
import '../state/communication_controller.dart';

/// Feature 6: Interactive Conversation Simulator with communication-style feedback.
class ConversationSimulatorScreen extends StatelessWidget {
  const ConversationSimulatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final coach = CommunicationScope.of(context);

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
                  'CONVERSATION SIMULATOR · ${coach.completedScenariosCount}/${coach.totalScenariosCount} PRACTICED',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Conversation Practice',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Choose how you would respond in each realistic situation to see communication-style feedback and coaching insights.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.xl),

                for (var i = 0; i < coach.scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.lg),
                  _ConversationScenarioCard(
                    scenario: coach.scenarios[i],
                    selectedOptionId:
                        coach.selectedOptionForScenario(coach.scenarios[i].id),
                    onSelectOption: (optId) => coach.selectScenarioOption(
                      coach.scenarios[i].id,
                      optId,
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

class _ConversationScenarioCard extends StatelessWidget {
  const _ConversationScenarioCard({
    required this.scenario,
    required this.selectedOptionId,
    required this.onSelectOption,
  });

  final ConversationScenario scenario;
  final String? selectedOptionId;
  final ValueChanged<String> onSelectOption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    ConversationResponseOption? selected;
    if (selectedOptionId != null) {
      for (final opt in scenario.options) {
        if (opt.id == selectedOptionId) {
          selected = opt;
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
            scenario.categoryTag.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.secondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            scenario.title,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            scenario.context,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),

          // Dialogue Bubble
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(AppRadii.md),
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: Text(
              scenario.speakerLine,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          for (var i = 0; i < scenario.options.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.sm),
            _ResponseChoiceTile(
              option: scenario.options[i],
              isSelected: scenario.options[i].id == selectedOptionId,
              onTap: () => onSelectOption(scenario.options[i].id),
            ),
          ],

          if (selected != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: selected.isRecommended
                    ? AppColors.champagneTint
                    : colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadii.md),
                border: Border.all(
                  color: selected.isRecommended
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
                        selected.isRecommended
                            ? Icons.check_circle_outline
                            : Icons.lightbulb_outline,
                        size: 16,
                        color: selected.isRecommended
                            ? AppColors.success
                            : colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          'Style: ${selected.communicationStyle}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: selected.isRecommended
                                ? AppColors.success
                                : colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    selected.explanation,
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

class _ResponseChoiceTile extends StatelessWidget {
  const _ResponseChoiceTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final ConversationResponseOption option;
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
                  option.responseText,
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
