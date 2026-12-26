import '../../domain/entities/communication_entities.dart';
import '../../domain/repositories/communication_repository.dart';
import '../datasources/local_communication_mock_data.dart';

/// Local mock implementation of [CommunicationRepository].
class LocalCommunicationRepository implements CommunicationRepository {
  LocalCommunicationRepository({
    this.simulateError = false,
    Set<String>? initialCompletedLessons,
  }) : _completedLessons = Set<String>.from(
          initialCompletedLessons ??
              const {
                'conf_01_introducing_yourself',
                'prof_01_talking_to_managers',
                'soc_01_starting_conversations',
                'bal_01_active_listening',
              },
        );

  final bool simulateError;
  final Set<String> _completedLessons;

  @override
  Future<DailyCommunicationTip> fetchDailyTip() async {
    if (simulateError) {
      throw Exception('Unable to load daily communication tip.');
    }
    return LocalCommunicationMockData.dailyTip;
  }

  @override
  Future<List<CommunicationLesson>> fetchLessons({
    CommunicationTrack? track,
  }) async {
    if (simulateError) {
      throw Exception('Unable to load communication lessons right now.');
    }
    final all = LocalCommunicationMockData.lessonsJson
        .map(CommunicationLesson.fromJson)
        .toList();
    if (track == null) return all;
    return all.where((lesson) => lesson.track == track).toList();
  }

  @override
  Future<List<ConversationScenario>> fetchScenarios() async {
    if (simulateError) {
      throw Exception('Unable to load conversation scenarios.');
    }
    return LocalCommunicationMockData.scenarios;
  }

  @override
  Future<List<SpeakingChallenge>> fetchSpeakingChallenges() async {
    if (simulateError) {
      throw Exception('Unable to load daily speaking challenges.');
    }
    return LocalCommunicationMockData.speakingChallenges;
  }

  @override
  Future<Set<String>> fetchCompletedLessonIds() async =>
      Set<String>.from(_completedLessons);

  @override
  Future<void> setLessonCompleted(String lessonId, bool completed) async {
    if (completed) {
      _completedLessons.add(lessonId);
    } else {
      _completedLessons.remove(lessonId);
    }
  }
}
