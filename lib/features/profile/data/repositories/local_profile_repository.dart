import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

/// Local JSON-backed repository for [UserProfile].
/// Starts with a clean, unpopulated profile (never hardcoded placeholder names
/// or fake body measurements) and persists user changes locally on-device.
class LocalProfileRepository implements ProfileRepository {
  LocalProfileRepository({
    UserProfile? initialProfile,
    this.persistToDisk = true,
    this.storageFilePath,
  }) : _currentProfile = initialProfile ?? UserProfile.empty;

  final bool persistToDisk;
  final String? storageFilePath;
  UserProfile _currentProfile;

  @override
  UserProfile get currentProfile => _currentProfile;

  Future<File?> _resolveStorageFile() async {
    if (!persistToDisk) return null;
    if (storageFilePath != null) {
      return File(storageFilePath!);
    }
    try {
      final dir = await getApplicationDocumentsDirectory();
      return File('${dir.path}/her_presence_profile_v1.json');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<UserProfile> loadProfile() async {
    final file = await _resolveStorageFile();
    if (file != null && await file.exists()) {
      try {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          _currentProfile = UserProfile.fromJson(decoded);
        }
      } catch (_) {
        // Safely retain current in-memory state if disk payload cannot be read.
      }
    }
    return _currentProfile;
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    _currentProfile = profile;
    final file = await _resolveStorageFile();
    if (file != null) {
      try {
        await file.writeAsString(jsonEncode(profile.toJson()));
      } catch (_) {
        // Keep in-memory state updated cleanly if disk write is unavailable.
      }
    }
  }
}
