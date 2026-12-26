import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/entities/challenge_entities.dart';
import '../state/challenges_controller.dart';
import '../widgets/challenges_state_view.dart';

/// Feature 4: Private Personal Growth Journal with local persistence (create, edit, delete).
class GrowthJournalScreen extends StatelessWidget {
  const GrowthJournalScreen({super.key});

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _openJournalEditor(
    BuildContext context, {
    JournalEntry? existing,
  }) async {
    final challenges = ChallengesScope.of(context);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl)),
      ),
      builder: (_) => _JournalEditorSheet(
        challenges: challenges,
        existing: existing,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final challenges = ChallengesScope.of(context);
    final entries = challenges.journalEntries;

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
                  'PRIVATE & LOCAL',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Personal Growth Journal',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Reflect calmly on daily progress. Your reflections stay private and stored locally on your device.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                HpPrimaryButton(
                  label: 'New Journal Entry',
                  leadingIcon: Icons.edit_outlined,
                  onPressed: () => _openJournalEditor(context),
                ),

                const SizedBox(height: AppSpacing.xl),

                if (entries.isEmpty)
                  ChallengesEmptyStateCard(
                    icon: Icons.book_outlined,
                    title: 'Your journal is ready',
                    message:
                        'Capture what went well today, what stretched you, and one small intention for tomorrow.',
                    actionLabel: 'Write First Entry',
                    onAction: () => _openJournalEditor(context),
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < entries.length; i++) ...[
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
                                      _formatDate(entries[i].createdAt)
                                          .toUpperCase(),
                                      style:
                                          theme.textTheme.labelSmall?.copyWith(
                                        color: colorScheme.secondary,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Edit entry',
                                    onPressed: () => _openJournalEditor(
                                      context,
                                      existing: entries[i],
                                    ),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                    icon: Icon(
                                      Icons.edit_outlined,
                                      size: 18,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete entry',
                                    onPressed: () => challenges
                                        .deleteJournalEntry(entries[i].id),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                    icon: Icon(
                                      Icons.delete_outline,
                                      size: 18,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              _JournalSection(
                                prompt: 'What went well today?',
                                answer: entries[i].wentWellToday,
                              ),
                              if (entries[i]
                                  .madeMeUncomfortable
                                  .isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.sm),
                                _JournalSection(
                                  prompt: 'What made me uncomfortable?',
                                  answer: entries[i].madeMeUncomfortable,
                                ),
                              ],
                              if (entries[i].whatILearned.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.sm),
                                _JournalSection(
                                  prompt: 'What did I learn?',
                                  answer: entries[i].whatILearned,
                                ),
                              ],
                              if (entries[i].improveTomorrow.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.sm),
                                _JournalSection(
                                  prompt:
                                      'What would I like to improve tomorrow?',
                                  answer: entries[i].improveTomorrow,
                                ),
                              ],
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

class _JournalEditorSheet extends StatefulWidget {
  const _JournalEditorSheet({
    required this.challenges,
    this.existing,
  });

  final ChallengesController challenges;
  final JournalEntry? existing;

  @override
  State<_JournalEditorSheet> createState() => _JournalEditorSheetState();
}

class _JournalEditorSheetState extends State<_JournalEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _wentWellCtrl;
  late final TextEditingController _uncomfortableCtrl;
  late final TextEditingController _learnedCtrl;
  late final TextEditingController _improveCtrl;

  @override
  void initState() {
    super.initState();
    _wentWellCtrl = TextEditingController(
      text: widget.existing?.wentWellToday ?? '',
    );
    _uncomfortableCtrl = TextEditingController(
      text: widget.existing?.madeMeUncomfortable ?? '',
    );
    _learnedCtrl = TextEditingController(
      text: widget.existing?.whatILearned ?? '',
    );
    _improveCtrl = TextEditingController(
      text: widget.existing?.improveTomorrow ?? '',
    );
  }

  @override
  void dispose() {
    _wentWellCtrl.dispose();
    _uncomfortableCtrl.dispose();
    _learnedCtrl.dispose();
    _improveCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (widget.existing == null) {
      await widget.challenges.addJournalEntry(
        wentWellToday: _wentWellCtrl.text,
        madeMeUncomfortable: _uncomfortableCtrl.text,
        whatILearned: _learnedCtrl.text,
        improveTomorrow: _improveCtrl.text,
      );
    } else {
      await widget.challenges.updateJournalEntry(
        id: widget.existing!.id,
        wentWellToday: _wentWellCtrl.text,
        madeMeUncomfortable: _uncomfortableCtrl.text,
        whatILearned: _learnedCtrl.text,
        improveTomorrow: _improveCtrl.text,
      );
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.xl,
          AppSpacing.pageMargin,
          AppSpacing.xl + viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.existing == null
                      ? 'New Journal Entry'
                      : 'Edit Journal Entry',
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Saved privately on your device.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                _JournalPromptField(
                  label: 'What went well today?',
                  hintText: 'One steady win or calm moment…',
                  controller: _wentWellCtrl,
                  requiredField: true,
                ),
                const SizedBox(height: AppSpacing.md),
                _JournalPromptField(
                  label: 'What made me uncomfortable?',
                  hintText: 'A moment that stretched your comfort zone…',
                  controller: _uncomfortableCtrl,
                ),
                const SizedBox(height: AppSpacing.md),
                _JournalPromptField(
                  label: 'What did I learn?',
                  hintText: 'One honest takeaway from today…',
                  controller: _learnedCtrl,
                ),
                const SizedBox(height: AppSpacing.md),
                _JournalPromptField(
                  label: 'What would I like to improve tomorrow?',
                  hintText: 'One small focus for tomorrow…',
                  controller: _improveCtrl,
                ),
                const SizedBox(height: AppSpacing.xl),
                HpPrimaryButton(
                  label: widget.existing == null
                      ? 'Save Journal Entry'
                      : 'Save Changes',
                  onPressed: _handleSave,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _JournalPromptField extends StatelessWidget {
  const _JournalPromptField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.requiredField = false,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool requiredField;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          maxLines: 2,
          validator: requiredField
              ? (value) {
                  if ((value?.trim() ?? '').isEmpty) {
                    return 'Please write at least one reflection.';
                  }
                  return null;
                }
              : null,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: theme.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class _JournalSection extends StatelessWidget {
  const _JournalSection({
    required this.prompt,
    required this.answer,
  });

  final String prompt;
  final String answer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          prompt,
          style: theme.textTheme.labelMedium?.copyWith(
            color: AppColors.mutedGold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          answer,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
