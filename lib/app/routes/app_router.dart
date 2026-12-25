import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/widgets/hp_placeholder_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/registration_screen.dart';
import '../../features/dashboard/presentation/screens/home_dashboard_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/welcome_screen.dart';
import 'app_routes.dart';

/// Application route table mapped to the approved Google Stitch screen flows,
/// using calm, subtle fade-and-slide transitions aligned with `DESIGN.md`.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.splash => const SplashScreen(),
      AppRoutes.welcome => const WelcomeScreen(),
      AppRoutes.onboarding => const OnboardingScreen(),
      AppRoutes.login => const LoginScreen(),
      AppRoutes.register => const RegistrationScreen(),
      AppRoutes.dashboard => const HomeDashboardScreen(),
      AppRoutes.profile => const HpPlaceholderScreen(
          screenTitle: '09 · Personal Profile',
          featureModule: 'profile',
        ),
      AppRoutes.fashionStylist => const HpPlaceholderScreen(
          screenTitle: '10 · Fashion Stylist',
          featureModule: 'fashion',
        ),
      AppRoutes.confidenceAcademy => const HpPlaceholderScreen(
          screenTitle: '11 · Confidence Academy',
          featureModule: 'confidence',
        ),
      AppRoutes.walkingSittingLessons => const HpPlaceholderScreen(
          screenTitle: '12 · Walking & Sitting Lessons',
          featureModule: 'grooming',
        ),
      AppRoutes.communicationCoach => const HpPlaceholderScreen(
          screenTitle: '13 · Communication Coach',
          featureModule: 'communication',
        ),
      AppRoutes.dailyChallenges => const HpPlaceholderScreen(
          screenTitle: '14 · Daily Challenges',
          featureModule: 'challenges',
        ),
      _ => const SplashScreen(),
    };

    return _buildSubtleTransitionRoute(settings: settings, page: page);
  }

  static PageRouteBuilder<void> _buildSubtleTransitionRoute({
    required RouteSettings settings,
    required Widget page,
  }) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: AppConstants.surfaceEnterDuration,
      reverseTransitionDuration: AppConstants.surfaceExitDuration,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        if (MediaQuery.disableAnimationsOf(context)) {
          return child;
        }

        final curved = CurvedAnimation(
          parent: animation,
          curve: const Cubic(0.2, 0.0, 0.0, 1.0),
          reverseCurve: const Cubic(0.3, 0.0, 1.0, 1.0),
        );

        final slideOffset = Tween<Offset>(
          begin: const Offset(0.03, 0.0),
          end: Offset.zero,
        ).animate(curved);

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: slideOffset,
            child: child,
          ),
        );
      },
    );
  }
}
