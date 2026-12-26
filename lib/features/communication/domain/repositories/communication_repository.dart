import '../entities/communication_entities.dart';

/// Repository contract for Module 5 (structured for future REST API integration).
abstract interface class CommunicationRepository {
  Future<DailyCommunicationTip> fetchDailyTip();
  Future<List<CommunicationLesson>> fetchLessons({CommunicationTrack? track});
  Future<List<ConversationScenario>> fetchScenarios();
  Future<List<SpeakingChallenge>> fetchSpeakingChallenges();
  Future<Set<String>> fetchCompletedLessonIds();
  Future<void> setLessonCompleted(String lessonId, bool completed);
}
