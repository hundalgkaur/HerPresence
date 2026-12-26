import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/communication/presentation/state/communication_controller.dart';
import 'package:her_presence/features/confidence/presentation/state/academy_controller.dart';
import 'package:her_presence/features/fashion/presentation/state/fashion_controller.dart';
import 'package:her_presence/features/grooming/data/datasources/local_grooming_mock_data.dart';
import 'package:her_presence/features/grooming/data/repositories/local_grooming_repository.dart';
import 'package:her_presence/features/grooming/domain/entities/grooming_entities.dart';
import 'package:her_presence/features/grooming/presentation/screens/grooming_checklist_screen.dart';
import 'package:her_presence/features/grooming/presentation/screens/grooming_coach_screen.dart';
import 'package:her_presence/features/grooming/presentation/screens/grooming_lesson_detail_screen.dart';
import 'package:her_presence/features/grooming/presentation/screens/saved_beauty_tips_screen.dart';
import 'package:her_presence/features/grooming/presentation/state/grooming_controller.dart';
import 'package:her_presence/features/profile/presentation/state/profile_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Grooming & Beauty catalog integrity and safety', () {
    test(
      'contains all 33 lessons (7 Makeup, 7 Hairstyles, 7 Skincare, 5 Masks, 7 Grooming) and 4 checklists',
      () {
        final lessons = LocalGroomingMockData.lessonsJson
            .map(GroomingLesson.fromJson)
            .toList();

        expect(lessons.length, 33);
        expect(
          lessons.where((l) => l.category == GroomingCategory.makeup).length,
          7,
        );
        expect(
          lessons
              .where((l) => l.category == GroomingCategory.hairstyles)
              .length,
          7,
        );
        expect(
          lessons.where((l) => l.category == GroomingCategory.skincare).length,
          7,
        );
        expect(
          lessons
              .where((l) => l.category == GroomingCategory.homemadeMasks)
              .length,
          5,
        );
        expect(
          lessons
              .where((l) => l.category == GroomingCategory.personalGrooming)
              .length,
          7,
        );
        expect(LocalGroomingMockData.checklists.length, 4);

        // Verify safety disclaimers are explicit and non-diagnostic
        expect(
          LocalGroomingMockData.skincareEducationalDisclaimer.toLowerCase(),
          contains('does not diagnose'),
        );
        expect(
          LocalGroomingMockData.diyMaskSafetyDisclaimer.toLowerCase(),
          contains('never apply lemon juice, baking soda'),
        );
      },
    );
  });

  group('Module 6: Grooming & Beauty Coach UI & Flows', () {
    testWidgets(
      'navigates from Home Dashboard to Grooming Coach, filters categories, completes lesson, and tracks progress',
      (tester) async {
        final groomingController = GroomingController(
          repository: LocalGroomingRepository(
            initialCompletedLessons: const {},
            initialSavedTipIds: const {},
          ),
          initialDailyStreak: 12,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: groomingController,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Open Grooming & Beauty Coach from Home Dashboard
        await tester.ensureVisible(find.text('Grooming & Beauty Coach'));
        await tester.tap(find.text('Grooming & Beauty Coach'));
        await tester.pumpAndSettle();

        expect(find.byType(GroomingCoachScreen), findsOneWidget);
        expect(find.text('Lessons 0/33'), findsOneWidget);

        // Filter to Gentle Masks and verify safety disclaimer appears
        final masksChip = find.text('Gentle Masks').first;
        await tester.ensureVisible(masksChip);
        await tester.tap(masksChip);
        await tester.pumpAndSettle();

        expect(
          find.text(LocalGroomingMockData.diyMaskSafetyDisclaimer),
          findsOneWidget,
        );
        expect(find.text('Oatmeal-based masks'), findsOneWidget);

        // Open Oatmeal-based masks lesson detail
        await tester.ensureVisible(find.text('Oatmeal-based masks'));
        await tester.tap(find.text('Oatmeal-based masks'));
        await tester.pumpAndSettle();

        expect(find.byType(GroomingLessonDetailScreen), findsOneWidget);
        expect(find.text('Required Products & Tools'), findsOneWidget);
        expect(find.text('Step-by-Step Instructions'), findsOneWidget);

        // Save lesson tip and mark lesson complete
        await tester.ensureVisible(find.text('Save Tip'));
        await tester.tap(find.text('Save Tip'));
        await tester.pumpAndSettle();
        expect(groomingController.savedTipsCount, 1);

        await tester.ensureVisible(find.text('Mark Lesson Complete'));
        await tester.tap(find.text('Mark Lesson Complete'));
        await tester.pumpAndSettle();

        expect(groomingController.completedLessonsCount, 1);
        expect(groomingController.dailyStreak, 13);
        expect(find.text('Lesson Completed'), findsOneWidget);

        // Navigate back and confirm updated counts
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        expect(find.text('Lessons 1/33'), findsOneWidget);
        expect(find.text('Saved Tips (1)'), findsOneWidget);
      },
    );

    testWidgets(
      'Daily Grooming Checklist completes a full routine and updates progress',
      (tester) async {
        final groomingController = GroomingController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: groomingController,
            initialRoute: AppRoutes.groomingCoach,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Personal Grooming Checklist'));
        await tester.tap(find.text('Personal Grooming Checklist'));
        await tester.pumpAndSettle();

        expect(find.byType(GroomingChecklistScreen), findsOneWidget);
        expect(find.text('Morning grooming'), findsOneWidget);
        expect(find.text('Before office'), findsOneWidget);
        expect(find.text('Evening skincare'), findsOneWidget);
        expect(find.text('Weekly self-care'), findsOneWidget);

        // Complete the remaining 2 items in Morning grooming (mg_3, mg_4)
        await tester.ensureVisible(find.text('Oral care & hydration glass'));
        await tester.tap(find.text('Oral care & hydration glass'));
        await tester.ensureVisible(
          find.text('Tidy hair & optional light lip balm'),
        );
        await tester.tap(find.text('Tidy hair & optional light lip balm'));
        await tester.pumpAndSettle();

        expect(groomingController.completedRoutinesCount, 1);
        expect(find.text('Routine Complete'), findsOneWidget);
      },
    );

    testWidgets(
      'Saved Beauty Tips lists saved tips and handles removal cleanly',
      (tester) async {
        final groomingController = GroomingController(
          repository: LocalGroomingRepository(
            initialSavedTipIds: const {'tip_daily_spf'},
          ),
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: groomingController,
            initialRoute: AppRoutes.groomingCoach,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Saved Tips (1)'));
        await tester.tap(find.text('Saved Tips (1)'));
        await tester.pumpAndSettle();

        expect(find.byType(SavedBeautyTipsScreen), findsOneWidget);
        expect(find.text('Two-Finger Broad-Spectrum SPF'), findsOneWidget);

        // Remove saved tip -> empty state displays
        await tester.tap(find.byIcon(Icons.bookmark));
        await tester.pumpAndSettle();

        expect(groomingController.savedTipsCount, 0);
        expect(find.text('No saved beauty tips yet'), findsOneWidget);
      },
    );

    testWidgets('displays error state cleanly when grooming repository fails',
        (tester) async {
      final failingController = GroomingController(
        repository: LocalGroomingRepository(simulateError: true),
      );

      await tester.pumpWidget(
        HerPresenceApp(
          profileController: ProfileController(),
          fashionController: FashionController(),
          academyController: AcademyController(),
          communicationController: CommunicationController(),
          groomingController: failingController,
          initialRoute: AppRoutes.groomingCoach,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Could not load grooming studio'), findsOneWidget);
      expect(find.text('Try Again'), findsOneWidget);
    });

    testWidgets(
      'Grooming Coach renders cleanly on compact 360x640 Android viewport',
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
            groomingController: GroomingController(),
            initialRoute: AppRoutes.groomingCoach,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Grooming & Beauty'), findsOneWidget);
        expect(find.text('Personal Grooming Checklist'), findsOneWidget);
      },
    );
  });
}
