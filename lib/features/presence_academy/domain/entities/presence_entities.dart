import 'package:flutter/material.dart';

/// Six core coaching categories of Presence Academy.
enum PresenceCategory {
  sittingStyle(
    'Sitting Style',
    'Sitting Style Coach',
    'Sit comfortably & confidently across outfits and settings',
    Icons.chair_alt_outlined,
  ),
  walkingStyle(
    'Walking Style',
    'Walking Style Coach',
    'Natural stride across Western, Indian wear & footwear',
    Icons.directions_walk_outlined,
  ),
  smileExpressions(
    'Smile & Expressions',
    'Smile & Facial Expressions',
    'Relaxed, natural warmth & comfortable eye contact',
    Icons.sentiment_satisfied_outlined,
  ),
  communicationCoach(
    'Communication Coach',
    'Communication & Speaking Coach',
    'Clear voice, interviews, meetings & social ease',
    Icons.record_voice_over_outlined,
  ),
  bodyLanguage(
    'Body Language',
    'Body Language & Personal Presence',
    'Calm posture, gestures, listening & habits to avoid',
    Icons.accessibility_new_outlined,
  ),
  dailyConfidence(
    'Daily Confidence',
    'Daily Confidence Challenges',
    '7-day guilt-free practice rituals & streak tracking',
    Icons.wb_sunny_outlined,
  );

  const PresenceCategory(
    this.shortTitle,
    this.fullTitle,
    this.subtitle,
    this.icon,
  );

  final String shortTitle;
  final String fullTitle;
  final String subtitle;
  final IconData icon;

  static PresenceCategory fromName(String? raw) {
    for (final value in PresenceCategory.values) {
      if (value.name == raw) return value;
    }
    return PresenceCategory.sittingStyle;
  }
}

/// All 8 selectable occasions for Context-Aware Coaching.
enum PresenceOccasion {
  jobInterview('Job interview', Icons.work_outline),
  officeMeeting('Office meeting', Icons.groups_outlined),
  officeDailyRoutine('Office daily routine', Icons.business_center_outlined),
  wedding('Wedding', Icons.celebration_outlined),
  familyGathering('Family gathering', Icons.home_outlined),
  restaurant('Restaurant', Icons.restaurant_outlined),
  casualOuting('Casual outing', Icons.coffee_outlined),
  publicPresentation('Public presentation', Icons.mic_none_outlined);

  const PresenceOccasion(this.label, this.icon);

  final String label;
  final IconData icon;

  static PresenceOccasion fromName(String? raw) {
    for (final value in PresenceOccasion.values) {
      if (value.name == raw) return value;
    }
    return PresenceOccasion.jobInterview;
  }
}

/// All 6 selectable clothing contexts for Context-Aware Coaching.
enum PresenceClothing {
  westernFormal('Western formal', Icons.business_outlined),
  westernCasual('Western casual', Icons.checkroom_outlined),
  saree('Saree', Icons.auto_awesome_outlined),
  salwarKameez('Salwar kameez', Icons.style_outlined),
  dress('Dress', Icons.dry_cleaning_outlined),
  otherTraditional('Other traditional clothing', Icons.diamond_outlined);

  const PresenceClothing(this.label, this.icon);

  final String label;
  final IconData icon;

  static PresenceClothing fromName(String? raw) {
    for (final value in PresenceClothing.values) {
      if (value.name == raw) return value;
    }
    return PresenceClothing.westernFormal;
  }
}

/// Interactive Q&A prompt for Communication & Speaking practice.
class SpeakingPracticePrompt {
  const SpeakingPracticePrompt({
    required this.question,
    required this.sampleAnswer,
    required this.coachingNote,
  });

  factory SpeakingPracticePrompt.fromJson(Map<String, dynamic> json) {
    return SpeakingPracticePrompt(
      question: json['question'] as String,
      sampleAnswer: json['sampleAnswer'] as String,
      coachingNote: (json['coachingNote'] as String?) ?? '',
    );
  }

  final String question;
  final String sampleAnswer;
  final String coachingNote;

  Map<String, dynamic> toJson() => {
        'question': question,
        'sampleAnswer': sampleAnswer,
        'coachingNote': coachingNote,
      };
}

