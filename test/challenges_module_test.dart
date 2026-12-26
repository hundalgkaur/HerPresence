import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/challenges/data/datasources/local_challenges_mock_data.dart';
import 'package:her_presence/features/challenges/data/repositories/local_challenges_repository.dart';
import 'package:her_presence/features/challenges/domain/entities/challenge_entities.dart';
import 'package:her_presence/features/challenges/presentation/screens/affirmations_screen.dart';
import 'package:her_presence/features/challenges/presentation/screens/daily_challenges_screen.dart';
import 'package:her_presence/features/challenges/presentation/screens/growth_journal_screen.dart';
import 'package:her_presence/features/challenges/presentation/screens/growth_progress_screen.dart';
import 'package:her_presence/features/challenges/presentation/screens/thirty_day_programme_screen.dart';
import 'package:her_presence/features/challenges/presentation/state/challenges_controller.dart';
import 'package:her_presence/features/communication/presentation/state/communication_controller.dart';
import 'package:her_presence/features/confidence/presentation/state/academy_controller.dart';
import 'package:her_presence/features/fashion/presentation/state/fashion_controller.dart';
import 'package:her_presence/features/grooming/presentation/state/grooming_controller.dart';
import 'package:her_presence/features/profile/presentation/state/profile_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Module 7 catalog, progress calculations & persistence serialization',
      () {
    test('contains 30 programme days, 7 daily tasks, and 18 affirmations across 6 themes',
        () {
      expect(LocalChallengesMockData.thirtyDayProgramme.length, 30);
      expect(LocalChallengesMockData.dailyTasks.length, 7);
      expect(LocalChallengesMockData.affirmations.length, 18);

      for (final category in AffirmationCategory.values) {
        expect(
          LocalChallengesMockData.affirmations
              .where((a) => a.category == category)
              .length,
          3,
        );
      }

      // Verify persisted state JSON round-trip
      final state = ChallengesPersistedState(
        completedProgramDays: {1, 2, 5},
        completedTaskIds: {'task_mirror_practice'},
        journalEntries: [
          JournalEntry(
            id: 'j1',
            createdAt: DateTime(2026, 12, 26),
            updatedAt: DateTime(2026, 12, 26),
            wentWellToday: 'Calm presentation',
            madeMeUncomfortable: 'Unexpected question',
            whatILearned: 'Pausing helps',
            improveTomorrow: 'Unhurried entrance',
          ),
        ],
        savedAffirmationIds: {'aff_sr_1'},
        dailyStreak: 13,
        weeklyCompletedDays: [true, true, true, true, true, false, false],
        todayReflection: 'Felt grounded.',
      );

      final restored = ChallengesPersistedState.fromJson(state.toJson());
      expect(restored.completedProgramDays, {1, 2, 5});
      expect(restored.journalEntries.single.wentWellToday, 'Calm presentation');
      expect(restored.dailyStreak, 13);
    });

    test('computes programme progress, daily tasks progress, and achievements accurately',
        () async {
      final controller = ChallengesController(
        repository: LocalChallengesRepository(
          persistToDisk: false,
          initialState: ChallengesPersistedState(
            completedProgramDays: {1, 2, 3},
            completedTaskIds: const {},
            journalEntries: const [],
            savedAffirmationIds: const {},
            dailyStreak: 5,
            weeklyCompletedDays: [true, true, true, false, false, false, false],
            todayReflection: '',
          ),
        ),
        autoLoad: false,
      );

      await controller.load();
      expect(controller.programmeProgress, closeTo(0.10, 0.001));
      expect(controller.dailyTasksProgress, 0.0);

      await controller.toggleProgramDayCompleted(4);
      await controller.toggleTaskCompleted('task_mirror_practice');

      expect(controller.completedProgramDaysCount, 4);
      expect(controller.completedTasksCount, 1);
      expect(controller.totalCompletedActivities, 5);
      expect(controller.dailyStreak, 6);
      expect(
        controller.achievements
            .firstWhere((a) => a.id == 'ach_week_one')
            .isUnlocked,
        isTrue,
      );
    });
  });

  group('Module 7: Daily Confidence & Personal Growth UI Flows', () {
    ChallengesController buildMemoryController({
      ChallengesPersistedState? initialState,
    }) {
      return ChallengesController(
        repository: LocalChallengesRepository(
          persistToDisk: false,
          initialState: initialState,
        ),
      );
    }

    testWidgets(
      'navigates from Home Dashboard to Daily Challenges, completes spotlight & task, and views Progress Dashboard',
      (tester) async {
        final challengesController = buildMemoryController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: GroomingController(),
            challengesController: challengesController,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Tap Challenges bottom nav tab
        await tester.tap(find.text('Challenges'));
        await tester.pumpAndSettle();

        expect(find.byType(DailyChallengesScreen), findsOneWidget);
        expect(find.text('Daily Challenges'), findsOneWidget);

        // Complete Today's Spotlight (Day 05)
        await tester.ensureVisible(find.text('Mark Complete'));
        await tester.tap(find.text('Mark Complete'));
        await tester.pumpAndSettle();

        expect(challengesController.completedProgramDaysCount, 5);
        expect(challengesController.dailyStreak, 13);

        // Toggle a Daily Confidence Task
        await tester.ensureVisible(find.text('Walking practice'));
        await tester.tap(find.text('Walking practice'));
        await tester.pumpAndSettle();

        expect(challengesController.isTaskCompleted('task_walking_practice'), isTrue);

        // Open Progress Dashboard
        await tester.ensureVisible(find.text('Progress Dashboard'));
        await tester.tap(find.text('Progress Dashboard'));
        await tester.pumpAndSettle();

        expect(find.byType(GrowthProgressScreen), findsOneWidget);
        expect(find.text('Personal Achievements'), findsOneWidget);
        expect(find.text('30-Day Programme (5/30)'), findsOneWidget);
      },
    );

    testWidgets(
      '30-Day Programme filters by week and toggles day completion',
      (tester) async {
        final challengesController = buildMemoryController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: GroomingController(),
            challengesController: challengesController,
            initialRoute: AppRoutes.dailyChallenges,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('30-Day Programme'));
        await tester.tap(find.text('30-Day Programme'));
        await tester.pumpAndSettle();

        expect(find.byType(ThirtyDayProgrammeScreen), findsOneWidget);
        expect(find.text('4 of 30 days complete'), findsOneWidget);

        await tester.ensureVisible(find.text('Week 3'));
        await tester.tap(find.text('Week 3'));
        await tester.pumpAndSettle();

        expect(find.text('Headline-First Update'), findsOneWidget);

        await tester.ensureVisible(find.text('Complete Day 15'));
        await tester.tap(find.text('Complete Day 15'));
        await tester.pumpAndSettle();

        expect(challengesController.isProgramDayCompleted(15), isTrue);
        expect(find.text('5 of 30 days complete'), findsOneWidget);
      },
    );

    testWidgets(
      'Personal Growth Journal creates, edits, and deletes private entries',
      (tester) async {
        final challengesController = buildMemoryController(
          initialState: ChallengesPersistedState(
            completedProgramDays: const {},
            completedTaskIds: const {},
            journalEntries: const [],
            savedAffirmationIds: const {},
            dailyStreak: 1,
            weeklyCompletedDays: List<bool>.filled(7, false),
            todayReflection: '',
          ),
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: GroomingController(),
            challengesController: challengesController,
            initialRoute: AppRoutes.dailyChallenges,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Growth Journal'));
        await tester.tap(find.text('Growth Journal'));
        await tester.pumpAndSettle();

        expect(find.byType(GrowthJournalScreen), findsOneWidget);
        expect(find.text('Your journal is ready'), findsOneWidget);

        // Create new entry
        await tester.tap(find.text('New Journal Entry'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byType(TextFormField).at(0),
          'Spoke calmly during team sync.',
        );
        await tester.enterText(
          find.byType(TextFormField).at(2),
          'Pausing makes my voice steadier.',
        );
        await tester.ensureVisible(find.text('Save Journal Entry'));
        await tester.tap(find.text('Save Journal Entry'));
        await tester.pumpAndSettle();

        expect(challengesController.journalEntries.length, 1);
        expect(find.text('Spoke calmly during team sync.'), findsOneWidget);

        // Edit entry
        await tester.tap(find.byTooltip('Edit entry'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byType(TextFormField).at(0),
          'Spoke calmly and clearly during team sync.',
        );
        await tester.ensureVisible(find.text('Save Changes'));
        await tester.tap(find.text('Save Changes'));
        await tester.pumpAndSettle();

        expect(
          find.text('Spoke calmly and clearly during team sync.'),
          findsOneWidget,
        );

        // Delete entry
        await tester.tap(find.byTooltip('Delete entry'));
        await tester.pumpAndSettle();

        expect(challengesController.journalEntries, isEmpty);
        expect(find.text('Your journal is ready'), findsOneWidget);
      },
    );

    testWidgets(
      'Daily Affirmations saves favourites and filters Favourites cleanly',
      (tester) async {
        final challengesController = buildMemoryController(
          initialState: ChallengesPersistedState(
            completedProgramDays: const {},
            completedTaskIds: const {},
            journalEntries: const [],
            savedAffirmationIds: const {},
            dailyStreak: 1,
            weeklyCompletedDays: List<bool>.filled(7, false),
            todayReflection: '',
          ),
        );

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            academyController: AcademyController(),
            communicationController: CommunicationController(),
            groomingController: GroomingController(),
            challengesController: challengesController,
            initialRoute: AppRoutes.dailyChallenges,
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Daily Affirmations'));
        await tester.tap(find.text('Daily Affirmations'));
        await tester.pumpAndSettle();

        expect(find.byType(AffirmationsScreen), findsOneWidget);

        // Save first affirmation
        await tester.tap(find.byTooltip('Save favourite affirmation').first);
        await tester.pumpAndSettle();

        expect(challengesController.savedAffirmations.length, 1);

        // Switch to Favourites filter
        await tester.tap(find.text('Favourites (1)'));
        await tester.pumpAndSettle();

        expect(find.text('Saved to Favourites'), findsOneWidget);
      },
    );

    testWidgets(
      'Daily Challenges renders cleanly on compact 360x640 Android viewport',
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
            challengesController: buildMemoryController(),
            initialRoute: AppRoutes.dailyChallenges,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Daily Challenges'), findsOneWidget);
        expect(find.text('Daily Confidence Tasks'), findsOneWidget);
      },
    );
  });
}
