import '../../domain/entities/academy_entities.dart';
import '../../domain/repositories/academy_repository.dart';
import '../datasources/local_academy_mock_data.dart';

/// Local mock repository implementing [AcademyRepository].
class LocalAcademyRepository implements AcademyRepository {
  LocalAcademyRepository({
    this.simulateError = false,
    Set<String>? initialCompletedLessons,
    Set<String>? initialBookmarkedLessons,
  })  : _completedLessons = Set<String>.from(
          initialCompletedLessons ??
              const {
                'walk_01_natural_confident',
                'sit_01_office_posture',
                'body_01_eye_contact',
              },
        ),
        _bookmarkedLessons = Set<String>.from(
          initialBookmarkedLessons ??
              const {
                'walk_02_upright_posture',
                'body_07_calm_confident_presence',
              },
        );

  final bool simulateError;
  final Set<String> _completedLessons;
  final Set<String> _bookmarkedLessons;

  @override
  Future<List<AcademyLesson>> fetchLessons({AcademyTrack? track}) async {
    if (simulateError) {
      throw Exception('Unable to load academy curriculum right now.');
    }
    final all = LocalAcademyMockData.lessonsJson
        .map(AcademyLesson.fromJson)
        .toList();
    if (track == null) return all;
    return all.where((lesson) => lesson.track == track).toList();
  }

  @override
  Future<List<PracticeScenario>> fetchScenarios() async {
    if (simulateError) {
      throw Exception('Unable to load real-life practice scenarios.');
    }
    return LocalAcademyMockData.scenarios;
  }

  @override
  Future<List<DailyPracticeItem>> fetchDailyPractices() async {
    if (simulateError) {
      throw Exception('Unable to load daily practice routines.');
    }
    return LocalAcademyMockData.dailyPractices;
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

  @override
  Future<Set<String>> fetchBookmarkedLessonIds() async =>
      Set<String>.from(_bookmarkedLessons);

  @override
  Future<void> setLessonBookmarked(String lessonId, bool bookmarked) async {
    if (bookmarked) {
      _bookmarkedLessons.add(lessonId);
    } else {
      _bookmarkedLessons.remove(lessonId);
    }
  }
}