/// Rich coaching lesson entity separated from UI and structured for
/// future Node.js / Express + MongoDB REST API delivery.
class PresenceLesson {
  const PresenceLesson({
    required this.id,
    required this.category,
    required this.subgroup,
    required this.title,
    required this.shortDescription,
    required this.durationLabel,
    required this.imageAsset,
    required this.hasVerifiedVideo,
    required this.steps,
    required this.recommendedPosture,
    required this.handAndLegPositioning,
    required this.commonMistakesToAvoid,
    required this.practiceExerciseTitle,
    required this.practiceExerciseInstruction,
    required this.occasions,
    required this.clothingTypes,
    this.contextOrder = 5,
    this.exampleSituations = const [],
    this.speakingPrompts = const [],
    this.mirrorPracticeCue,
  });

  factory PresenceLesson.fromJson(Map<String, dynamic> json) {
    return PresenceLesson(
      id: json['id'] as String,
      category: PresenceCategory.fromName(json['category'] as String?),
      subgroup: (json['subgroup'] as String?) ?? '',
      title: json['title'] as String,
      shortDescription: (json['shortDescription'] as String?) ?? '',
      durationLabel: (json['durationLabel'] as String?) ?? '4 min',
      imageAsset: json['imageAsset'] as String,
      hasVerifiedVideo: (json['hasVerifiedVideo'] as bool?) ?? true,
      steps: (json['steps'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      recommendedPosture: (json['recommendedPosture'] as String?) ?? '',
      handAndLegPositioning: (json['handAndLegPositioning'] as String?) ?? '',
      commonMistakesToAvoid:
          (json['commonMistakesToAvoid'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toList(),
      practiceExerciseTitle: (json['practiceExerciseTitle'] as String?) ?? '',
      practiceExerciseInstruction:
          (json['practiceExerciseInstruction'] as String?) ?? '',
      occasions: (json['occasions'] as List<dynamic>? ?? const [])
          .map((e) => PresenceOccasion.fromName(e.toString()))
          .toList(),
      clothingTypes: (json['clothingTypes'] as List<dynamic>? ?? const [])
          .map((e) => PresenceClothing.fromName(e.toString()))
          .toList(),
      contextOrder: (json['contextOrder'] as num?)?.toInt() ?? 5,
      exampleSituations:
          (json['exampleSituations'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toList(),
      speakingPrompts: (json['speakingPrompts'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(SpeakingPracticePrompt.fromJson)
          .toList(),
      mirrorPracticeCue: json['mirrorPracticeCue'] as String?,
    );
  }

  final String id;
  final PresenceCategory category;
  final String subgroup;
  final String title;
  final String shortDescription;
  final String durationLabel;
  final String imageAsset;
  final bool hasVerifiedVideo;
  final List<String> steps;
  final String recommendedPosture;
  final String handAndLegPositioning;
  final List<String> commonMistakesToAvoid;
  final String practiceExerciseTitle;
  final String practiceExerciseInstruction;
  final List<PresenceOccasion> occasions;
  final List<PresenceClothing> clothingTypes;

  /// Ordering inside a Context-Aware Coaching Plan (1 = enter/greet, 2 = walk,
  /// 3 = sit, 4 = expression/eye contact, 5 = communicate, 6 = avoid/polish).
  final int contextOrder;
  final List<String> exampleSituations;
  final List<SpeakingPracticePrompt> speakingPrompts;
  final String? mirrorPracticeCue;

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category.name,
        'subgroup': subgroup,
        'title': title,
        'shortDescription': shortDescription,
        'durationLabel': durationLabel,
        'imageAsset': imageAsset,
        'hasVerifiedVideo': hasVerifiedVideo,
        'steps': steps,
        'recommendedPosture': recommendedPosture,
        'handAndLegPositioning': handAndLegPositioning,
        'commonMistakesToAvoid': commonMistakesToAvoid,
        'practiceExerciseTitle': practiceExerciseTitle,
        'practiceExerciseInstruction': practiceExerciseInstruction,
        'occasions': occasions.map((o) => o.name).toList(),
        'clothingTypes': clothingTypes.map((c) => c.name).toList(),
        'contextOrder': contextOrder,
        'exampleSituations': exampleSituations,
        'speakingPrompts': speakingPrompts.map((p) => p.toJson()).toList(),
        'mirrorPracticeCue': mirrorPracticeCue,
      };
}

/// Non-shaming habit guidance in "Things to Avoid".
class HabitToAvoidItem {
  const HabitToAvoidItem({
    required this.id,
    required this.habitTitle,
    required this.whyUnhelpful,
    required this.kindAlternative,
    required this.occasions,
    required this.clothingTypes,
  });

  final String id;
  final String habitTitle;
  final String whyUnhelpful;
  final String kindAlternative;
  final List<PresenceOccasion> occasions;
  final List<PresenceClothing> clothingTypes;
}

/// Structured 7-day guilt-free Daily Confidence Challenge item.
class PresenceDailyChallenge {
  const PresenceDailyChallenge({
    required this.dayNumber,
    required this.title,
    required this.focusArea,
    required this.durationLabel,
    required this.instructions,
    required this.encouragingMessage,
  });

  final int dayNumber;
  final String title;
  final String focusArea;
  final String durationLabel;
  final List<String> instructions;
  final String encouragingMessage;
}

/// Output of the Context-Aware Coaching engine for an Occasion + Clothing pair.
class ContextCoachingPlan {
  const ContextCoachingPlan({
    required this.occasion,
    required this.clothing,
    required this.headline,
    required this.summary,
    required this.relevantLessons,
    required this.habitsToAvoid,
  });

  final PresenceOccasion occasion;
  final PresenceClothing clothing;
  final String headline;
  final String summary;
  final List<PresenceLesson> relevantLessons;
  final List<HabitToAvoidItem> habitsToAvoid;
}

/// Persisted user progress & personalization state for Presence Academy.
/// Ready for future MongoDB / REST sync without changing UI code.
class PresencePersistedState {
  const PresencePersistedState({
    this.completedLessonIds = const {},
    this.savedLessonIds = const {},
    this.completedExerciseIds = const {},
    this.completedChallengeDays = const {},
    this.preferredOccasions = const {},
    this.preferredClothing = const {},
    this.lastViewedLessonId,
  });

  factory PresencePersistedState.fromJson(Map<String, dynamic> json) {
    return PresencePersistedState(
      completedLessonIds: (json['completedLessonIds'] as List<dynamic>? ??
              const [])
          .map((e) => e.toString())
          .toSet(),
      savedLessonIds:
          (json['savedLessonIds'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toSet(),
      completedExerciseIds: (json['completedExerciseIds'] as List<dynamic>? ??
              const [])
          .map((e) => e.toString())
          .toSet(),
      completedChallengeDays:
          (json['completedChallengeDays'] as List<dynamic>? ?? const [])
              .map((e) => (e as num).toInt())
              .toSet(),
      preferredOccasions: (json['preferredOccasions'] as List<dynamic>? ??
              const [])
          .map((e) => PresenceOccasion.fromName(e.toString()))
          .toSet(),
      preferredClothing: (json['preferredClothing'] as List<dynamic>? ??
              const [])
          .map((e) => PresenceClothing.fromName(e.toString()))
          .toSet(),
      lastViewedLessonId: json['lastViewedLessonId'] as String?,
    );
  }

  final Set<String> completedLessonIds;
  final Set<String> savedLessonIds;
  final Set<String> completedExerciseIds;
  final Set<int> completedChallengeDays;
  final Set<PresenceOccasion> preferredOccasions;
  final Set<PresenceClothing> preferredClothing;
  final String? lastViewedLessonId;

  Map<String, dynamic> toJson() => {
        'completedLessonIds': completedLessonIds.toList(),
        'savedLessonIds': savedLessonIds.toList(),
        'completedExerciseIds': completedExerciseIds.toList(),
        'completedChallengeDays': completedChallengeDays.toList(),
        'preferredOccasions': preferredOccasions.map((o) => o.name).toList(),
        'preferredClothing': preferredClothing.map((c) => c.name).toList(),
        'lastViewedLessonId': lastViewedLessonId,
      };

  PresencePersistedState copyWith({
    Set<String>? completedLessonIds,
    Set<String>? savedLessonIds,
    Set<String>? completedExerciseIds,
    Set<int>? completedChallengeDays,
    Set<PresenceOccasion>? preferredOccasions,
    Set<PresenceClothing>? preferredClothing,
    String? lastViewedLessonId,
  }) {
    return PresencePersistedState(
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      savedLessonIds: savedLessonIds ?? this.savedLessonIds,
      completedExerciseIds: completedExerciseIds ?? this.completedExerciseIds,
      completedChallengeDays:
          completedChallengeDays ?? this.completedChallengeDays,
      preferredOccasions: preferredOccasions ?? this.preferredOccasions,
      preferredClothing: preferredClothing ?? this.preferredClothing,
      lastViewedLessonId: lastViewedLessonId ?? this.lastViewedLessonId,
    );
  }
}
