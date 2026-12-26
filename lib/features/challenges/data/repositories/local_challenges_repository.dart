import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../domain/entities/challenge_entities.dart';
import '../../domain/repositories/challenges_repository.dart';

/// Local JSON-backed persistence implementation of [ChallengesRepository].
/// Persists all private journal entries, completed 30-day programme days,
/// daily tasks, saved affirmations, and streaks locally on-device.
class LocalChallengesRepository implements ChallengesRepository {
  LocalChallengesRepository({
    this.persistToDisk = true,
    this.simulateError = false,
    ChallengesPersistedState? initialState,
  }) : _memoryState = initialState ?? _defaultState();

  static ChallengesPersistedState _defaultState() {
    return ChallengesPersistedState(
      completedProgramDays: {1, 2, 3, 4},
      completedTaskIds: {'task_mirror_practice'},
      journalEntries: [
        JournalEntry(
          id: 'journal_seed_1',
          createdAt: DateTime(2026, 12, 24, 20, 30),
          updatedAt: DateTime(2026, 12, 24, 20, 30),
          wentWellToday:
              'Paused two seconds before answering during our design review and shared my update clearly.',
          madeMeUncomfortable:
              'Felt a brief rush of nerves when asked an unexpected timeline question.',
          whatILearned:
              'Slowing down for one breath makes answers sound calmer and clearer.',
          improveTomorrow:
              'Practice an unhurried entrance before the morning stand-up.',
        ),
      ],
      savedAffirmationIds: {'aff_sr_1', 'aff_cm_3', 'aff_pb_1'},
      dailyStreak: 12,
      weeklyCompletedDays: [true, true, true, true, false, false, false],
      todayReflection: '',
    );
  }

  final bool persistToDisk;
  final bool simulateError;
  ChallengesPersistedState _memoryState;

  Future<File?> _resolveStorageFile() async {
    if (!persistToDisk) return null;
    try {
      final dir = await getApplicationDocumentsDirectory();
      return File('${dir.path}/her_presence_growth_v1.json');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<ChallengesPersistedState> loadState() async {
    if (simulateError) {
      throw Exception('Unable to load your daily confidence progress.');
    }

    final file = await _resolveStorageFile();
    if (file != null && await file.exists()) {
      try {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        _memoryState = ChallengesPersistedState.fromJson(decoded);
      } catch (_) {
        // Fallback safely to default seed state if local file is corrupted.
      }
    }
    return _memoryState;
  }

  @override
  Future<void> saveState(ChallengesPersistedState state) async {
    _memoryState = state;
    final file = await _resolveStorageFile();
    if (file != null) {
      try {
        await file.writeAsString(jsonEncode(state.toJson()));
      } catch (_) {
        // Retain in-memory state cleanly if filesystem write is unavailable.
      }
    }
  }
}
