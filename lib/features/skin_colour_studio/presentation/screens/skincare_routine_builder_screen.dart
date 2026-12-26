import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../state/skin_colour_controller.dart';

/// Feature 5: Skincare Routine Builder.
/// Allows users to follow, check off, and customize Morning Skincare,
/// Evening Skincare, Hand-Care, and Weekly Self-Care routines.
class SkincareRoutineBuilderScreen extends StatefulWidget {
  const SkincareRoutineBuilderScreen({super.key});

  @override
  State<SkincareRoutineBuilderScreen> createState() =>
      _SkincareRoutineBuilderScreenState();
}

class _SkincareRoutineBuilderScreenState
    extends State<SkincareRoutineBuilderScreen> {
  SkincareRoutineType _selectedRoutine = SkincareRoutineType.morning;

  Future<void> _openAddStepSheet(
    BuildContext context,
    SkinColourController studio,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl)),
      ),
      builder: (_) => _AddRoutineStepSheet(
        routineType: _selectedRoutine,
        onSave: (title, detail) => studio.addCustomRoutineStep(
          routineType: _selectedRoutine,
          title: title,
          detail: detail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final steps = studio.stepsForRoutine(_selectedRoutine);
    final completed = studio.completedCountForRoutine(_selectedRoutine);
    final progress = studio.progressForRoutine(_selectedRoutine);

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
                const SizedBox(height: AppSpacing.lg),

                Text(
                  'CALM DAILY & WEEKLY RITUALS',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Skincare Routine Builder',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Check off your morning, evening, hand-care, and weekly self-care habits — and add custom steps tailored to your routine.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Routine Category Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: SkincareRoutineType.values.map((type) {
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        child: ChoiceChip(
                          label: Text(type.label),
                          selected: _selectedRoutine == type,
                          onSelected: (_) =>
                              setState(() => _selectedRoutine = type),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Routine Progress Card
                HpCard(
                  backgroundColor: colorScheme.surfaceContainer,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _selectedRoutine.label,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            '$completed / ${steps.length} done',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ClipRRect(
                        borderRadius: AppRadii.pill,
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.mutedGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Interactive Checklist Steps
                HpCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (var i = 0; i < steps.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        CheckboxListTile(
                          value: studio.isRoutineStepCompleted(steps[i].id),
                          onChanged: (_) =>
                              studio.toggleRoutineStepCompleted(steps[i].id),
                          activeColor: colorScheme.primary,
                          title: Text(
                            steps[i].title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontSize: 15,
                              decoration:
                                  studio.isRoutineStepCompleted(steps[i].id)
                                      ? TextDecoration.lineThrough
                                      : null,
                            ),
                          ),
                          subtitle: Text(
                            steps[i].detail,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 13,
                            ),
                          ),
                          secondary: steps[i].isCustom
                              ? IconButton(
                                  tooltip: 'Delete custom step',
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 18,
                                  ),
                                  onPressed: () =>
                                      studio.removeCustomRoutineStep(
                                    steps[i].id,
                                  ),
                                )
                              : null,
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                OutlinedButton.icon(
                  onPressed: () => _openAddStepSheet(context, studio),
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                  label: Text('Add Step to ${_selectedRoutine.label}'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddRoutineStepSheet extends StatefulWidget {
  const _AddRoutineStepSheet({
    required this.routineType,
    required this.onSave,
  });

  final SkincareRoutineType routineType;
  final Future<void> Function(String title, String detail) onSave;

  @override
  State<_AddRoutineStepSheet> createState() => _AddRoutineStepSheetState();
}

class _AddRoutineStepSheetState extends State<_AddRoutineStepSheet> {
  final _titleController = TextEditingController();
  final _detailController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;
    await widget.onSave(title, _detailController.text.trim());
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.xl,
          AppSpacing.xl,
          MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Add to ${widget.routineType.label}',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Step title',
                hintText: 'e.g., Apply hydrating mist',
              ),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _detailController,
              decoration: const InputDecoration(
                labelText: 'Gentle note (optional)',
                hintText: 'e.g., Before moisturizer on damp skin',
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: _submit,
              child: const Text('Save Routine Step'),
            ),
          ],
        ),
      ),
    );
  }
}
