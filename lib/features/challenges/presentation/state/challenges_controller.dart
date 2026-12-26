import 'package:flutter/material.dart';

import '../../data/datasources/local_challenges_mock_data.dart';
import '../../data/repositories/local_challenges_repository.dart';
import '../../domain/entities/challenge_entities.dart';
import '../../domain/repositories/challenges_repository.dart';

enum ChallengesLoadStatus { loading, ready, error }

/// Local persisted state controller managing Module 7: Daily Confidence,
/// 30-Day Programme, Daily Tasks, Private Growth Journal, Affirmations, and Progress.
class ChallengesController extends ChangeNotifier {
  ChallengesController({
    ChallengesRepository? repository,
    bool autoLoad = true,
  }) : _repository = repository ?? LocalChallengesRepository() {
    if (autoLoad) {
      load();
    }
  }

  final ChallengesRepository _repository;

  ChallengesLoadStatus _status = ChallengesLoadStatus.loading;
  String? _errorMessage;

  Set<int> _completedProgramDays = <int>{};
  Set<String> _completedTaskIds = <String>{};
  List<JournalEntry> _journalEntries = <JournalEntry>[];
  Set<String> _savedAffirmationIds = <String>{};
  int _dailyStreak = 12;
  List<bool> _weeklyCompletedDays = List<bool>.filled(7, false);
  String _todayReflection = '';
  bool _streakIncrementedToday = false;

  ChallengesLoadStatus get status => _status;
  String? get errorMessage => _errorMessage;

  List<ConfidenceDayChallenge> get programmeDays =>
      LocalChallengesMockData.thirtyDayProgramme;
  List<DailyConfidenceTask> get dailyTasks =>
      LocalChallengesMockData.dailyTasks;
  List<AffirmationItem> get affirmations =>
      LocalChallengesMockData.affirmations;
  String get motivationalMessage =>
      LocalChallengesMockData.dailyMotivationalMessage;

  Set<int> get completedProgramDays => Set<int>.unmodifiable(_completedProgramDays);
  Set<String> get completedTaskIds => Set<String>.unmodifiable(_completedTaskIds);
  List<JournalEntry> get journalEntries =>
      List<JournalEntry>.unmodifiable(_journalEntries);
  Set<String> get savedAffirmationIds =>
      Set<String>.unmodifiable(_savedAffirmationIds);
  int get dailyStreak => _dailyStreak;
  List<bool> get weeklyCompletedDays =>
      List<bool>.unmodifiable(_weeklyCompletedDays);
  String get todayReflection => _todayReflection;

  int get completedProgramDaysCount => _completedProgramDays.length;
  int get completedTasksCount => _completedTaskIds.length;
  int get totalCompletedActivities =>
      completedProgramDaysCount + completedTasksCount;
  int get weeklyActiveDaysCount =>
      _weeklyCompletedDays.where((done) => done).length;

  double get programmeProgress => programmeDays.isEmpty
      ? 0
      : (completedProgramDaysCount / programmeDays.length).clamp(0.0, 1.0);

  double get dailyTasksProgress => dailyTasks.isEmpty
      ? 0
      : (completedTasksCount / dailyTasks.length).clamp(0.0, 1.0);

  double get overallProgress {
    final total = programmeDays.length + dailyTasks.length;
    if (total == 0) return 0;
    return (totalCompletedActivities / total).clamp(0.0, 1.0);
  }

  /// Next active day in the 30-Day Confidence Programme (featured as Today's Spotlight).
  ConfidenceDayChallenge get todaysActivity {
    for (final day in programmeDays) {
      if (!_completedProgramDays.contains(day.dayNumber)) {
        return day;
      }
    }
    return programmeDays.last;
  }

  List<AffirmationItem> get savedAffirmations => affirmations
      .where((a) => _savedAffirmationIds.contains(a.id))
      .toList();

  List<PersonalAchievement> get achievements => [
        PersonalAchievement(
          id: 'ach_first_step',
          title: 'First Step',
          description: 'Complete your first confidence activity',
          isUnlocked: totalCompletedActivities >= 1,
        ),
        PersonalAchievement(
          id: 'ach_week_one',
          title: 'Steady Rhythm',
          description: 'Complete 4 or more days in the 30-day programme',
          isUnlocked: completedProgramDaysCount >= 4,
        ),
        PersonalAchievement(
          id: 'ach_journal',
          title: 'Reflective Mind',
          description: 'Save at least one private journal reflection',
          isUnlocked: _journalEntries.isNotEmpty,
        ),
        PersonalAchievement(
          id: 'ach_affirmations',
          title: 'Kind Self-Talk',
          description: 'Curate 3 or more favourite affirmations',
          isUnlocked: _savedAffirmationIds.length >= 3,
        ),
        PersonalAchievement(
          id: 'ach_halfway',
          title: 'Halfway Poise',
          description: 'Complete 15 days of the 30-day programme',
          isUnlocked: completedProgramDaysCount >= 15,
        ),
        PersonalAchievement(
          id: 'ach_graduate',
          title: '30-Day Presence',
          description: 'Finish all 30 days of the confidence programme',
          isUnlocked: completedProgramDaysCount >= 30,
        ),
      ];

