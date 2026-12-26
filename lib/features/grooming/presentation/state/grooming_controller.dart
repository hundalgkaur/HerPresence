import 'package:flutter/material.dart';

import '../../data/repositories/local_grooming_repository.dart';
import '../../domain/entities/grooming_entities.dart';
import '../../domain/repositories/grooming_repository.dart';

enum GroomingLoadStatus { loading, ready, error }

/// Local state controller managing Grooming & Beauty lessons, interactive
/// checklists, saved beauty tips, completed routines, and daily streaks.
class GroomingController extends ChangeNotifier {
  GroomingController({
    GroomingRepository? repository,
    int initialDailyStreak = 12,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalGroomingRepository(),
        _dailyStreak = initialDailyStreak {
    if (autoLoad) {
      loadGroomingData();
    }
  }

  final GroomingRepository _repository;

  GroomingLoadStatus _status = GroomingLoadStatus.loading;
  String? _errorMessage;

  List<GroomingLesson> _lessons = const [];
  List<BeautyTip> _tips = const [];
  List<GroomingRoutine> _checklists = const [];

  Set<String> _completedLessonIds = <String>{};
  Set<String> _savedTipIds = <String>{};
  final Set<String> _checkedChecklistItems = <String>{'mg_1', 'mg_2'};

  GroomingCategory? _selectedCategory;
  int _dailyStreak;
  bool _streakBumpedToday = false;

  GroomingLoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  List<GroomingLesson> get allLessons => _lessons;
  List<BeautyTip> get allTips => _tips;
  List<GroomingRoutine> get checklists => _checklists;
  GroomingCategory? get selectedCategory => _selectedCategory;

  int get completedLessonsCount => _completedLessonIds.length;
  int get totalLessonsCount => _lessons.length;
  int get savedTipsCount => _savedTipIds.length;
  int get dailyStreak => _dailyStreak;

  int get completedRoutinesCount {
    return _checklists.where(isRoutineCompleted).length;
  }

  double get overallProgress {
    final total = totalLessonsCount + _checklists.length;
    if (total == 0) return 0;
    return ((completedLessonsCount + completedRoutinesCount) / total)
        .clamp(0.0, 1.0);
  }

  BeautyTip? get dailyTip => _tips.isEmpty ? null : _tips.first;

  List<GroomingLesson> lessonsForCategory(GroomingCategory category) {
    return _lessons.where((l) => l.category == category).toList();
  }

  List<GroomingLesson> get filteredLessons {
    if (_selectedCategory == null) return _lessons;
    return lessonsForCategory(_selectedCategory!);
  }

  List<BeautyTip> get savedTips {
    final fromTips = _tips.where((t) => _savedTipIds.contains(t.id)).toList();
    final fromLessons = _lessons
        .where((l) => _savedTipIds.contains('lesson_tip_${l.id}'))
        .map(
          (l) => BeautyTip(
            id: 'lesson_tip_${l.id}',
            categoryLabel: l.category.fullLabel,
            title: l.title,
            content: l.keyTip,
          ),
        )
        .toList();
    return [...fromTips, ...fromLessons];
  }

  Future<void> loadGroomingData() async {
    _status = GroomingLoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait<Object>([
        _repository.fetchLessons(),
        _repository.fetchBeautyTips(),
        _repository.fetchChecklists(),
        _repository.fetchCompletedLessonIds(),
        _repository.fetchSavedTipIds(),
      ]);

      _lessons = results[0] as List<GroomingLesson>;
      _tips = results[1] as List<BeautyTip>;
      _checklists = results[2] as List<GroomingRoutine>;
      _completedLessonIds = results[3] as Set<String>;
      _savedTipIds = results[4] as Set<String>;
      _status = GroomingLoadStatus.ready;
    } catch (err) {
      _errorMessage = err.toString().replaceFirst('Exception: ', '');
      _status = GroomingLoadStatus.error;
    }
    notifyListeners();
  }

  void selectCategory(GroomingCategory? category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  bool isLessonCompleted(String lessonId) =>
      _completedLessonIds.contains(lessonId);

  Future<void> toggleLessonCompleted(String lessonId) async {
    final willComplete = !_completedLessonIds.contains(lessonId);
    if (willComplete) {
      _completedLessonIds.add(lessonId);
      _bumpStreakOnceToday();
    } else {
      _completedLessonIds.remove(lessonId);
    }
    await _repository.setLessonCompleted(lessonId, willComplete);
    notifyListeners();
  }

  bool isTipSaved(String tipId) => _savedTipIds.contains(tipId);

  Future<void> toggleTipSaved(String tipId) async {
    final willSave = !_savedTipIds.contains(tipId);
    if (willSave) {
      _savedTipIds.add(tipId);
    } else {
      _savedTipIds.remove(tipId);
    }
    await _repository.setTipSaved(tipId, willSave);
    notifyListeners();
  }

  bool isChecklistItemChecked(String itemId) =>
      _checkedChecklistItems.contains(itemId);

  bool isRoutineCompleted(GroomingRoutine routine) {
    if (routine.items.isEmpty) return false;
    return routine.items.every((item) => _checkedChecklistItems.contains(item.id));
  }

  int checkedCountForRoutine(GroomingRoutine routine) {
    return routine.items
        .where((item) => _checkedChecklistItems.contains(item.id))
        .length;
  }

  void toggleChecklistItem(String itemId) {
    if (_checkedChecklistItems.contains(itemId)) {
      _checkedChecklistItems.remove(itemId);
    } else {
      _checkedChecklistItems.add(itemId);
      _bumpStreakOnceToday();
    }
    notifyListeners();
  }

  void _bumpStreakOnceToday() {
    if (!_streakBumpedToday) {
      _dailyStreak += 1;
      _streakBumpedToday = true;
    }
  }
}

/// Inherited scope exposing [GroomingController] across the widget tree.
class GroomingScope extends InheritedNotifier<GroomingController> {
  const GroomingScope({
    super.key,
    required GroomingController controller,
    required super.child,
  }) : super(notifier: controller);

  static GroomingController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<GroomingScope>();
    assert(scope != null, 'GroomingScope not found in widget tree.');
    return scope!.notifier!;
  }
}
