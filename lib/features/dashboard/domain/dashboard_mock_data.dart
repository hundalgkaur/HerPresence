import 'package:flutter/material.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_assets.dart';

/// Mock domain models for the Home Dashboard (Stitch `HomeDashboard.html`).
class PracticeModuleItem {
  const PracticeModuleItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.useSecondaryAccent,
    required this.routeName,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool useSecondaryAccent;
  final String routeName;
}

class DashboardMockData {
  static const String greetingEyebrow = 'FRIDAY · MORNING RITUAL';
  static const String greetingTitle = 'Good morning, Elena';
  static const String avatarAsset = AppAssets.avatarElena;

  static const int presenceScore = 84;
  static const String scoreDelta = '+4 this week';
  static const String streakLabel = '12-day streak';
  static const double scoreProgress = 0.80;

  static const String challengeDuration = '3 MIN';
  static const String challengeCategory = 'Voice & Cadence';
  static const String challengeTitle = 'The Two-Second Pause';
  static const String challengeDescription =
      "Hold a calm two-second breath before answering in today's conversations to project unhurried composure.";
  static const String challengeMeta = 'Daily Ritual · +15 pts';

  static const List<PracticeModuleItem> practiceModules = [
    PracticeModuleItem(
      title: 'Fashion Stylist',
      subtitle: '3 capsule looks',
      icon: Icons.checkroom_outlined,
      useSecondaryAccent: false,
      routeName: AppRoutes.fashionStylist,
    ),
    PracticeModuleItem(
      title: 'Confidence Academy',
      subtitle: 'Module 4 ready',
      icon: Icons.self_improvement_outlined,
      useSecondaryAccent: true,
      routeName: AppRoutes.confidenceAcademy,
    ),
    PracticeModuleItem(
      title: 'Walking & Sitting',
      subtitle: 'Posture & stride',
      icon: Icons.directions_walk_outlined,
      useSecondaryAccent: false,
      routeName: AppRoutes.walkingSittingLessons,
    ),
    PracticeModuleItem(
      title: 'Communication Coach',
      subtitle: 'Vocal resonance',
      icon: Icons.record_voice_over_outlined,
      useSecondaryAccent: true,
      routeName: AppRoutes.communicationCoach,
    ),
  ];
}
