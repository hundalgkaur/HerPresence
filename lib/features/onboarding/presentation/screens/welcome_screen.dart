import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/hp_arch_image_frame.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_primary_button.dart';

/// 02 · Welcome Screen — Faithfully implements Stitch `WelcomeScreen.html`.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageMargin,
                  vertical: AppSpacing.xl,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - (AppSpacing.xl * 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: AppSpacing.sm),
                        child: HpBrandHeader(),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const HpArchImageFrame(
                            assetPath: AppAssets.welcomeEditorial,
                            aspectRatio: 3 / 4,
                            borderColor: AppColors.mutedGold,
                            maxWidth: 268,
                            alignment: Alignment.topCenter,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Text(
                            'Step into your quietest,\nmost magnetic presence',
                            style: theme.textTheme.headlineLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 310),
                            child: Text(
                              'A private sanctuary for personal style, graceful movement, and composed communication.',
                              style: theme.textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            HpPrimaryButton(
                              label: 'Get Started',
                              onPressed: () {
                                Navigator.of(context).pushNamed(
                                  AppRoutes.onboarding,
                                );
                              },
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Already a member? ',
                                  style: theme.textTheme.bodyMedium,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pushNamed(
                                      AppRoutes.login,
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: AppSpacing.xs,
                                    ),
                                    child: Text(
                                      'Sign In',
                                      style:
                                          theme.textTheme.labelLarge?.copyWith(
                                        color: colorScheme.primary,
                                        decoration: TextDecoration.underline,
                                        decorationColor: colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
