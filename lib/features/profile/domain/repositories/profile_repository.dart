import '../entities/user_profile.dart';

/// Repository contract for loading and saving the user's profile.
/// Async signatures keep the layer ready for future Node.js / Express.js
/// REST API integration while using local JSON persistence today.
abstract interface class ProfileRepository {
  UserProfile get currentProfile;
  Future<UserProfile> loadProfile();
  Future<void> saveProfile(UserProfile profile);
}
