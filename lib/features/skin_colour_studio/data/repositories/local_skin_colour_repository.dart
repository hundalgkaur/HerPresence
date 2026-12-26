import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/repositories/skin_colour_repository.dart';
import '../datasources/local_skin_colour_mock_data.dart';

/// Local JSON-backed persistence implementation of [SkinColourRepository].
/// Stores optional local photo paths, colour analysis results, saved swatches,
/// lookbook combinations, and routine progress privately on-device.
class LocalSkinColourRepository implements SkinColourRepository {
  LocalSkinColourRepository({
    this.persistToDisk = true,
    this.storageFilePath,
    SkinStudioPersistedState? initialState,
  }) : _memoryState = initialState ?? const SkinStudioPersistedState();

  final bool persistToDisk;
  final String? storageFilePath;
  SkinStudioPersistedState _memoryState;

  @override
  List<StudioColourSwatch> getColourCatalog() =>
      LocalSkinColourMockData.colourCatalog;

  @override
  List<SkincareEducationTopic> getSkincareTopics() =>
      LocalSkinColourMockData.skincareTopics;

  @override
  List<SkincareRoutineStep> getDefaultRoutineSteps() =>
      LocalSkinColourMockData.defaultRoutineSteps;

  Future<File?> _resolveStorageFile() async {
    if (!persistToDisk) return null;
    if (storageFilePath != null) return File(storageFilePath!);
    try {
      final dir = await getApplicationDocumentsDirectory();
      return File('${dir.path}/her_presence_skin_studio_v1.json');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<SkinStudioPersistedState> loadState() async {
    final file = await _resolveStorageFile();
    if (file != null && await file.exists()) {
      try {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          _memoryState = SkinStudioPersistedState.fromJson(decoded);
        }
      } catch (_) {
        // Retain current in-memory state if local file cannot be parsed.
      }
    }
    return _memoryState;
  }

  @override
  Future<void> saveState(SkinStudioPersistedState state) async {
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
