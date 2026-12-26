import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/dashboard/presentation/screens/home_dashboard_screen.dart';
import 'package:her_presence/features/fashion/presentation/screens/fashion_stylist_screen.dart';
import 'package:her_presence/features/profile/data/repositories/local_profile_repository.dart';
import 'package:her_presence/features/profile/domain/entities/user_profile.dart';
import 'package:her_presence/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:her_presence/features/profile/presentation/screens/personal_profile_screen.dart';
import 'package:her_presence/features/profile/presentation/state/profile_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('BodyMeasurements & UserProfile domain integrity', () {
    test('default profile never contains placeholder user data or fake measurements',
        () {
      const empty = UserProfile.empty;
      expect(empty.fullName, isEmpty);
      expect(empty.email, isEmpty);
      expect(empty.age, isNull);
      expect(empty.height, isNull);
      expect(empty.weightKg, isNull);
      expect(empty.location, isNull);
      expect(empty.measurements.hasAny, isFalse);
      expect(empty.measurements.shoulder, isNull);
      expect(empty.measurements.bust, isNull);
      expect(empty.measurements.waist, isNull);
      expect(empty.measurements.hips, isNull);
      expect(empty.formattedHeight, 'Not provided');
      expect(empty.formattedAge, 'Not provided');
      expect(empty.formattedWeight, 'Not provided');
      expect(empty.formattedLocation, 'Not provided');
      expect(empty.formattedEmail, 'Not provided');
      expect(empty.measurements.computeStylingGuide(), isNull);
    });

    test('computes approximate styling category from garment ratios only', () {
      const balanced = BodyMeasurements(
        shoulder: 92,
        bust: 90,
        waist: 68,
        hips: 94,
      );
      final guide = balanced.computeStylingGuide();
      expect(guide, isNotNull);
      expect(guide!.category, 'Balanced Defined-Waist Silhouette');
      expect(
        ProportionGuideResult.disclaimer.toLowerCase(),
        contains('not a medical or attractiveness assessment'),
      );
    });

    test('persists registered user profile locally to JSON and reloads accurately',
        () async {
      final tempDir = await Directory.systemTemp.createTemp('hp_profile_test_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final filePath = '${tempDir.path}/profile.json';
      final writerRepo = LocalProfileRepository(
        persistToDisk: true,
        storageFilePath: filePath,
      );
      final writerController = ProfileController(
        repository: writerRepo,
        autoLoad: false,
      );

      await writerController.registerUser(
        fullName: 'Gagandeep Kaur',
        email: 'gagandeep@example.com',
        primaryGoal: 'Confidence',
      );

      // Simulate app restart with a fresh repository + controller reading disk
      final readerRepo = LocalProfileRepository(
        persistToDisk: true,
        storageFilePath: filePath,
      );
      final readerController = ProfileController(
        repository: readerRepo,
        autoLoad: false,
      );
      await readerController.load();

      final restored = readerController.profile;
      expect(restored.fullName, 'Gagandeep Kaur');
      expect(restored.email, 'gagandeep@example.com');
      expect(restored.age, isNull);
      expect(restored.height, isNull);
      expect(restored.weightKg, isNull);
      expect(restored.location, isNull);
      expect(restored.measurements.hasAny, isFalse);
      expect(restored.developmentGoals, ['Improve public confidence']);
    });
  });

  group('Module 2: Registration-to-Profile consistency & Optional Measurements',
      () {
    testWidgets(
      'registers new user, displays entered name and email, shows "Not provided" for empty measurements, and stays consistent across screens',
      (tester) async {
        final controller = ProfileController(
          repository: LocalProfileRepository(persistToDisk: false),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: controller,
            initialRoute: AppRoutes.register,
          ),
        );
        await tester.pumpAndSettle();

        // 1. Register with Gagandeep Kaur & email
        await tester.enterText(
          find.byType(TextFormField).at(0),
          'Gagandeep Kaur',
        );
        await tester.enterText(
          find.byType(TextFormField).at(1),
          'gagandeep@example.com',
        );
        await tester.enterText(
          find.byType(TextFormField).at(2),
          'presence123',
        );
        await tester.ensureVisible(find.text('Create Account'));
        await tester.tap(find.text('Create Account'));
        await tester.pumpAndSettle();

        // Dashboard reflects registered user name and never shows Elena Vance
        expect(find.byType(HomeDashboardScreen), findsOneWidget);
        expect(find.text('Good morning, Gagandeep'), findsOneWidget);
        expect(find.textContaining('Elena'), findsNothing);

        // 2. Open Profile screen
        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        // 3 & 4. Verify registered name and email appear
        expect(find.byType(PersonalProfileScreen), findsOneWidget);
        expect(find.text('Gagandeep Kaur'), findsOneWidget);
        expect(find.text('gagandeep@example.com'), findsWidgets);
        expect(find.textContaining('Elena'), findsNothing);
        expect(find.textContaining('Alina'), findsNothing);

        // 5 & 6. Verify body measurements are not populated and display "Not provided"
        expect(controller.profile.measurements.hasAny, isFalse);
        expect(find.text('Body Measurements'), findsOneWidget);
        expect(find.text('Not provided'), findsWidgets);

        // Open Edit Profile and verify all optional measurement fields are blank
        await tester.ensureVisible(find.text('Edit Profile & Preferences'));
        await tester.tap(find.text('Edit Profile & Preferences'));
        await tester.pumpAndSettle();

        expect(find.byType(EditProfileScreen), findsOneWidget);
        final fields = tester
            .widgetList<TextFormField>(find.byType(TextFormField))
            .toList();
        expect(fields[0].controller?.text, 'Gagandeep Kaur');
        expect(fields[1].controller?.text, 'gagandeep@example.com');
        // Age, Height, Weight, Location, Shoulder, Bust, Waist, Hips must all be empty
        for (var i = 2; i < fields.length; i++) {
          expect(
            fields[i].controller?.text,
            isEmpty,
            reason: 'Optional field at index $i must not be pre-populated.',
          );
        }

        // Return to Profile
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        expect(find.byType(PersonalProfileScreen), findsOneWidget);

        // 7. Navigate across Stylist -> Home -> Profile and verify consistency
        await tester.tap(find.text('Stylist'));
        await tester.pumpAndSettle();
        expect(find.byType(FashionStylistScreen), findsOneWidget);
        expect(find.textContaining('Curated for Gagandeep'), findsOneWidget);

        await tester.tap(find.text('Home'));
        await tester.pumpAndSettle();
        expect(find.text('Good morning, Gagandeep'), findsOneWidget);

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();
        expect(find.text('Gagandeep Kaur'), findsOneWidget);
        expect(find.text('gagandeep@example.com'), findsWidgets);
        expect(find.text('Not provided'), findsWidgets);
      },
    );

    testWidgets(
      'validates fields, converts cm/inches, computes styling guide, and saves optional edits',
      (tester) async {
        final controller = ProfileController(
          repository: LocalProfileRepository(
            persistToDisk: false,
            initialProfile: const UserProfile(
              fullName: 'Gagandeep Kaur',
              email: 'gagandeep@example.com',
            ),
          ),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: controller,
            initialRoute: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        // Open Edit Profile
        await tester.ensureVisible(find.text('Edit Profile & Preferences'));
        await tester.tap(find.text('Edit Profile & Preferences'));
        await tester.pumpAndSettle();

        // Clear full name & enter invalid age to verify validation
        await tester.enterText(find.byType(TextFormField).at(0), '');
        await tester.enterText(find.byType(TextFormField).at(2), '5');

        await tester.ensureVisible(find.text('Save Profile'));
        await tester.tap(find.text('Save Profile'));
        await tester.pumpAndSettle();

        expect(find.text('Please enter your full name.'), findsOneWidget);
        expect(
          find.text('Please enter an age between 13 and 110.'),
          findsOneWidget,
        );

        // Fill valid personal information (leaving weight optional/blank)
        await tester.ensureVisible(find.byType(TextFormField).at(0));
        await tester.enterText(find.byType(TextFormField).at(0), 'Meera Kapoor');
        await tester.enterText(
          find.byType(TextFormField).at(1),
          'meera@example.com',
        );
        await tester.enterText(find.byType(TextFormField).at(2), '31');
        await tester.enterText(find.byType(TextFormField).at(3), '165');
        await tester.enterText(find.byType(TextFormField).at(4), '');
        await tester.enterText(find.byType(TextFormField).at(5), 'Mumbai');

        // Enter optional body measurements in cm -> triggers styling guide banner
        await tester.ensureVisible(find.byType(TextFormField).at(6));
        await tester.enterText(find.byType(TextFormField).at(6), '92');
        await tester.enterText(find.byType(TextFormField).at(7), '90');
        await tester.enterText(find.byType(TextFormField).at(8), '68');
        await tester.enterText(find.byType(TextFormField).at(9), '94');
        await tester.pumpAndSettle();

        expect(find.text('Styling Proportion Guide'), findsOneWidget);
        expect(
          find.text('Balanced Defined-Waist Silhouette'),
          findsOneWidget,
        );
        expect(
          find.text(ProportionGuideResult.disclaimer),
          findsOneWidget,
        );

        // Switch measurement unit from cm to inches
        await tester.ensureVisible(find.text('inches'));
        await tester.tap(find.text('inches'));
        await tester.pumpAndSettle();
        expect(find.text('Shoulder (in)'), findsOneWidget);

        // Toggle Style Preferences & Development Goals
        await tester.ensureVisible(find.text('Traditional Indian'));
        await tester.tap(find.text('Traditional Indian'));
        await tester.ensureVisible(find.text('Party wear'));
        await tester.tap(find.text('Party wear'));

        await tester.ensureVisible(find.text('Improve communication'));
        await tester.tap(find.text('Improve communication'));
        await tester.ensureVisible(
          find.text('Develop professional personality'),
        );
        await tester.tap(find.text('Develop professional personality'));
        await tester.pumpAndSettle();

        // Save Profile
        await tester.ensureVisible(find.text('Save Profile'));
        await tester.tap(find.text('Save Profile'));
        await tester.pumpAndSettle();

        // Verify returned to Profile Summary with updated local data
        expect(find.byType(PersonalProfileScreen), findsOneWidget);
        expect(find.text('Meera Kapoor'), findsOneWidget);
        expect(find.text('meera@example.com'), findsWidgets);
        expect(find.text('Mumbai'), findsOneWidget);
        expect(find.text('Traditional Indian'), findsOneWidget);
        expect(find.text('Party wear'), findsOneWidget);
        expect(find.text('Improve communication'), findsOneWidget);
        expect(find.text('Develop professional personality'), findsOneWidget);
        // Sensitive private metrics remain hidden by default on summary
        expect(find.text('Hidden · Stored locally'), findsWidgets);
      },
    );

    testWidgets(
      'Privacy sheet toggles optional photo and private metrics visibility',
      (tester) async {
        final controller = ProfileController(
          repository: LocalProfileRepository(persistToDisk: false),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: controller,
            initialRoute: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        expect(controller.profile.showOptionalPhoto, isFalse);

        await tester.ensureVisible(find.text('Privacy'));
        await tester.tap(find.text('Privacy'));
        await tester.pumpAndSettle();

        expect(find.text('Privacy & Local Data'), findsOneWidget);

        // Toggle optional photo ON & reveal private metrics ON
        await tester.tap(find.text('Show profile photograph (optional)'));
        await tester.tap(find.text('Show private metrics on summary'));
        await tester.pumpAndSettle();

        expect(controller.profile.showOptionalPhoto, isTrue);
        expect(controller.profile.showPrivateMetricsOnSummary, isTrue);
      },
    );

    testWidgets(
      'Profile Summary renders cleanly on compact 360x640 viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(
              repository: LocalProfileRepository(
                persistToDisk: false,
                initialProfile: const UserProfile(
                  fullName: 'Gagandeep Kaur',
                  email: 'gagandeep@example.com',
                ),
              ),
              autoLoad: false,
            ),
            initialRoute: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Gagandeep Kaur'), findsOneWidget);
        expect(find.text('gagandeep@example.com'), findsWidgets);
        expect(find.text('Not provided'), findsWidgets);
        expect(find.text('Style & Posture Profile'), findsOneWidget);
      },
    );
  });
}
