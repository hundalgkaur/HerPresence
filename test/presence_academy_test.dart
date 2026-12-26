import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/core/video/hp_video_player.dart';
import 'package:her_presence/core/video/video_catalog.dart';
import 'package:her_presence/features/presence_academy/data/repositories/local_presence_repository.dart';
import 'package:her_presence/features/presence_academy/domain/entities/presence_entities.dart';
import 'package:her_presence/features/presence_academy/domain/services/presence_recommendation_service.dart';
import 'package:her_presence/features/presence_academy/presentation/screens/context_coaching_screen.dart';
import 'package:her_presence/features/presence_academy/presentation/screens/daily_confidence_screen.dart';
import 'package:her_presence/features/presence_academy/presentation/screens/presence_academy_home_screen.dart';
import 'package:her_presence/features/presence_academy/presentation/screens/presence_category_screen.dart';
import 'package:her_presence/features/presence_academy/presentation/screens/presence_lesson_detail_screen.dart';
import 'package:her_presence/features/presence_academy/presentation/screens/things_to_avoid_screen.dart';
import 'package:her_presence/features/presence_academy/presentation/state/presence_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Presence Academy domain, context filtering & persistence', () {
    test('covers all 6 categories, 8 occasions, 6 clothing types, 7 daily challenges, and valid video streams',
        () {
      final repo = LocalPresenceRepository(persistToDisk: false);
      final lessons = repo.getLessons();
      final habits = repo.getHabitsToAvoid();
      final challenges = repo.getDailyChallenges();

      expect(PresenceCategory.values.length, 6);
      expect(PresenceOccasion.values.length, 8);
      expect(PresenceClothing.values.length, 6);
      expect(challenges.length, 7);
      expect(habits.length, greaterThanOrEqualTo(6));

      for (final category in PresenceCategory.values) {
        if (category == PresenceCategory.dailyConfidence) continue;
        expect(
          lessons.where((l) => l.category == category),
          isNotEmpty,
          reason: 'Expected lessons for ${category.fullTitle}',
        );
      }

      for (final lesson in lessons) {
        final media = VideoCatalog.forPresenceLesson(lesson);
        expect(Uri.parse(media.videoUrl).scheme, 'https');
        expect(media.videoUrl, endsWith('.mp4'));
        final roundTrip = PresenceLesson.fromJson(lesson.toJson());
        expect(roundTrip.id, lesson.id);
        expect(roundTrip.title, lesson.title);
      }
    });

    test('context-aware coaching strictly excludes irrelevant clothing lessons',
        () {
      final repo = LocalPresenceRepository(persistToDisk: false);
      const service = PresenceRecommendationService();

      // Case 1: Job interview + Western formal
      final interviewPlan = service.buildContextPlan(
        occasion: PresenceOccasion.jobInterview,
        clothing: PresenceClothing.westernFormal,
        allLessons: repo.getLessons(),
        allHabits: repo.getHabitsToAvoid(),
      );
      final interviewIds =
          interviewPlan.relevantLessons.map((l) => l.id).toSet();
      expect(interviewIds, contains('pa_walk_entering_room'));
      expect(interviewIds, contains('pa_sit_formal_blazer'));
      expect(interviewIds, contains('pa_comm_interview_pro'));
      expect(interviewIds, isNot(contains('pa_sit_saree')));
      expect(interviewIds, isNot(contains('pa_sit_salwar_dupatta')));
      expect(interviewIds, isNot(contains('pa_sit_jeans')));

      // Case 2: Family gathering + Saree
      final sareePlan = service.buildContextPlan(
        occasion: PresenceOccasion.familyGathering,
        clothing: PresenceClothing.saree,
        allLessons: repo.getLessons(),
        allHabits: repo.getHabitsToAvoid(),
      );
      final sareeIds = sareePlan.relevantLessons.map((l) => l.id).toSet();
      expect(sareeIds, contains('pa_sit_saree'));
      expect(sareeIds, contains('pa_walk_traditional_saree'));
      expect(sareeIds, contains('pa_comm_social_boundaries'));
      expect(sareeIds, isNot(contains('pa_sit_formal_blazer')));
      expect(sareeIds, isNot(contains('pa_sit_jeans')));
      expect(sareeIds, isNot(contains('pa_sit_skirts_dresses')));
    });

    test('persists completed lessons, saved lessons, exercises, challenges, and preferences locally',
        () async {
      final tempDir =
          await Directory.systemTemp.createTemp('hp_presence_test_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final filePath = '${tempDir.path}/presence.json';
      final writer = PresenceController(
        repository: LocalPresenceRepository(
          persistToDisk: true,
          storageFilePath: filePath,
        ),
        autoLoad: false,
      );

      await writer.selectContext(
        occasion: PresenceOccasion.familyGathering,
        clothing: PresenceClothing.saree,
      );
      await writer.toggleLessonCompleted('pa_sit_saree');
      await writer.toggleLessonSaved('pa_walk_traditional_saree');
      await writer.toggleExerciseCompleted('pa_sit_saree');
      await writer.toggleChallengeCompleted(1);

      final reader = PresenceController(
        repository: LocalPresenceRepository(
          persistToDisk: true,
          storageFilePath: filePath,
        ),
        autoLoad: false,
      );
      await reader.load();

      expect(reader.isLessonCompleted('pa_sit_saree'), isTrue);
      expect(reader.isLessonSaved('pa_walk_traditional_saree'), isTrue);
      expect(reader.isExerciseCompleted('pa_sit_saree'), isTrue);
      expect(reader.isChallengeCompleted(1), isTrue);
      expect(reader.activeChallengeStreak, 1);
      expect(
        reader.progress.preferredOccasions,
        contains(PresenceOccasion.familyGathering),
      );
      expect(
        reader.progress.preferredClothing,
        contains(PresenceClothing.saree),
      );
    });
  });

  group('Presence Academy UI flows & responsive rendering', () {
    testWidgets(
      'navigates from Home Dashboard through Presence Academy, Context Coach, Category, Lesson Detail (video + save + complete), Things to Avoid, and Daily Confidence',
      (tester) async {
        final controller = PresenceController(
          repository: LocalPresenceRepository(persistToDisk: false),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            presenceController: controller,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Enter Presence Academy from Home Dashboard
        await tester.ensureVisible(find.text('Presence Academy'));
        await tester.tap(find.text('Presence Academy'));
        await tester.pumpAndSettle();

        expect(find.byType(PresenceAcademyHomeScreen), findsOneWidget);
        expect(
          find.text('Build confidence in every situation.'),
          findsOneWidget,
        );
        expect(find.text('Your Progress'), findsOneWidget);
        expect(find.text('Continue Learning'), findsOneWidget);
        expect(find.text("Today's Challenge"), findsOneWidget);
        expect(find.text('Recommended For You'), findsOneWidget);

        // 1. Test Context-Aware Coaching
        await tester.ensureVisible(find.text('Choose Occasion & Outfit'));
        await tester.tap(find.text('Choose Occasion & Outfit'));
        await tester.pumpAndSettle();
        expect(find.byType(ContextCoachingScreen), findsOneWidget);

        await tester.ensureVisible(find.text('Family gathering'));
        await tester.tap(find.text('Family gathering'));
        await tester.ensureVisible(find.text('Saree'));
        await tester.tap(find.text('Saree'));
        await tester.pumpAndSettle();

        expect(find.text('Family gathering · Saree'), findsOneWidget);
        expect(
          find.text('Sitting Comfortably in a Saree & Managing Pleats'),
          findsOneWidget,
        );
        expect(find.text('Sitting in Jeans & Trousers'), findsNothing);

        // Open Saree lesson from Context Plan
        await tester.ensureVisible(
          find.text('Sitting Comfortably in a Saree & Managing Pleats'),
        );
        await tester.tap(
          find.text('Sitting Comfortably in a Saree & Managing Pleats'),
        );
        await tester.pumpAndSettle();

        expect(find.byType(PresenceLessonDetailScreen), findsOneWidget);
        expect(find.byType(HpVideoPlayer), findsOneWidget);
        expect(find.text('Recommended Posture'), findsOneWidget);
        expect(find.text('Hand & Leg Positioning'), findsOneWidget);
        expect(find.text('Common Mistakes to Avoid'), findsOneWidget);

        // Save lesson & mark complete
        await tester.tap(find.byIcon(Icons.bookmark_border));
        await tester.pumpAndSettle();
        expect(controller.isLessonSaved('pa_sit_saree'), isTrue);

        await tester.ensureVisible(find.text('Mark Lesson Complete'));
        await tester.tap(find.text('Mark Lesson Complete'));
        await tester.pumpAndSettle();
        expect(controller.isLessonCompleted('pa_sit_saree'), isTrue);

        // Return to Presence Academy Home
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        expect(find.byType(PresenceAcademyHomeScreen), findsOneWidget);

        // 2. Open Body Language -> Things to Avoid
        await tester.ensureVisible(find.text('Body Language'));
        await tester.tap(find.text('Body Language'));
        await tester.pumpAndSettle();
        expect(find.byType(PresenceCategoryScreen), findsOneWidget);

        await tester.ensureVisible(find.text('Things to Avoid'));
        await tester.tap(find.text('Things to Avoid'));
        await tester.pumpAndSettle();
        expect(find.byType(ThingsToAvoidScreen), findsOneWidget);
        expect(find.text('Constantly looking at the floor'), findsOneWidget);
        expect(
          find.text('Repeatedly adjusting clothes out of nervousness'),
          findsOneWidget,
        );

        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        // 3. Open Daily Confidence Challenges & complete Day 1
        await tester.ensureVisible(find.text('Daily Confidence'));
        await tester.tap(find.text('Daily Confidence'));
        await tester.pumpAndSettle();
        expect(find.byType(DailyConfidenceScreen), findsOneWidget);
        expect(
          find.text('Practise natural smiling for two minutes'),
          findsOneWidget,
        );

        await tester.ensureVisible(find.text('Mark Day 1 Complete'));
        await tester.tap(find.text('Mark Day 1 Complete'));
        await tester.pumpAndSettle();
        expect(controller.isChallengeCompleted(1), isTrue);
        expect(controller.activeChallengeStreak, 1);
      },
    );

    testWidgets(
      'Presence Academy Home renders cleanly on compact 360x640 Android viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          HerPresenceApp(
            presenceController: PresenceController(
              repository: LocalPresenceRepository(persistToDisk: false),
              autoLoad: false,
            ),
            initialRoute: AppRoutes.presenceAcademy,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Presence Academy'), findsOneWidget);
        expect(find.text('Sitting Style'), findsOneWidget);
        expect(find.text('Walking Style'), findsOneWidget);
      },
    );
  });
}
