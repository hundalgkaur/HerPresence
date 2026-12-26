import 'package:flutter/material.dart';

/// The 3 core curriculum tracks inside Module 4.
enum AcademyTrack {
  walking('walking', 'Walking', 'Walking Academy'),
  sitting('sitting', 'Sitting', 'Sitting Academy'),
  bodyLanguage('body_language', 'Body Language', 'Body Language Academy');

  const AcademyTrack(this.apiKey, this.shortLabel, this.fullLabel);

  final String apiKey;
  final String shortLabel;
  final String fullLabel;

  static AcademyTrack fromApiKey(String key) {
    return AcademyTrack.values.firstWhere(
      (track) => track.apiKey == key,
      orElse: () => AcademyTrack.walking,
    );
  }
}

/// Structured lesson entity for Walking, Sitting, and Body Language tracks.
class AcademyLesson {
  const AcademyLesson({
    required this.id,
    required this.track,
    required this.lessonNumber,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.durationMinutes,
    required this.cues,
    required this.steps,
    required this.comfortNote,
  });

  factory AcademyLesson.fromJson(Map<String, dynamic> json) {
    return AcademyLesson(
      id: json['id'] as String,
      track: AcademyTrack.fromApiKey(json['track'] as String),
      lessonNumber: json['lessonNumber'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      imageAsset: json['imageAsset'] as String,
      durationMinutes: json['durationMinutes'] as int,
      cues: List<String>.from(json['cues'] as List<dynamic>),
      steps: List<String>.from(json['steps'] as List<dynamic>),
      comfortNote: json['comfortNote'] as String,
    );
  }

  final String id;
  final AcademyTrack track;
  final int lessonNumber;
  final String title;
  final String description;
  final String imageAsset;
  final int durationMinutes;
  final List<String> cues;
  final List<String> steps;
  final String comfortNote;

  String get formattedNumber => lessonNumber.toString().padLeft(2, '0');
  String get durationLabel => '$durationMinutes min';
  String get videoBadgeLabel =>
      '${durationMinutes.toString().padLeft(2, '0')}:00';

  Map<String, dynamic> toJson() => {
        'id': id,
        'track': track.apiKey,
        'lessonNumber': lessonNumber,
        'title': title,
        'description': description,
        'imageAsset': imageAsset,
        'durationMinutes': durationMinutes,
        'cues': cues,
        'steps': steps,
        'comfortNote': comfortNote,
      };
}

/// Interactive response option within a Real-Life Practice scenario.
class ScenarioOption {
  const ScenarioOption({
    required this.id,
    required this.label,
    required this.isRecommended,
    required this.explanation,
  });

  final String id;
  final String label;
  final bool isRecommended;
  final String explanation;
}

/// Feature 4: Real-Life Practice interactive scenario.
class PracticeScenario {
  const PracticeScenario({
    required this.id,
    required this.title,
    required this.contextTag,
    required this.situation,
    required this.options,
  });

  final String id;
  final String title;
  final String contextTag;
  final String situation;
  final List<ScenarioOption> options;
}

/// Feature 5: Daily Practice guided routine.
class DailyPracticeItem {
  const DailyPracticeItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.durationMinutes,
    required this.guidedSteps,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final int durationMinutes;
  final List<String> guidedSteps;
  final IconData icon;
}
