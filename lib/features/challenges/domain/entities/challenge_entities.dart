/// Affirmation categories for Feature 5.
enum AffirmationCategory {
  selfRespect('self_respect', 'Self-respect'),
  personalConfidence('personal_confidence', 'Personal confidence'),
  communication('communication', 'Communication'),
  selfAcceptance('self_acceptance', 'Self-acceptance'),
  professionalGrowth('professional_growth', 'Professional growth'),
  personalBoundaries('personal_boundaries', 'Personal boundaries');

  const AffirmationCategory(this.apiKey, this.label);

  final String apiKey;
  final String label;
}

/// One day inside the structured 30-Day Confidence Programme (Feature 2).
class ConfidenceDayChallenge {
  const ConfidenceDayChallenge({
    required this.dayNumber,
    required this.theme,
    required this.title,
    required this.explanation,
    required this.practicalActivity,
    required this.durationMinutes,
  });

  final int dayNumber;
  final String theme;
  final String title;
  final String explanation;
  final String practicalActivity;
  final int durationMinutes;

  String get dayLabel => 'Day ${dayNumber.toString().padLeft(2, '0')}';
  String get durationLabel => '$durationMinutes min';
  int get weekNumber => ((dayNumber - 1) ~/ 7) + 1;
}

/// Daily Confidence Task entity (Feature 3).
class DailyConfidenceTask {
  const DailyConfidenceTask({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.durationMinutes,
    required this.points,
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final int durationMinutes;
  final int points;
}

/// Private local Personal Growth Journal entry (Feature 4).
class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.wentWellToday,
    required this.madeMeUncomfortable,
    required this.whatILearned,
    required this.improveTomorrow,
  });

  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      wentWellToday: json['wentWellToday'] as String,
      madeMeUncomfortable: json['madeMeUncomfortable'] as String,
      whatILearned: json['whatILearned'] as String,
      improveTomorrow: json['improveTomorrow'] as String,
    );
  }

  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String wentWellToday;
  final String madeMeUncomfortable;
  final String whatILearned;
  final String improveTomorrow;

  JournalEntry copyWith({
    DateTime? updatedAt,
    String? wentWellToday,
    String? madeMeUncomfortable,
    String? whatILearned,
    String? improveTomorrow,
  }) {
    return JournalEntry(
      id: id,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      wentWellToday: wentWellToday ?? this.wentWellToday,
      madeMeUncomfortable: madeMeUncomfortable ?? this.madeMeUncomfortable,
      whatILearned: whatILearned ?? this.whatILearned,
      improveTomorrow: improveTomorrow ?? this.improveTomorrow,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'wentWellToday': wentWellToday,
        'madeMeUncomfortable': madeMeUncomfortable,
        'whatILearned': whatILearned,
        'improveTomorrow': improveTomorrow,
      };
}

/// Positive affirmation entity (Feature 5).
class AffirmationItem {
  const AffirmationItem({
    required this.id,
    required this.category,
    required this.text,
  });

  final String id;
  final AffirmationCategory category;
  final String text;
}

/// Personal achievement milestone displayed on the Progress Dashboard (Feature 6).
class PersonalAchievement {
  const PersonalAchievement({
    required this.id,
    required this.title,
    required this.description,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final String description;
  final bool isUnlocked;
}

/// Serializable local persistence state for Module 7.
class ChallengesPersistedState {
  const ChallengesPersistedState({
    required this.completedProgramDays,
    required this.completedTaskIds,
    required this.journalEntries,
    required this.savedAffirmationIds,
    required this.dailyStreak,
    required this.weeklyCompletedDays,
    required this.todayReflection,
  });

  factory ChallengesPersistedState.fromJson(Map<String, dynamic> json) {
    return ChallengesPersistedState(
      completedProgramDays:
          Set<int>.from((json['completedProgramDays'] as List<dynamic>).cast<int>()),
      completedTaskIds: Set<String>.from(
        (json['completedTaskIds'] as List<dynamic>).cast<String>(),
      ),
      journalEntries: (json['journalEntries'] as List<dynamic>)
          .map((e) => JournalEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      savedAffirmationIds: Set<String>.from(
        (json['savedAffirmationIds'] as List<dynamic>).cast<String>(),
      ),
      dailyStreak: json['dailyStreak'] as int,
      weeklyCompletedDays: List<bool>.from(
        (json['weeklyCompletedDays'] as List<dynamic>).cast<bool>(),
      ),
      todayReflection: (json['todayReflection'] as String?) ?? '',
    );
  }

  final Set<int> completedProgramDays;
  final Set<String> completedTaskIds;
  final List<JournalEntry> journalEntries;
  final Set<String> savedAffirmationIds;
  final int dailyStreak;
  final List<bool> weeklyCompletedDays;
  final String todayReflection;

  Map<String, dynamic> toJson() => {
        'completedProgramDays': completedProgramDays.toList()..sort(),
        'completedTaskIds': completedTaskIds.toList(),
        'journalEntries': journalEntries.map((e) => e.toJson()).toList(),
        'savedAffirmationIds': savedAffirmationIds.toList(),
        'dailyStreak': dailyStreak,
        'weeklyCompletedDays': weeklyCompletedDays,
        'todayReflection': todayReflection,
      };
}
