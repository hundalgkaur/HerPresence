import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/registration_screen.dart';
import '../../features/challenges/presentation/screens/affirmations_screen.dart';
import '../../features/challenges/presentation/screens/daily_challenges_screen.dart';
import '../../features/challenges/presentation/screens/growth_journal_screen.dart';
import '../../features/challenges/presentation/screens/growth_progress_screen.dart';
import '../../features/challenges/presentation/screens/thirty_day_programme_screen.dart';
import '../../features/communication/domain/entities/communication_entities.dart';
import '../../features/communication/presentation/screens/communication_coach_screen.dart';
import '../../features/communication/presentation/screens/communication_lesson_detail_screen.dart';
import '../../features/communication/presentation/screens/conversation_simulator_screen.dart';
import '../../features/communication/presentation/screens/daily_speaking_challenges_screen.dart';
import '../../features/confidence/domain/entities/academy_entities.dart';
import '../../features/confidence/presentation/screens/confidence_academy_screen.dart';
import '../../features/confidence/presentation/screens/daily_practice_screen.dart';
import '../../features/confidence/presentation/screens/lesson_detail_screen.dart';
import '../../features/confidence/presentation/screens/real_life_practice_screen.dart';
import '../../features/dashboard/presentation/screens/home_dashboard_screen.dart';
import '../../features/fashion/domain/entities/fashion_entities.dart';
import '../../features/fashion/presentation/screens/colour_styling_screen.dart';
import '../../features/fashion/presentation/screens/fashion_stylist_screen.dart';
import '../../features/fashion/presentation/screens/outfit_detail_screen.dart';
import '../../features/fashion/presentation/screens/personalized_styling_screen.dart';
import '../../features/fashion/presentation/screens/saved_outfits_screen.dart';
import '../../features/grooming/domain/entities/grooming_entities.dart';
import '../../features/grooming/presentation/screens/grooming_checklist_screen.dart';
import '../../features/grooming/presentation/screens/grooming_coach_screen.dart';
import '../../features/grooming/presentation/screens/grooming_lesson_detail_screen.dart';
import '../../features/grooming/presentation/screens/saved_beauty_tips_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/welcome_screen.dart';
import '../../features/presence_academy/domain/entities/presence_entities.dart';
import '../../features/presence_academy/presentation/screens/context_coaching_screen.dart';
import '../../features/presence_academy/presentation/screens/daily_confidence_screen.dart';
import '../../features/presence_academy/presentation/screens/presence_academy_home_screen.dart';
import '../../features/presence_academy/presentation/screens/presence_category_screen.dart';
import '../../features/presence_academy/presentation/screens/presence_lesson_detail_screen.dart';
import '../../features/presence_academy/presentation/screens/things_to_avoid_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/personal_profile_screen.dart';
import '../../features/skin_colour_studio/presentation/screens/personal_colour_profile_screen.dart';
import '../../features/skin_colour_studio/presentation/screens/skin_colour_studio_screen.dart';
import '../../features/skin_colour_studio/presentation/screens/skin_tone_scanner_screen.dart';
import '../../features/skin_colour_studio/presentation/screens/skincare_education_screen.dart';
import '../../features/skin_colour_studio/presentation/screens/skincare_routine_builder_screen.dart';
import '../../features/skin_colour_studio/presentation/screens/virtual_try_on_screen.dart';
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
      AppRoutes.profile => const PersonalProfileScreen(),
      AppRoutes.editProfile => const EditProfileScreen(),
      AppRoutes.fashionStylist => const FashionStylistScreen(),
      AppRoutes.outfitDetail => settings.arguments is OutfitLook
          ? OutfitDetailScreen(outfit: settings.arguments as OutfitLook)
          : const FashionStylistScreen(),
      AppRoutes.personalizedStyling => const PersonalizedStylingScreen(),
      AppRoutes.colourStyling => const ColourStylingScreen(),
      AppRoutes.savedOutfits => const SavedOutfitsScreen(),
      AppRoutes.confidenceAcademy => const ConfidenceAcademyScreen(),
      AppRoutes.lessonDetail => settings.arguments is AcademyLesson
          ? LessonDetailScreen(lesson: settings.arguments as AcademyLesson)
          : const ConfidenceAcademyScreen(),
      AppRoutes.realLifePractice => const RealLifePracticeScreen(),
      AppRoutes.dailyPractice => const DailyPracticeScreen(),
      AppRoutes.walkingSittingLessons =>
        const ConfidenceAcademyScreen(initialTrack: AcademyTrack.walking),
      AppRoutes.communicationCoach => const CommunicationCoachScreen(),
      AppRoutes.communicationLessonDetail =>
        settings.arguments is CommunicationLesson
            ? CommunicationLessonDetailScreen(
                lesson: settings.arguments as CommunicationLesson,
              )
            : const CommunicationCoachScreen(),
      AppRoutes.conversationSimulator => const ConversationSimulatorScreen(),
      AppRoutes.dailySpeakingChallenges =>
        const DailySpeakingChallengesScreen(),
      AppRoutes.groomingCoach => const GroomingCoachScreen(),
      AppRoutes.groomingLessonDetail => settings.arguments is GroomingLesson
          ? GroomingLessonDetailScreen(
              lesson: settings.arguments as GroomingLesson,
            )
          : const GroomingCoachScreen(),
      AppRoutes.groomingChecklist => const GroomingChecklistScreen(),
      AppRoutes.savedBeautyTips => const SavedBeautyTipsScreen(),
      AppRoutes.skinColourStudio => const SkinColourStudioScreen(),
      AppRoutes.skinToneScanner => const SkinToneScannerScreen(),
      AppRoutes.virtualTryOn => const VirtualTryOnScreen(),
      AppRoutes.personalColourProfile => const PersonalColourProfileScreen(),
      AppRoutes.skincareEducation => const SkincareEducationScreen(),
      AppRoutes.skincareRoutineBuilder => const SkincareRoutineBuilderScreen(),
      AppRoutes.presenceAcademy => const PresenceAcademyHomeScreen(),
      AppRoutes.presenceCategory => settings.arguments is PresenceCategory
          ? PresenceCategoryScreen(
              category: settings.arguments as PresenceCategory,
            )
          : const PresenceAcademyHomeScreen(),
      AppRoutes.presenceLessonDetail => settings.arguments is PresenceLesson
          ? PresenceLessonDetailScreen(
              lesson: settings.arguments as PresenceLesson,
            )
          : const PresenceAcademyHomeScreen(),
      AppRoutes.presenceContextCoach => const ContextCoachingScreen(),
      AppRoutes.presenceDailyConfidence => const DailyConfidenceScreen(),
      AppRoutes.presenceThingsToAvoid => const ThingsToAvoidScreen(),
      AppRoutes.dailyChallenges => const DailyChallengesScreen(),
      AppRoutes.thirtyDayProgramme => const ThirtyDayProgrammeScreen(),
      AppRoutes.growthJournal => const GrowthJournalScreen(),
      AppRoutes.dailyAffirmations => const AffirmationsScreen(),
      AppRoutes.growthProgress => const GrowthProgressScreen(),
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
