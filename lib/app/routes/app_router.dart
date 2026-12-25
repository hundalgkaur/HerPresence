import 'package:flutter/material.dart';

import '../../core/widgets/hp_placeholder_screen.dart';
import 'app_routes.dart';

/// Application route table mapped to the approved Google Stitch screen flows.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.splash => const HpPlaceholderScreen(
          screenTitle: '01 · Splash Screen',
          featureModule: 'onboarding',
        ),
      AppRoutes.welcome => const HpPlaceholderScreen(
          screenTitle: '02 · Welcome Screen',
          featureModule: 'onboarding',
        ),
      AppRoutes.onboarding => const HpPlaceholderScreen(
          screenTitle: '03–05 · Onboarding Flow',
          featureModule: 'onboarding',
        ),
      AppRoutes.login => const HpPlaceholderScreen(
          screenTitle: '06 · Login Screen',
          featureModule: 'authentication',
        ),
      AppRoutes.register => const HpPlaceholderScreen(
          screenTitle: '07 · Registration Screen',
          featureModule: 'authentication',
        ),
      AppRoutes.dashboard => const HpPlaceholderScreen(
          screenTitle: '08 · Home Dashboard',
          featureModule: 'dashboard',
        ),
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
      _ => const HpPlaceholderScreen(
          screenTitle: '01 · Splash Screen',
          featureModule: 'onboarding',
        ),
    };

    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => page,
    );
  }
}
