import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';

/// Highlight card shown beneath the headline on each Onboarding step.
class OnboardingHighlight {
  const OnboardingHighlight({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.useSecondaryAccent,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool useSecondaryAccent;
}

/// Immutable slide model corresponding to Stitch screens 03, 04, and 05.
class OnboardingSlide {
  const OnboardingSlide({
    required this.eyebrow,
    required this.headline,
    required this.description,
    required this.imageAsset,
    required this.useGoldFrame,
    required this.highlights,
    required this.ctaLabel,
    required this.isFinalStep,
  });

  final String eyebrow;
  final String headline;
  final String description;
  final String imageAsset;
  final bool useGoldFrame;
  final List<OnboardingHighlight> highlights;
  final String ctaLabel;
  final bool isFinalStep;

  static const List<OnboardingSlide> slides = [
    OnboardingSlide(
      eyebrow: 'PERSONAL STYLE & WARDROBE',
      headline: 'Dress with effortless intention',
      description:
          'Work with your personal Fashion Stylist to refine silhouettes, harmonize colors, and build a wardrobe that feels unmistakably yours.',
      imageAsset: AppAssets.onboardingStyle,
      useGoldFrame: false,
      highlights: [
        OnboardingHighlight(
          title: 'Fashion Stylist',
          subtitle: 'Capsule edits & palette harmony',
          icon: Icons.checkroom_outlined,
          useSecondaryAccent: false,
        ),
      ],
      ctaLabel: 'Next',
      isFinalStep: false,
    ),
    OnboardingSlide(
      eyebrow: 'POISE, POSTURE & GRACE',
      headline: 'Move through every room with grace',
      description:
          'Practice composed alignment with guided Walking & Sitting Lessons and deepen self-assurance inside the Confidence Academy.',
      imageAsset: AppAssets.onboardingPoise,
      useGoldFrame: false,
      highlights: [
        OnboardingHighlight(
          title: 'Walking & Sitting',
          subtitle: 'Posture & fluid stride',
          icon: Icons.directions_walk_outlined,
          useSecondaryAccent: false,
        ),
        OnboardingHighlight(
          title: 'Confidence Academy',
          subtitle: 'Composure & presence',
          icon: Icons.self_improvement_outlined,
          useSecondaryAccent: true,
        ),
      ],
      ctaLabel: 'Next',
      isFinalStep: false,
    ),
    OnboardingSlide(
      eyebrow: 'VOICE & DAILY PRESENCE',
      headline: 'Speak with calm clarity and warmth',
      description:
          'Refine your cadence and vocal resonance with the Communication Coach, reinforced through gentle Daily Challenges.',
      imageAsset: AppAssets.onboardingVoice,
      useGoldFrame: true,
      highlights: [
        OnboardingHighlight(
          title: 'Communication Coach',
          subtitle: 'Pacing & vocal warmth',
          icon: Icons.record_voice_over_outlined,
          useSecondaryAccent: false,
        ),
        OnboardingHighlight(
          title: 'Daily Challenges',
          subtitle: 'Mindful micro-rituals',
          icon: Icons.wb_twilight_outlined,
          useSecondaryAccent: true,
        ),
      ],
      ctaLabel: 'Begin Your Journey',
      isFinalStep: true,
    ),
  ];
}
