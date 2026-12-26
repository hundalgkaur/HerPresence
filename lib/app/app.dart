import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../features/challenges/presentation/state/challenges_controller.dart';
import '../features/communication/presentation/state/communication_controller.dart';
import '../features/confidence/presentation/state/academy_controller.dart';
import '../features/fashion/presentation/state/fashion_controller.dart';
import '../features/grooming/presentation/state/grooming_controller.dart';
import '../features/presence_academy/presentation/state/presence_controller.dart';
import '../features/profile/presentation/state/profile_controller.dart';
import '../features/skin_colour_studio/presentation/state/skin_colour_controller.dart';
import 'routes/app_router.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root widget for the HerPresence mobile application.
class HerPresenceApp extends StatefulWidget {
  const HerPresenceApp({
    super.key,
    this.profileController,
    this.fashionController,
    this.academyController,
    this.communicationController,
    this.groomingController,
    this.challengesController,
    this.skinColourController,
    this.presenceController,
    this.initialRoute = AppRoutes.splash,
  });

  final ProfileController? profileController;
  final FashionController? fashionController;
  final AcademyController? academyController;
  final CommunicationController? communicationController;
  final GroomingController? groomingController;
  final ChallengesController? challengesController;
  final SkinColourController? skinColourController;
  final PresenceController? presenceController;
  final String initialRoute;

  @override
  State<HerPresenceApp> createState() => _HerPresenceAppState();
}

class _HerPresenceAppState extends State<HerPresenceApp> {
  late final ProfileController _profileController;
  late final FashionController _fashionController;
  late final AcademyController _academyController;
  late final CommunicationController _communicationController;
  late final GroomingController _groomingController;
  late final ChallengesController _challengesController;
  late final SkinColourController _skinColourController;
  late final PresenceController _presenceController;

  late final bool _ownsProfileController;
  late final bool _ownsFashionController;
  late final bool _ownsAcademyController;
  late final bool _ownsCommunicationController;
  late final bool _ownsGroomingController;
  late final bool _ownsChallengesController;
  late final bool _ownsSkinColourController;
  late final bool _ownsPresenceController;

  @override
  void initState() {
    super.initState();
    _ownsProfileController = widget.profileController == null;
    _ownsFashionController = widget.fashionController == null;
    _ownsAcademyController = widget.academyController == null;
    _ownsCommunicationController = widget.communicationController == null;
    _ownsGroomingController = widget.groomingController == null;
    _ownsChallengesController = widget.challengesController == null;
    _ownsSkinColourController = widget.skinColourController == null;
    _ownsPresenceController = widget.presenceController == null;

    _profileController = widget.profileController ?? ProfileController();
    _fashionController = widget.fashionController ?? FashionController();
    _academyController = widget.academyController ?? AcademyController();
    _communicationController =
        widget.communicationController ?? CommunicationController();
    _groomingController = widget.groomingController ?? GroomingController();
    _challengesController =
        widget.challengesController ?? ChallengesController();
    _skinColourController =
        widget.skinColourController ?? SkinColourController();
    _presenceController = widget.presenceController ?? PresenceController();
  }

  @override
  void dispose() {
    if (_ownsProfileController) _profileController.dispose();
    if (_ownsFashionController) _fashionController.dispose();
    if (_ownsAcademyController) _academyController.dispose();
    if (_ownsCommunicationController) _communicationController.dispose();
    if (_ownsGroomingController) _groomingController.dispose();
    if (_ownsChallengesController) _challengesController.dispose();
    if (_ownsSkinColourController) _skinColourController.dispose();
    if (_ownsPresenceController) _presenceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileScope(
      controller: _profileController,
      child: FashionScope(
        controller: _fashionController,
        child: AcademyScope(
          controller: _academyController,
          child: CommunicationScope(
            controller: _communicationController,
            child: GroomingScope(
              controller: _groomingController,
              child: ChallengesScope(
                controller: _challengesController,
                child: SkinColourScope(
                  controller: _skinColourController,
                  child: PresenceScope(
                    controller: _presenceController,
                    child: MaterialApp(
                      title: AppConstants.appName,
                      debugShowCheckedModeBanner: false,
                      theme: AppTheme.light,
                      darkTheme: AppTheme.dark,
                      themeMode: ThemeMode.light,
                      initialRoute: widget.initialRoute,
                      onGenerateInitialRoutes: (initialRoute) => [
                        AppRouter.onGenerateRoute(
                          RouteSettings(name: initialRoute),
                        ),
                      ],
                      onGenerateRoute: AppRouter.onGenerateRoute,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
