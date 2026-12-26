import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/confidence/data/datasources/local_academy_mock_data.dart';
import 'package:her_presence/features/confidence/data/repositories/local_academy_repository.dart';
import 'package:her_presence/features/confidence/domain/entities/academy_entities.dart';
import 'package:her_presence/features/confidence/presentation/screens/confidence_academy_screen.dart';
import 'package:her_presence/features/confidence/presentation/screens/daily_practice_screen.dart';
import 'package:her_presence/features/confidence/presentation/screens/lesson_detail_screen.dart';
import 'package:her_presence/features/confidence/presentation/screens/real_life_practice_screen.dart';
import 'package:her_presence/features/confidence/presentation/state/academy_controller.dart';
import 'package:her_presence/features/fashion/presentation/state/fashion_controller.dart';
import 'package:her_presence/features/profile/presentation/state/profile_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Academy curriculum catalog integrity', () {
    test('contains all 20 lessons across Walking (7), Sitting (6), Body Language (7)',
        () {
      final lessons = LocalAcademyMockData.lessonsJson
          .map(AcademyLesson.fromJson)
          .toList();

      expect(lessons.length, 20);
      expect(
        lessons.where((l) => l.track == AcademyTrack.walking).length,
        7,
      );
      expect(
        lessons.where((l) => l.track == AcademyTrack.sitting).length,
        6,
      );
      expect(
        lessons.where((l) => l.track == AcademyTrack.bodyLanguage).length,
        7,
      );

      for (final lesson in lessons) {
        expect(lesson.steps, isNotEmpty);
        expect(lesson.cues, isNotEmpty);
        expect(lesson.durationMinutes, greaterThan(0));
      }
    });

    test('contains all 6 real-life scenarios and 4 daily practice routines',
        () {
      expect(LocalAcademyMockData.scenarios.length, 6);
      expect(LocalAcademyMockData.dailyPractices.length, 4);
    });
  });

  group('Module 4: Walking, Sitting & Body Language Academy UI & Flows', () {
    testWidgets(
      'navigates from Home Dashboard to Academy, filters tracks, opens lesson detail, and completes lesson with progress tracking',
      (tester) async {
        final academyController = AcademyController(
          repository: LocalAcademyRepository(initialCompletedLessons: const {}),
          initialPracticeSessions: 0,
          initialDailyStreak: 12,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: academyController,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Navigate via Academy bottom tab
        await tester.tap(find.text('Academy'));
        await tester.pumpAndSettle();

        expect(find.byType(ConfidenceAcademyScreen), findsOneWidget);
        expect(find.text('Confidence Academy'), findsOneWidget);
        expect(find.text('0/20'), findsOneWidget);

        // Filter by Sitting track and verify Sitting lessons appear
        final sittingChip = find.text('Sitting').first;
        await tester.ensureVisible(sittingChip);
        await tester.tap(sittingChip);
        await tester.pumpAndSettle();

        expect(find.text('Comfortable office sitting posture'), findsOneWidget);
        expect(find.text('Comfortable leg positioning'), findsOneWidget);

        // Open a Sitting lesson detail
        await tester.ensureVisible(find.text('Comfortable office sitting posture'));
        await tester.tap(find.text('Comfortable office sitting posture'));
        await tester.pumpAndSettle();

        expect(find.byType(LessonDetailScreen), findsOneWidget);
        expect(find.text('Practice Cues'), findsOneWidget);
        expect(find.text('Technique Breakdown'), findsOneWidget);

        // Mark lesson complete and verify progress + streak increment
        await tester.ensureVisible(find.text('Mark Lesson Complete'));
        await tester.tap(find.text('Mark Lesson Complete'));
        await tester.pumpAndSettle();

        expect(academyController.completedLessonsCount, 1);
        expect(academyController.practiceSessionsCount, 1);
        expect(academyController.dailyStreak, 13);
        expect(find.text('Lesson Completed'), findsOneWidget);

        // Navigate back to Academy and confirm live progress card updated
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        expect(find.byType(ConfidenceAcademyScreen), findsOneWidget);
        expect(find.text('1/20'), findsOneWidget);
      },
    );

    testWidgets(
      'Real-Life Practice lets user choose a response and shows explanation',
      (tester) async {
        final academyController = AcademyController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: academyController,
            initialRoute: AppRoutes.confidenceAcademy,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Real-Life Practice'));
        await tester.tap(find.text('Real-Life Practice'));
        await tester.pumpAndSettle();

        expect(find.byType(RealLifePracticeScreen), findsOneWidget);
        expect(find.text('Entering an office'), findsOneWidget);

        // Select the recommended response for the first scenario
        final optionText = LocalAcademyMockData.scenarios.first.options.first.label;
        await tester.ensureVisible(find.text(optionText));
        await tester.tap(find.text(optionText));
        await tester.pumpAndSettle();

        expect(find.text('Composed & Confident Choice'), findsOneWidget);
        expect(
          find.text(
            LocalAcademyMockData.scenarios.first.options.first.explanation,
          ),
          findsOneWidget,
        );
        expect(academyController.practicedScenariosCount, 1);
      },
    );

    testWidgets(
      'Daily Practice logs a practice session and updates streak/progress',
      (tester) async {
        final academyController = AcademyController(
          initialPracticeSessions: 2,
          initialDailyStreak: 12,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: academyController,
            initialRoute: AppRoutes.confidenceAcademy,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Daily Practice'));
        await tester.tap(find.text('Daily Practice'));
        await tester.pumpAndSettle();

        expect(find.byType(DailyPracticeScreen), findsOneWidget);
        expect(find.text('Five-minute walking practice'), findsOneWidget);
        expect(find.text('Five-minute posture practice'), findsOneWidget);
        expect(find.text('Mirror practice'), findsOneWidget);
        expect(find.text('Daily confidence challenge'), findsOneWidget);

        await tester.ensureVisible(find.text('Log Practice Session').first);
        await tester.tap(find.text('Log Practice Session').first);
        await tester.pumpAndSettle();

        expect(academyController.completedDailyPracticesTodayCount, 1);
        expect(academyController.practiceSessionsCount, 3);
        expect(find.text('Completed Today'), findsOneWidget);
      },
    );

    testWidgets('displays error state cleanly when academy repository fails',
        (tester) async {
      final failingController = AcademyController(
        repository: LocalAcademyRepository(simulateError: true),
      );

      await tester.pumpWidget(
        HerPresenceApp(
          profileController: ProfileController(),
          fashionController: FashionController(),
          academyController: failingController,
          initialRoute: AppRoutes.confidenceAcademy,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Could not load academy lessons'), findsOneWidget);
      expect(find.text('Try Again'), findsOneWidget);
    });

    testWidgets(
      'Confidence Academy renders cleanly on compact 360x640 Android viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            initialRoute: AppRoutes.confidenceAcademy,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Confidence Academy'), findsOneWidget);
        expect(find.text('Learning Progress'), findsOneWidget);
      },
    );
  });
}
