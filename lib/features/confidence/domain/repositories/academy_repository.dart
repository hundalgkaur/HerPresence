import '../entities/academy_entities.dart';

/// Repository contract for Module 4 (structured for future REST API support).
abstract interface class AcademyRepository {
  Future<List<AcademyLesson>> fetchLessons({AcademyTrack? track});
  Future<List<PracticeScenario>> fetchScenarios();
  Future<List<DailyPracticeItem>> fetchDailyPractices();
  Future<Set<String>> fetchCompletedLessonIds();
  Future<void> setLessonCompleted(String lessonId, bool completed);
  Future<Set<String>> fetchBookmarkedLessonIds();
  Future<void> setLessonBookmarked(String lessonId, bool bookmarked);
}
