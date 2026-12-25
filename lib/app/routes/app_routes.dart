/// Centralized route names corresponding to the 14 approved Stitch screens.
abstract final class AppRoutes {
  // Entry & Onboarding (Screens 01–05)
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String onboarding = '/onboarding';

  // Authentication (Screens 06–07)
  static const String login = '/login';
  static const String register = '/register';

  // Primary 5-Tab Shell & Core Destinations (Screens 08–14)
  static const String dashboard = '/dashboard';
  static const String fashionStylist = '/fashion-stylist';
  static const String confidenceAcademy = '/confidence-academy';
  static const String walkingSittingLessons = '/walking-sitting-lessons';
  static const String communicationCoach = '/communication-coach';
  static const String dailyChallenges = '/daily-challenges';
  static const String profile = '/profile';
}
