import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_arch_image_frame.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../domain/onboarding_slide.dart';
import '../widgets/onboarding_highlight_section.dart';

/// 03–05 · Onboarding Flow — Interactive 3-page PageView matching Stitch
/// Onboarding 1 (Style & Wardrobe), Onboarding 2 (Poise & Grace), and Onboarding 3 (Voice & Presence).
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<OnboardingSlide> get _slides => OnboardingSlide.slides;
  OnboardingSlide get _activeSlide => _slides[_currentPage];

  void _handleNext() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: AppConstants.surfaceEnterDuration,
        curve: const Cubic(0.2, 0.0, 0.0, 1.0),
      );
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.register);
    }
  }

  void _handleSkip() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.xl,
            ),
            child: Column(
              children: [
                // Top Bar: Step Counter (1 OF 3) + Progress Segments + Skip / Ready
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            '${_currentPage + 1} OF ${_slides.length}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.secondary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Row(
                            children: List.generate(_slides.length, (index) {
                              final isActive = index == _currentPage;
                              final isReached = index <= _currentPage;
                              return AnimatedContainer(
                                duration: AppConstants.stateChangeDuration,
                                curve: Curves.easeOut,
                                margin: EdgeInsets.only(
                                  right: index < _slides.length - 1
                                      ? AppSpacing.xs
                                      : 0,
                                ),
                                width: isActive ? 32 : 16,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: isReached
                                      ? colorScheme.primary
                                      : colorScheme.outlineVariant,
                                  borderRadius: AppRadii.pill,
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                      if (!_activeSlide.isFinalStep)
                        TextButton(
                          onPressed: _handleSkip,
                          style: TextButton.styleFrom(
                            foregroundColor: colorScheme.onSurfaceVariant,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.xs,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Skip',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        Text(
                          'READY',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.secondary,
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // Swipeable Onboarding Pages
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _slides.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HpArchImageFrame(
                              assetPath: slide.imageAsset,
                              aspectRatio: 4 / 3,
                              borderColor: slide.useGoldFrame
                                  ? AppColors.mutedGold
                                  : colorScheme.outlineVariant,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              slide.eyebrow,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colorScheme.secondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              slide.headline,
                              style: theme.textTheme.headlineLarge,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              slide.description,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            OnboardingHighlightSection(
                              highlights: slide.highlights,
                            ),
                            const SizedBox(height: AppSpacing.md),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Primary Next / Begin Your Journey Action
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.md,
                    bottom: AppSpacing.sm,
                  ),
                  child: HpPrimaryButton(
                    label: _activeSlide.ctaLabel,
                    trailingIcon: _activeSlide.isFinalStep
                        ? null
                        : Icons.arrow_forward,
                    onPressed: _handleNext,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
