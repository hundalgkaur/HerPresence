import '../../domain/entities/grooming_entities.dart';
import '../../domain/repositories/grooming_repository.dart';
import '../datasources/local_grooming_mock_data.dart';

/// Local mock implementation of [GroomingRepository].
class LocalGroomingRepository implements GroomingRepository {
  LocalGroomingRepository({
    this.simulateError = false,
    Set<String>? initialCompletedLessons,
    Set<String>? initialSavedTipIds,
  })  : _completedLessonIds = Set<String>.from(
          initialCompletedLessons ??
              const {
                'makeup_01_five_min_natural',
                'skin_02_morning_routine',
                'groom_01_nail_care',
              },
        ),
        _savedTipIds = Set<String>.from(
          initialSavedTipIds ?? const {'tip_daily_spf', 'tip_patch_test'},
        );

  final bool simulateError;
  final Set<String> _completedLessonIds;
  final Set<String> _savedTipIds;

  @override
  Future<List<GroomingLesson>> fetchLessons({
    GroomingCategory? category,
  }) async {
    if (simulateError) {
      throw Exception('Unable to load grooming and beauty lessons right now.');
    }
    final all = LocalGroomingMockData.lessonsJson
        .map(GroomingLesson.fromJson)
        .toList();
    if (category == null) return all;
    return all.where((lesson) => lesson.category == category).toList();
  }

  @override
  Future<List<BeautyTip>> fetchBeautyTips() async {
    if (simulateError) {
      throw Exception('Unable to load beauty tips.');
    }
    return LocalGroomingMockData.beautyTips;
  }

  @override
  Future<List<GroomingRoutine>> fetchChecklists() async {
    if (simulateError) {
      throw Exception('Unable to load daily grooming checklists.');
    }
    return LocalGroomingMockData.checklists;
  }

  @override
  Future<Set<String>> fetchCompletedLessonIds() async =>
      Set<String>.from(_completedLessonIds);

  @override
  Future<void> setLessonCompleted(String lessonId, bool completed) async {
    if (completed) {
      _completedLessonIds.add(lessonId);
    } else {
      _completedLessonIds.remove(lessonId);
    }
  }

  @override
  Future<Set<String>> fetchSavedTipIds() async => Set<String>.from(_savedTipIds);

  @override
  Future<void> setTipSaved(String tipId, bool saved) async {
    if (saved) {
      _savedTipIds.add(tipId);
    } else {
      _savedTipIds.remove(tipId);
    }
  }
}
