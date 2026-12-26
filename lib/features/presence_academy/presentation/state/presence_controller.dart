import 'package:flutter/material.dart';

import '../../../profile/domain/entities/user_profile.dart';
import '../../data/repositories/local_presence_repository.dart';
import '../../domain/entities/presence_entities.dart';
import '../../domain/repositories/presence_repository.dart';
import '../../domain/services/presence_recommendation_service.dart';

/// Centralized state controller for Presence Academy.
class PresenceController extends ChangeNotifier {
  PresenceController({
    PresenceRepository? repository,
    PresenceRecommendationService? recommendationService,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalPresenceRepository(),
        recommendationService =
            recommendationService ?? const PresenceRecommendationService() {
    _lessons = _repository.getLessons();
    _habitsToAvoid = _repository.getHabitsToAvoid();
    _dailyChallenges = _repository.getDailyChallenges();
    if (autoLoad) {
      load();
    }
  }

  final PresenceRepository _repository;
  final PresenceRecommendationService recommendationService;

  late final List<PresenceLesson> _lessons;
  late final List<HabitToAvoidItem> _habitsToAvoid;
  late final List<PresenceDailyChallenge> _dailyChallenges;

  PresencePersistedState _progress = const PresencePersistedState();
  int _mutationRevision = 0;

  // Active Context-Aware Coaching selection
  PresenceOccasion _selectedOccasion = PresenceOccasion.jobInterview;
  PresenceClothing _selectedClothing = PresenceClothing.westernFormal;

  // Accessors
  List<PresenceLesson> get allLessons => _lessons;
  List<HabitToAvoidItem> get habitsToAvoid => _habitsToAvoid;
  List<PresenceDailyChallenge> get dailyChallenges => _dailyChallenges;
  PresencePersistedState get progress => _progress;

  PresenceOccasion get selectedOccasion => _selectedOccasion;
  PresenceClothing get selectedClothing => _selectedClothing;

  int get completedLessonsCount => _progress.completedLessonIds.length;
  int get totalLessonsCount => _lessons.length;
  int get savedLessonsCount => _progress.savedLessonIds.length;
  int get completedChallengesCount => _progress.completedChallengeDays.length;

  double get overallProgress {
    final total = totalLessonsCount + _dailyChallenges.length;
    if (total == 0) return 0;
    return (completedLessonsCount + completedChallengesCount) / total;
  }

  /// Guilt-free streak calculation based on consecutive completed challenge days
  /// (never penalizes or shames the user for resting).
  int get activeChallengeStreak {
    var streak = 0;
    for (final challenge in _dailyChallenges) {
      if (_progress.completedChallengeDays.contains(challenge.dayNumber)) {
        streak++;
      } else if (streak > 0) {
        break;
      }
    }
    return streak;
  }

  PresenceDailyChallenge get todaysChallenge {
    for (final challenge in _dailyChallenges) {
      if (!_progress.completedChallengeDays.contains(challenge.dayNumber)) {
        return challenge;
      }
    }
    return _dailyChallenges.last;
  }

  PresenceLesson get continueLearningLesson {
    final lastId = _progress.lastViewedLessonId;
    if (lastId != null) {
      for (final lesson in _lessons) {
        if (lesson.id == lastId && !isLessonCompleted(lesson.id)) {
          return lesson;
        }
      }
    }
    for (final lesson in _lessons) {
      if (!isLessonCompleted(lesson.id)) return lesson;
    }
    return _lessons.first;
  }

  List<PresenceLesson> lessonsForCategory(PresenceCategory category) {
    return _lessons.where((l) => l.category == category).toList();
  }

  List<PresenceLesson> get savedLessons {
    return _lessons
        .where((l) => _progress.savedLessonIds.contains(l.id))
        .toList();
  }

  int completedCountForCategory(PresenceCategory category) {
    if (category == PresenceCategory.dailyConfidence) {
      return completedChallengesCount;
    }
    return lessonsForCategory(category)
        .where((l) => isLessonCompleted(l.id))
        .length;
  }

  int totalCountForCategory(PresenceCategory category) {
    if (category == PresenceCategory.dailyConfidence) {
      return _dailyChallenges.length;
    }
    return lessonsForCategory(category).length;
  }

  bool isLessonCompleted(String lessonId) =>
      _progress.completedLessonIds.contains(lessonId);

  bool isLessonSaved(String lessonId) =>
      _progress.savedLessonIds.contains(lessonId);

  bool isExerciseCompleted(String lessonId) =>
      _progress.completedExerciseIds.contains(lessonId);

  bool isChallengeCompleted(int dayNumber) =>
      _progress.completedChallengeDays.contains(dayNumber);

  ContextCoachingPlan get activeContextPlan =>
      recommendationService.buildContextPlan(
        occasion: _selectedOccasion,
        clothing: _selectedClothing,
        allLessons: _lessons,
        allHabits: _habitsToAvoid,
      );

  List<PresenceLesson> recommendedFor(UserProfile? profile) {
    return recommendationService.buildRecommendedForYou(
      allLessons: _lessons,
      progress: _progress,
      profile: profile,
    );
  }

  Future<void> load() async {
    final rev = _mutationRevision;
    final loaded = await _repository.loadProgress();
    if (_mutationRevision != rev) return;
    _progress = loaded;
    notifyListeners();
  }

  Future<void> _persist(PresencePersistedState next) async {
    _mutationRevision++;
    _progress = next;
    notifyListeners();
    await _repository.saveProgress(next);
  }

  Future<void> selectContext({
    PresenceOccasion? occasion,
    PresenceClothing? clothing,
  }) async {
    if (occasion != null) _selectedOccasion = occasion;
    if (clothing != null) _selectedClothing = clothing;

    final nextOccasions = Set<PresenceOccasion>.from(
      _progress.preferredOccasions,
    )..add(_selectedOccasion);
    final nextClothing = Set<PresenceClothing>.from(
      _progress.preferredClothing,
    )..add(_selectedClothing);

    await _persist(
      _progress.copyWith(
        preferredOccasions: nextOccasions,
        preferredClothing: nextClothing,
      ),
    );
  }

  Future<void> markLessonViewed(String lessonId) async {
    if (_progress.lastViewedLessonId == lessonId) return;
    await _persist(_progress.copyWith(lastViewedLessonId: lessonId));
  }

  Future<void> toggleLessonCompleted(String lessonId) async {
    final next = Set<String>.from(_progress.completedLessonIds);
    if (next.contains(lessonId)) {
      next.remove(lessonId);
    } else {
      next.add(lessonId);
    }
    await _persist(_progress.copyWith(completedLessonIds: next));
  }

  Future<void> toggleLessonSaved(String lessonId) async {
    final next = Set<String>.from(_progress.savedLessonIds);
    if (next.contains(lessonId)) {
      next.remove(lessonId);
    } else {
      next.add(lessonId);
    }
    await _persist(_progress.copyWith(savedLessonIds: next));
  }

  Future<void> toggleExerciseCompleted(String lessonId) async {
    final next = Set<String>.from(_progress.completedExerciseIds);
    if (next.contains(lessonId)) {
      next.remove(lessonId);
    } else {
      next.add(lessonId);
    }
    await _persist(_progress.copyWith(completedExerciseIds: next));
  }

  Future<void> toggleChallengeCompleted(int dayNumber) async {
    final next = Set<int>.from(_progress.completedChallengeDays);
    if (next.contains(dayNumber)) {
      next.remove(dayNumber);
    } else {
      next.add(dayNumber);
    }
    await _persist(_progress.copyWith(completedChallengeDays: next));
  }
}

/// Inherited scope exposing [PresenceController] across the widget tree.
class PresenceScope extends InheritedNotifier<PresenceController> {
  const PresenceScope({
    super.key,
    required PresenceController controller,
    required super.child,
  }) : super(notifier: controller);

  static PresenceController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<PresenceScope>()
        ?.notifier;
  }

  static PresenceController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'PresenceScope not found in widget tree.');
    return controller!;
  }
}
