import '../entities/challenge_entities.dart';

/// Repository contract for Module 7 (supports local JSON persistence now and REST APIs later).
abstract interface class ChallengesRepository {
  Future<ChallengesPersistedState> loadState();
  Future<void> saveState(ChallengesPersistedState state);
}
