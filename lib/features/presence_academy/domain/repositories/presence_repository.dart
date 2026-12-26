import '../entities/presence_entities.dart';

/// Repository contract for Presence Academy curriculum and user progress.
/// Structured asynchronously for seamless future migration to Node.js + Express + MongoDB.
abstract interface class PresenceRepository {
  List<PresenceLesson> getLessons();
  List<HabitToAvoidItem> getHabitsToAvoid();
  List<PresenceDailyChallenge> getDailyChallenges();

  Future<PresencePersistedState> loadProgress();
  Future<void> saveProgress(PresencePersistedState state);
}
