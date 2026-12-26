import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/communication/data/datasources/local_communication_mock_data.dart';
import 'package:her_presence/features/communication/data/repositories/local_communication_repository.dart';
import 'package:her_presence/features/communication/domain/entities/communication_entities.dart';
import 'package:her_presence/features/communication/presentation/screens/communication_coach_screen.dart';
import 'package:her_presence/features/communication/presentation/screens/communication_lesson_detail_screen.dart';
import 'package:her_presence/features/communication/presentation/screens/conversation_simulator_screen.dart';
import 'package:her_presence/features/communication/presentation/screens/daily_speaking_challenges_screen.dart';
import 'package:her_presence/features/communication/presentation/state/communication_controller.dart';
import 'package:her_presence/features/confidence/presentation/state/academy_controller.dart';
import 'package:her_presence/features/fashion/presentation/state/fashion_controller.dart';
import 'package:her_presence/features/profile/presentation/state/profile_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Communication Coach catalog integrity', () {
    test('contains all 28 lessons (7 per track), 6 scenarios, and 5 challenges',
        () {
      final lessons = LocalCommunicationMockData.lessonsJson
          .map(CommunicationLesson.fromJson)
          .toList();

      expect(lessons.length, 28);
      for (final track in CommunicationTrack.values) {
        expect(
          lessons.where((l) => l.track == track).length,
          7,
          reason: 'Expected 7 lessons in ${track.fullLabel}',
        );
      }

      expect(LocalCommunicationMockData.scenarios.length, 6);
      expect(LocalCommunicationMockData.speakingChallenges.length, 5);

      // Verify JSON round-trip
      final first = lessons.first;
      final restored = CommunicationLesson.fromJson(first.toJson());
      expect(restored.id, first.id);
      expect(restored.title, first.title);
      expect(restored.track, first.track);
    });
  });

  group('Module 5: Communication & Personality Development Coach UI & Flows', () {
    testWidgets(
      'navigates from Home Dashboard to Communication Coach, filters lessons, opens detail, and updates progress',
      (tester) async {
        final commController = CommunicationController(
          repository: LocalCommunicationRepository(
            initialCompletedLessons: const {},
          ),
          initialPracticeStreak: 12,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: commController,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Tap Communication Coach practice tile on Home Dashboard
        await tester.ensureVisible(find.text('Communication Coach'));
        await tester.tap(find.text('Communication Coach'));
        await tester.pumpAndSettle();

        expect(find.byType(CommunicationCoachScreen), findsOneWidget);
        expect(find.text('Daily Communication Tip'), findsOneWidget);
        expect(find.text('Lessons 0/28'), findsOneWidget);

        // Filter to Professional Communication track
        final professionalChip = find.text('Professional').first;
        await tester.ensureVisible(professionalChip);
        await tester.tap(professionalChip);
        await tester.pumpAndSettle();

        expect(find.text('Talking to managers'), findsOneWidget);
        expect(find.text('Giving project updates'), findsOneWidget);

        // Open Lesson Detail
        await tester.ensureVisible(find.text('Talking to managers'));
        await tester.tap(find.text('Talking to managers'));
        await tester.pumpAndSettle();

        expect(find.byType(CommunicationLessonDetailScreen), findsOneWidget);
        expect(find.text('Key Principles'), findsOneWidget);
        expect(find.text('Real-World Example'), findsOneWidget);
        expect(find.text('Phrases You Can Use'), findsOneWidget);

        // Mark Lesson Complete
        await tester.ensureVisible(find.text('Mark Lesson Complete'));
        await tester.tap(find.text('Mark Lesson Complete'));
        await tester.pumpAndSettle();

        expect(commController.completedLessonsCount, 1);
        expect(commController.practiceStreak, 13);
        expect(find.text('Lesson Completed'), findsOneWidget);

        // Return to Communication Coach and verify live progress chip updated
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        expect(find.text('Lessons 1/28'), findsOneWidget);
      },
    );

    testWidgets(
      'Conversation Simulator selects response, displays style feedback, and updates scenario progress',
      (tester) async {
        final commController = CommunicationController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: commController,
            initialRoute: AppRoutes.communicationCoach,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Conversation Simulator'));
        await tester.tap(find.text('Conversation Simulator'));
        await tester.pumpAndSettle();

        expect(find.byType(ConversationSimulatorScreen), findsOneWidget);
        expect(
          find.text('Your manager asks for a project update'),
          findsOneWidget,
        );

        final firstOption =
            LocalCommunicationMockData.scenarios.first.options.first;
        await tester.ensureVisible(find.text(firstOption.responseText));
        await tester.tap(find.text(firstOption.responseText));
        await tester.pumpAndSettle();

        expect(
          find.text('Style: ${firstOption.communicationStyle}'),
          findsOneWidget,
        );
        expect(find.text(firstOption.explanation), findsOneWidget);
        expect(commController.completedScenariosCount, 1);
      },
    );

    testWidgets(
      'Daily Speaking Challenges enforces explicit voice consent and completes challenge',
      (tester) async {
        final commController = CommunicationController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: commController,
            initialRoute: AppRoutes.communicationCoach,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Daily Speaking Challenges'));
        await tester.tap(find.text('Daily Speaking Challenges'));
        await tester.pumpAndSettle();

        expect(find.byType(DailySpeakingChallengesScreen), findsOneWidget);
        expect(find.text('Introduce yourself in one minute'), findsOneWidget);
        expect(commController.hasVoicePracticeConsent, isFalse);

        // Tap Practice Aloud -> requires explicit consent first
        await tester.ensureVisible(find.text('Practice Aloud').first);
        await tester.tap(find.text('Practice Aloud').first);
        await tester.pumpAndSettle();

        expect(find.text('Local Voice Practice Consent'), findsOneWidget);
        await tester.tap(find.text('Allow Practice'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(commController.hasVoicePracticeConsent, isTrue);
        expect(find.text('Stop Practice'), findsOneWidget);

        // Mark challenge complete
        await tester.ensureVisible(find.text('Mark Complete').first);
        await tester.tap(find.text('Mark Complete').first);
        await tester.pumpAndSettle();

        expect(commController.completedChallengesCount, 1);
        expect(find.text('Completed'), findsOneWidget);
      },
    );

    testWidgets('displays error state card cleanly when repository fails',
        (tester) async {
      final failingController = CommunicationController(
        repository: LocalCommunicationRepository(simulateError: true),
      );

      await tester.pumpWidget(
        HerPresenceApp(
          profileController: ProfileController(),
          fashionController: FashionController(),
          academyController: AcademyController(),
          communicationController: failingController,
          initialRoute: AppRoutes.communicationCoach,
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Could not load communication studio'),
        findsOneWidget,
      );
      expect(find.text('Try Again'), findsOneWidget);
    });

    testWidgets(
      'Communication Coach renders cleanly on compact 360x640 Android viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            initialRoute: AppRoutes.communicationCoach,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Communication Coach'), findsOneWidget);
        expect(find.text('Daily Communication Tip'), findsOneWidget);
      },
    );
  });
}
