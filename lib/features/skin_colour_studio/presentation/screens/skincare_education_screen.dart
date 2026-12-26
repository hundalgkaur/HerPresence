import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../state/skin_colour_controller.dart';
import '../widgets/ethical_guidance_banner.dart';

/// Feature 4: Face and Hand Skincare Education.
/// Covers 5 dedicated evidence-conscious, non-diagnostic sections:
/// 1. Hand Care
/// 2. Dark Circles
/// 3. Darkness Around the Mouth
/// 4. Hydrated Skin
/// 5. Screen-Related Self-Care
class SkincareEducationScreen extends StatefulWidget {
  const SkincareEducationScreen({super.key});

  @override
  State<SkincareEducationScreen> createState() =>
      _SkincareEducationScreenState();
}

class _SkincareEducationScreenState extends State<SkincareEducationScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final studio = SkinColourScope.of(context);
    final topics = studio.skincareTopics;
    final activeTopic = topics[_selectedIndex.clamp(0, topics.length - 1)];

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
                  'GENTLE EVIDENCE-CONSCIOUS CARE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Face & Hand Skincare',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Calm, barrier-first education for everyday skin comfort. HerPresence does not diagnose medical conditions or recommend harsh DIY remedies.',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Topic Selector Chips (all 5 dedicated sections)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < topics.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.sm),
                          child: ChoiceChip(
                            label: Text(topics[i].title),
                            selected: i == _selectedIndex,
                            onSelected: (_) =>
                                setState(() => _selectedIndex = i),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                _TopicDetailView(topic: activeTopic),

                const SizedBox(height: AppSpacing.lg),

                const EthicalGuidanceBanner(
                  title: 'Safety & Non-Diagnostic Notice',
                  body:
                      'This educational library supports gentle everyday self-care and never diagnoses skin conditions from photographs. Avoid lemon juice, baking soda, harsh scrubbing, or unregulated bleaching products on facial or hand skin.',
                  icon: Icons.health_and_safety_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopicDetailView extends StatelessWidget {
  const _TopicDetailView({required this.topic});

  final SkincareEducationTopic topic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HpCard(
          backgroundColor: colorScheme.surfaceContainer,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLowest,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.mutedGold, width: 1),
                    ),
                    child: Icon(topic.icon, size: 20, color: colorScheme.primary),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(topic.title, style: theme.textTheme.headlineMedium),
                        Text(topic.subtitle, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                topic.overview,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        HpCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('What to Understand', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              for (var i = 0; i < topic.keyPoints.length; i++) ...[
                if (i > 0) const SizedBox(height: AppSpacing.sm),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        (i + 1).toString().padLeft(2, '0'),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        topic.keyPoints[i],
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        HpCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Gentle Daily Habits', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              for (final habit in topic.gentleHabits) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(habit, style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),
              Text('What to Avoid', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              for (final avoid in topic.avoidList) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.do_not_disturb_alt_outlined,
                        size: 16,
                        color: colorScheme.error,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(avoid, style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        HpCard(
          backgroundColor: colorScheme.surfaceContainerLow,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'When to Consult a Professional',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                topic.whenToConsultProfessional,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
