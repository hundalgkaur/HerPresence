import 'package:flutter/material.dart';

import '../../data/repositories/local_academy_repository.dart';
import '../../domain/entities/academy_entities.dart';
import '../../domain/repositories/academy_repository.dart';

enum AcademyLoadStatus { loading, ready, error }

/// Local state controller managing Academy lessons, interactive cues,
/// real-life scenarios, daily practice sessions, streaks, and progress tracking.
class AcademyController extends ChangeNotifier {
  AcademyController({
    AcademyRepository? repository,
    int initialPracticeSessions = 5,
    int initialDailyStreak = 12,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalAcademyRepository(),
        _practiceSessions = initialPracticeSessions,
        _dailyStreak = initialDailyStreak {
    if (autoLoad) {
      loadAcademy();
    }
  }

  final AcademyRepository _repository;

  AcademyLoadStatus _status = AcademyLoadStatus.loading;
  String? _errorMessage;

  List<AcademyLesson> _lessons = const [];
  List<PracticeScenario> _scenarios = const [];
  List<DailyPracticeItem> _dailyPractices = const [];

  Set<String> _completedLessonIds = <String>{};
  Set<String> _bookmarkedLessonIds = <String>{};
  final Map<String, Set<int>> _checkedCues = <String, Set<int>>{
    'walk_02_upright_posture': {0, 1},
  };
  final Map<String, String> _selectedScenarioOptions = <String, String>{};
  final Set<String> _completedDailyPracticeIds = <String>{};

  AcademyTrack? _selectedTrack;
  int _practiceSessions;
  int _dailyStreak;
  bool _streakIncrementedToday = false;

  AcademyLoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  List<AcademyLesson> get allLessons => _lessons;
  List<PracticeScenario> get scenarios => _scenarios;
  List<DailyPracticeItem> get dailyPractices => _dailyPractices;
  AcademyTrack? get selectedTrack => _selectedTrack;

  int get completedLessonsCount => _completedLessonIds.length;
  int get totalLessonsCount => _lessons.length;
  int get practiceSessionsCount => _practiceSessions;
  int get dailyStreak => _dailyStreak;
  int get completedDailyPracticesTodayCount => _completedDailyPracticeIds.length;
  int get practicedScenariosCount => _selectedScenarioOptions.length;

  double get overallProgress {
    if (_lessons.isEmpty) return 0;
    return _completedLessonIds.length / _lessons.length;
  }

  List<AcademyLesson> get filteredLessons {
    if (_selectedTrack == null) return _lessons;
    return _lessons.where((l) => l.track == _selectedTrack).toList();
  }

  AcademyLesson? get nextRecommendedLesson {
    for (final lesson in _lessons) {
      if (!_completedLessonIds.contains(lesson.id)) {
        return lesson;
      }
    }
    return _lessons.isEmpty ? null : _lessons.first;
  }

  Future<void> loadAcademy() async {
    _status = AcademyLoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait<Object>([
        _repository.fetchLessons(),
        _repository.fetchScenarios(),
        _repository.fetchDailyPractices(),
        _repository.fetchCompletedLessonIds(),
        _repository.fetchBookmarkedLessonIds(),
      ]);

      _lessons = results[0] as List<AcademyLesson>;
      _scenarios = results[1] as List<PracticeScenario>;
      _dailyPractices = results[2] as List<DailyPracticeItem>;
      _completedLessonIds = results[3] as Set<String>;
      _bookmarkedLessonIds = results[4] as Set<String>;
      _status = AcademyLoadStatus.ready;
    } catch (err) {
      _errorMessage = err.toString().replaceFirst('Exception: ', '');
      _status = AcademyLoadStatus.error;
    }
    notifyListeners();
  }

  void selectTrack(AcademyTrack? track) {
    if (_selectedTrack == track) return;
    _selectedTrack = track;
    notifyListeners();
  }

  bool isLessonCompleted(String lessonId) =>
      _completedLessonIds.contains(lessonId);

  bool isLessonBookmarked(String lessonId) =>
      _bookmarkedLessonIds.contains(lessonId);

  bool isCueChecked(String lessonId, int cueIndex) {
    if (_completedLessonIds.contains(lessonId)) return true;
    return _checkedCues[lessonId]?.contains(cueIndex) ?? false;
  }

  double lessonProgress(AcademyLesson lesson) {
    if (_completedLessonIds.contains(lesson.id)) return 1.0;
    if (lesson.cues.isEmpty) return 0.0;
    final checkedCount = _checkedCues[lesson.id]?.length ?? 0;
    return (checkedCount / lesson.cues.length).clamp(0.0, 1.0);
  }

  double trackProgress(AcademyTrack track) {
    final trackLessons = _lessons.where((l) => l.track == track).toList();
    if (trackLessons.isEmpty) return 0.0;
    final done =
        trackLessons.where((l) => _completedLessonIds.contains(l.id)).length;
    return done / trackLessons.length;
  }

  void toggleCue(String lessonId, int cueIndex) {
    final set = _checkedCues.putIfAbsent(lessonId, () => <int>{});
    if (set.contains(cueIndex)) {
      set.remove(cueIndex);
    } else {
      set.add(cueIndex);
    }
    notifyListeners();
  }

  Future<void> toggleLessonCompleted(String lessonId) async {
    final willComplete = !_completedLessonIds.contains(lessonId);
    if (willComplete) {
      _completedLessonIds.add(lessonId);
      _practiceSessions += 1;
      _bumpStreakOnceToday();
    } else {
      _completedLessonIds.remove(lessonId);
    }
    await _repository.setLessonCompleted(lessonId, willComplete);
    notifyListeners();
  }

  Future<void> toggleLessonBookmarked(String lessonId) async {
    final willBookmark = !_bookmarkedLessonIds.contains(lessonId);
    if (willBookmark) {
      _bookmarkedLessonIds.add(lessonId);
    } else {
      _bookmarkedLessonIds.remove(lessonId);
    }
    await _repository.setLessonBookmarked(lessonId, willBookmark);
    notifyListeners();
  }

  String? selectedOptionForScenario(String scenarioId) =>
      _selectedScenarioOptions[scenarioId];

  void selectScenarioOption(String scenarioId, String optionId) {
    final isFirstAttempt = !_selectedScenarioOptions.containsKey(scenarioId);
    _selectedScenarioOptions[scenarioId] = optionId;
    if (isFirstAttempt) {
      _practiceSessions += 1;
      _bumpStreakOnceToday();
    }
    notifyListeners();
  }

  bool isDailyPracticeCompleted(String practiceId) =>
      _completedDailyPracticeIds.contains(practiceId);

  void toggleDailyPracticeCompleted(String practiceId) {
    if (_completedDailyPracticeIds.contains(practiceId)) {
      _completedDailyPracticeIds.remove(practiceId);
    } else {
      _completedDailyPracticeIds.add(practiceId);
      _practiceSessions += 1;
      _bumpStreakOnceToday();
    }
    notifyListeners();
  }

  void _bumpStreakOnceToday() {
    if (!_streakIncrementedToday) {
      _dailyStreak += 1;
      _streakIncrementedToday = true;
    }
  }
}

/// Inherited scope exposing [AcademyController] across the widget tree.
class AcademyScope extends InheritedNotifier<AcademyController> {
  const AcademyScope({
    super.key,
    required AcademyController controller,
    required super.child,
  }) : super(notifier: controller);

  static AcademyController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AcademyScope>();
    assert(scope != null, 'AcademyScope not found in widget tree.');
    return scope!.notifier!;
  }
}
