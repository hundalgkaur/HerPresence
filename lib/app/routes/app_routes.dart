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
  static const String outfitDetail = '/fashion-stylist/outfit';
  static const String personalizedStyling = '/fashion-stylist/personalized';
  static const String colourStyling = '/fashion-stylist/colours';
  static const String savedOutfits = '/fashion-stylist/saved';
  static const String confidenceAcademy = '/confidence-academy';
  static const String lessonDetail = '/confidence-academy/lesson';
  static const String realLifePractice = '/confidence-academy/real-life';
  static const String dailyPractice = '/confidence-academy/daily-practice';
  static const String walkingSittingLessons = '/walking-sitting-lessons';
  static const String communicationCoach = '/communication-coach';
  static const String communicationLessonDetail =
      '/communication-coach/lesson';
  static const String conversationSimulator = '/communication-coach/simulator';
  static const String dailySpeakingChallenges =
      '/communication-coach/daily-speaking';
  static const String groomingCoach = '/grooming-coach';
  static const String groomingLessonDetail = '/grooming-coach/lesson';
  static const String groomingChecklist = '/grooming-coach/checklist';
  static const String savedBeautyTips = '/grooming-coach/saved-tips';
  static const String skinColourStudio = '/skin-colour-studio';
  static const String skinToneScanner = '/skin-colour-studio/scanner';
  static const String virtualTryOn = '/skin-colour-studio/try-on';
  static const String personalColourProfile =
      '/skin-colour-studio/colour-profile';
  static const String skincareEducation =
      '/skin-colour-studio/skincare-education';
  static const String skincareRoutineBuilder =
      '/skin-colour-studio/routine-builder';
  static const String presenceAcademy = '/presence-academy';
  static const String presenceCategory = '/presence-academy/category';
  static const String presenceLessonDetail = '/presence-academy/lesson';
  static const String presenceContextCoach = '/presence-academy/context-coach';
  static const String presenceDailyConfidence =
      '/presence-academy/daily-confidence';
  static const String presenceThingsToAvoid =
      '/presence-academy/things-to-avoid';
  static const String dailyChallenges = '/daily-challenges';
  static const String thirtyDayProgramme = '/daily-challenges/programme';
  static const String growthJournal = '/daily-challenges/journal';
  static const String dailyAffirmations = '/daily-challenges/affirmations';
  static const String growthProgress = '/daily-challenges/progress';
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
}
