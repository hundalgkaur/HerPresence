import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../domain/entities/presence_entities.dart';
import '../../domain/repositories/presence_repository.dart';
import '../datasources/local_presence_mock_data.dart';

/// Local JSON-backed persistence for Presence Academy progress & preferences.
class LocalPresenceRepository implements PresenceRepository {
  LocalPresenceRepository({
    this.persistToDisk = true,
    this.storageFilePath,
    PresencePersistedState? initialState,
  }) : _memoryState = initialState ?? const PresencePersistedState();

  final bool persistToDisk;
  final String? storageFilePath;
  PresencePersistedState _memoryState;

  @override
  List<PresenceLesson> getLessons() => LocalPresenceMockData.lessons;

  @override
  List<HabitToAvoidItem> getHabitsToAvoid() =>
      LocalPresenceMockData.habitsToAvoid;

  @override
  List<PresenceDailyChallenge> getDailyChallenges() =>
      LocalPresenceMockData.dailyChallenges;

  Future<File?> _resolveStorageFile() async {
    if (!persistToDisk) return null;
    if (storageFilePath != null) return File(storageFilePath!);
    try {
      final dir = await getApplicationDocumentsDirectory();
      return File('${dir.path}/her_presence_presence_academy_v1.json');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<PresencePersistedState> loadProgress() async {
    final file = await _resolveStorageFile();
    if (file != null && await file.exists()) {
      try {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          _memoryState = PresencePersistedState.fromJson(decoded);
        }
      } catch (_) {
        // Safely retain in-memory progress if local file cannot be parsed.
      }
    }
    return _memoryState;
  }

  @override
  Future<void> saveProgress(PresencePersistedState state) async {
    _memoryState = state;
    final file = await _resolveStorageFile();
    if (file != null) {
      try {
        await file.writeAsString(jsonEncode(state.toJson()));
      } catch (_) {
        // Keep in-memory state updated cleanly if disk write is unavailable.
      }
    }
  }
}
