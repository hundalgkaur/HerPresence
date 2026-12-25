/// Core application constants aligned with the Stitch HerPresence designs.
abstract final class AppConstants {
  static const String appName = 'HerPresence';
  static const String appTagline = 'Poise in every gesture. Grace in every word.';

  // Stitch mobile design frame baseline
  static const double designWidth = 390;
  static const double designHeight = 844;
  static const double maxReadingColumnWidth = 440;

  // Motion durations from Stitch DESIGN.md
  static const Duration stateChangeDuration = Duration(milliseconds: 150);
  static const Duration surfaceEnterDuration = Duration(milliseconds: 320);
  static const Duration surfaceExitDuration = Duration(milliseconds: 200);
}
