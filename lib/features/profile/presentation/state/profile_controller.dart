import 'package:flutter/material.dart';

import '../../data/repositories/local_profile_repository.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

/// Single source of truth for the active [UserProfile] across the app.
/// Persists profile updates locally and exposes clean actions for registration,
/// sign-in, and profile editing without coupling UI to storage details.
class ProfileController extends ChangeNotifier {
  ProfileController({
    ProfileRepository? repository,
    bool autoLoad = true,
  }) : _repository = repository ?? LocalProfileRepository() {
    _profile = _repository.currentProfile;
    if (autoLoad) {
      load();
    }
  }

  final ProfileRepository _repository;
  late UserProfile _profile;
  int _mutationRevision = 0;

  UserProfile get profile => _profile;

  Future<void> load() async {
    final revisionBeforeLoad = _mutationRevision;
    final loaded = await _repository.loadProfile();
    if (_mutationRevision != revisionBeforeLoad) {
      return;
    }
    _profile = loaded;
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile updated) async {
    _mutationRevision++;
    _profile = updated;
    notifyListeners();
    await _repository.saveProfile(updated);
  }

  /// Stores the newly registered user's entered name, email, and optional
  /// primary presence goal while keeping all body measurements empty/optional.
  Future<void> registerUser({
    required String fullName,
    required String email,
    String? primaryGoal,
  }) async {
    final mappedGoal = _mapRegistrationGoal(primaryGoal);
    final registered = UserProfile(
      fullName: fullName.trim(),
      email: email.trim(),
      preferredLanguage: _profile.preferredLanguage,
      measurementUnit: MeasurementUnit.cm,
      measurements: const BodyMeasurements(),
      stylePreferences: const [],
      developmentGoals: mappedGoal != null ? [mappedGoal] : const [],
      showOptionalPhoto: false,
      showPrivateMetricsOnSummary: false,
    );
    await updateProfile(registered);
  }

  /// Updates the active session email on local sign-in while preserving
  /// matching saved profile data and never inventing placeholder names.
  Future<void> signInUser({required String email}) async {
    final normalizedEmail = email.trim();
    if (normalizedEmail.isEmpty) return;

    final matchesExisting =
        _profile.email.trim().toLowerCase() == normalizedEmail.toLowerCase();
    if (matchesExisting) {
      return;
    }

    await updateProfile(_profile.copyWith(email: normalizedEmail));
  }

  void setOptionalPhotoVisible(bool visible) {
    updateProfile(_profile.copyWith(showOptionalPhoto: visible));
  }

  void setPrivateMetricsVisibleOnSummary(bool visible) {
    updateProfile(_profile.copyWith(showPrivateMetricsOnSummary: visible));
  }

  static String? _mapRegistrationGoal(String? goal) {
    switch (goal) {
      case 'Style':
        return 'Improve dressing sense';
      case 'Posture':
        return 'Improve walking style';
      case 'Confidence':
        return 'Improve public confidence';
      case 'Communication':
        return 'Improve communication';
      default:
        return null;
    }
  }
}

/// Inherited scope exposing [ProfileController] across the widget tree
/// without introducing external state-management dependencies.
class ProfileScope extends InheritedNotifier<ProfileController> {
  const ProfileScope({
    super.key,
    required ProfileController controller,
    required super.child,
  }) : super(notifier: controller);

  static ProfileController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProfileScope>()
        ?.notifier;
  }

  static ProfileController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'ProfileScope not found in widget tree.');
    return controller!;
  }
}