  Future<void> load() async {
    _status = ChallengesLoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final persisted = await _repository.loadState();
      _completedProgramDays = Set<int>.from(persisted.completedProgramDays);
      _completedTaskIds = Set<String>.from(persisted.completedTaskIds);
      _journalEntries = List<JournalEntry>.from(persisted.journalEntries);
      _savedAffirmationIds = Set<String>.from(persisted.savedAffirmationIds);
      _dailyStreak = persisted.dailyStreak;
      _weeklyCompletedDays = List<bool>.from(persisted.weeklyCompletedDays);
      if (_weeklyCompletedDays.length != 7) {
        _weeklyCompletedDays = List<bool>.filled(7, false);
      }
      _todayReflection = persisted.todayReflection;
      _status = ChallengesLoadStatus.ready;
    } catch (err) {
      _errorMessage = err.toString().replaceFirst('Exception: ', '');
      _status = ChallengesLoadStatus.error;
    }
    notifyListeners();
  }

  bool isProgramDayCompleted(int dayNumber) =>
      _completedProgramDays.contains(dayNumber);

  Future<void> toggleProgramDayCompleted(
    int dayNumber, {
    String? reflection,
  }) async {
    if (reflection != null && reflection.trim().isNotEmpty) {
      _todayReflection = reflection.trim();
    }
    if (_completedProgramDays.contains(dayNumber)) {
      _completedProgramDays.remove(dayNumber);
    } else {
      _completedProgramDays.add(dayNumber);
      _markTodayActive();
    }
    await _persist();
    notifyListeners();
  }

  bool isTaskCompleted(String taskId) => _completedTaskIds.contains(taskId);

  Future<void> toggleTaskCompleted(String taskId) async {
    if (_completedTaskIds.contains(taskId)) {
      _completedTaskIds.remove(taskId);
    } else {
      _completedTaskIds.add(taskId);
      _markTodayActive();
    }
    await _persist();
    notifyListeners();
  }

  bool isAffirmationSaved(String affirmationId) =>
      _savedAffirmationIds.contains(affirmationId);

  Future<void> toggleAffirmationSaved(String affirmationId) async {
    if (_savedAffirmationIds.contains(affirmationId)) {
      _savedAffirmationIds.remove(affirmationId);
    } else {
      _savedAffirmationIds.add(affirmationId);
    }
    await _persist();
    notifyListeners();
  }

  Future<void> addJournalEntry({
    required String wentWellToday,
    required String madeMeUncomfortable,
    required String whatILearned,
    required String improveTomorrow,
  }) async {
    final now = DateTime.now();
    final entry = JournalEntry(
      id: 'journal_${now.microsecondsSinceEpoch}',
      createdAt: now,
      updatedAt: now,
      wentWellToday: wentWellToday.trim(),
      madeMeUncomfortable: madeMeUncomfortable.trim(),
      whatILearned: whatILearned.trim(),
      improveTomorrow: improveTomorrow.trim(),
    );
    _journalEntries.insert(0, entry);
    _markTodayActive();
    await _persist();
    notifyListeners();
  }

  Future<void> updateJournalEntry({
    required String id,
    required String wentWellToday,
    required String madeMeUncomfortable,
    required String whatILearned,
    required String improveTomorrow,
  }) async {
    final index = _journalEntries.indexWhere((e) => e.id == id);
    if (index == -1) return;
    _journalEntries[index] = _journalEntries[index].copyWith(
      updatedAt: DateTime.now(),
      wentWellToday: wentWellToday.trim(),
      madeMeUncomfortable: madeMeUncomfortable.trim(),
      whatILearned: whatILearned.trim(),
      improveTomorrow: improveTomorrow.trim(),
    );
    await _persist();
    notifyListeners();
  }

  Future<void> deleteJournalEntry(String id) async {
    _journalEntries.removeWhere((e) => e.id == id);
    await _persist();
    notifyListeners();
  }

  void _markTodayActive() {
    // Index 4 represents Friday (current active day on the Stitch weekly strip).
    _weeklyCompletedDays[4] = true;
    if (!_streakIncrementedToday) {
      _dailyStreak += 1;
      _streakIncrementedToday = true;
    }
  }

  Future<void> _persist() async {
    await _repository.saveState(
      ChallengesPersistedState(
        completedProgramDays: _completedProgramDays,
        completedTaskIds: _completedTaskIds,
        journalEntries: _journalEntries,
        savedAffirmationIds: _savedAffirmationIds,
        dailyStreak: _dailyStreak,
        weeklyCompletedDays: _weeklyCompletedDays,
        todayReflection: _todayReflection,
      ),
    );
  }
}

/// Inherited scope exposing [ChallengesController] across the widget tree.
class ChallengesScope extends InheritedNotifier<ChallengesController> {
  const ChallengesScope({
    super.key,
    required ChallengesController controller,
    required super.child,
  }) : super(notifier: controller);

  static ChallengesController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ChallengesScope>();
    assert(scope != null, 'ChallengesScope not found in widget tree.');
    return scope!.notifier!;
  }
}
