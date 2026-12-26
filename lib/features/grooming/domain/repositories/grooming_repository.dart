import '../entities/grooming_entities.dart';

/// Repository contract for Module 6 (structured for future REST API integration).
abstract interface class GroomingRepository {
  Future<List<GroomingLesson>> fetchLessons({GroomingCategory? category});
  Future<List<BeautyTip>> fetchBeautyTips();
  Future<List<GroomingRoutine>> fetchChecklists();
  Future<Set<String>> fetchCompletedLessonIds();
  Future<void> setLessonCompleted(String lessonId, bool completed);
  Future<Set<String>> fetchSavedTipIds();
  Future<void> setTipSaved(String tipId, bool saved);
}
