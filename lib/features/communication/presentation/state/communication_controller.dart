import 'package:flutter/material.dart';

import '../../data/repositories/local_communication_repository.dart';
import '../../domain/entities/communication_entities.dart';
import '../../domain/repositories/communication_repository.dart';

enum CommunicationLoadStatus { loading, ready, error }

/// Local state controller managing Communication Coach lessons, scenarios,
/// daily speaking challenges, explicit voice-practice consent, and progress tracking.
class CommunicationController extends ChangeNotifier {
  CommunicationController({
    CommunicationRepository? repository,
    int initialPracticeStreak = 12,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalCommunicationRepository(),
        _practiceStreak = initialPracticeStreak {
    if (autoLoad) {
      loadCommunicationData();
    }
  }

  final CommunicationRepository _repository;

  CommunicationLoadStatus _status = CommunicationLoadStatus.loading;
  String? _errorMessage;

  DailyCommunicationTip? _dailyTip;
  List<CommunicationLesson> _lessons = const [];
  List<ConversationScenario> _scenarios = const [];
  List<SpeakingChallenge> _speakingChallenges = const [];

  Set<String> _completedLessonIds = <String>{};
  final Map<String, String> _selectedScenarioOptions = <String, String>{};
  final Set<String> _completedChallengeIds = <String>{};

  CommunicationTrack? _selectedTrack;
  int _practiceStreak;
  bool _streakBumpedToday = false;

  /// Explicit user consent for local voice practice session.
  /// No audio recordings are ever stored without explicit consent.
  bool _voicePracticeConsentGranted = false;

  CommunicationLoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  DailyCommunicationTip? get dailyTip => _dailyTip;
  List<CommunicationLesson> get allLessons => _lessons;
  List<ConversationScenario> get scenarios => _scenarios;
  List<SpeakingChallenge> get speakingChallenges => _speakingChallenges;
  CommunicationTrack? get selectedTrack => _selectedTrack;

  int get completedLessonsCount => _completedLessonIds.length;
  int get totalLessonsCount => _lessons.length;
  int get completedScenariosCount => _selectedScenarioOptions.length;
  int get totalScenariosCount => _scenarios.length;
  int get completedChallengesCount => _completedChallengeIds.length;
  int get totalChallengesCount => _speakingChallenges.length;
  int get practiceStreak => _practiceStreak;
  bool get hasVoicePracticeConsent => _voicePracticeConsentGranted;

  double get overallProgress {
    final total = totalLessonsCount + totalScenariosCount + totalChallengesCount;
    if (total == 0) return 0;
    final completed = completedLessonsCount +
        completedScenariosCount +
        completedChallengesCount;
    return (completed / total).clamp(0.0, 1.0);
  }

  /// Speaking confidence score (baseline 74% + up to 26% from completed practice).
  int get speakingConfidencePercent => (74 + (overallProgress * 26)).round();

  List<CommunicationLesson> get filteredLessons {
    if (_selectedTrack == null) return _lessons;
    return _lessons.where((l) => l.track == _selectedTrack).toList();
  }

  Future<void> loadCommunicationData() async {
    _status = CommunicationLoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait<Object>([
        _repository.fetchDailyTip(),
        _repository.fetchLessons(),
        _repository.fetchScenarios(),
        _repository.fetchSpeakingChallenges(),
        _repository.fetchCompletedLessonIds(),
      ]);

      _dailyTip = results[0] as DailyCommunicationTip;
      _lessons = results[1] as List<CommunicationLesson>;
      _scenarios = results[2] as List<ConversationScenario>;
      _speakingChallenges = results[3] as List<SpeakingChallenge>;
      _completedLessonIds = results[4] as Set<String>;
      _status = CommunicationLoadStatus.ready;
    } catch (err) {
      _errorMessage = err.toString().replaceFirst('Exception: ', '');
      _status = CommunicationLoadStatus.error;
    }
    notifyListeners();
  }

  void selectTrack(CommunicationTrack? track) {
    if (_selectedTrack == track) return;
    _selectedTrack = track;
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

  String? selectedOptionForScenario(String scenarioId) =>
      _selectedScenarioOptions[scenarioId];

  void selectScenarioOption(String scenarioId, String optionId) {
    final firstTime = !_selectedScenarioOptions.containsKey(scenarioId);
    _selectedScenarioOptions[scenarioId] = optionId;
    if (firstTime) {
      _bumpStreakOnceToday();
    }
    notifyListeners();
  }

  bool isChallengeCompleted(String challengeId) =>
      _completedChallengeIds.contains(challengeId);

  void toggleChallengeCompleted(String challengeId) {
    if (_completedChallengeIds.contains(challengeId)) {
      _completedChallengeIds.remove(challengeId);
    } else {
      _completedChallengeIds.add(challengeId);
      _bumpStreakOnceToday();
    }
    notifyListeners();
  }

  void grantVoicePracticeConsent() {
    if (_voicePracticeConsentGranted) return;
    _voicePracticeConsentGranted = true;
    notifyListeners();
  }

  void revokeVoicePracticeConsent() {
    if (!_voicePracticeConsentGranted) return;
    _voicePracticeConsentGranted = false;
    notifyListeners();
  }

  void _bumpStreakOnceToday() {
    if (!_streakBumpedToday) {
      _practiceStreak += 1;
      _streakBumpedToday = true;
    }
  }
}

/// Inherited scope exposing [CommunicationController] across the widget tree.
class CommunicationScope extends InheritedNotifier<CommunicationController> {
  const CommunicationScope({
    super.key,
    required CommunicationController controller,
    required super.child,
  }) : super(notifier: controller);

  static CommunicationController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<CommunicationScope>();
    assert(scope != null, 'CommunicationScope not found in widget tree.');
    return scope!.notifier!;
  }
}
