import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/skin_colour_studio/data/repositories/local_skin_colour_repository.dart';
import 'package:her_presence/features/skin_colour_studio/domain/entities/skin_colour_entities.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/personal_colour_profile_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skin_colour_studio_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skin_tone_scanner_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skincare_education_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skincare_routine_builder_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/virtual_try_on_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/state/skin_colour_controller.dart';

class FakeStudioPhotoPicker implements StudioPhotoPicker {
  FakeStudioPhotoPicker(this.responses);

  final List<String?> responses;
  int _index = 0;

  @override
  Future<String?> pickImage({required ImageSource source}) async {
    if (_index >= responses.length) return null;
    return responses[_index++];
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Skin & Colour Studio domain ethics & persistence', () {
    test('covers all required colour categories, 5 skincare topics, and 4 routines without unsafe claims',
        () {
      final repo = LocalSkinColourRepository(persistToDisk: false);
      final catalog = repo.getColourCatalog();
      final topics = repo.getSkincareTopics();
      final steps = repo.getDefaultRoutineSteps();

      // Required clothing colours
      final clothingNames = catalog
          .where((s) => s.category == TryOnCategory.clothing)
          .map((s) => s.name)
          .toSet();
      expect(
        clothingNames,
        containsAll([
          'Black',
          'White',
          'Navy',
          'Burgundy',
          'Emerald Green',
          'Pastel Pink',
          'Beige',
          'Chocolate Brown',
        ]),
      );

      // Required nail polish colours
      final nailNames = catalog
          .where((s) => s.category == TryOnCategory.nailPolish)
          .map((s) => s.name)
          .toSet();
      expect(
        nailNames,
        containsAll(['Nude', 'Pink', 'Red', 'Wine', 'Maroon', 'Chocolate']),
      );

      // Required jewellery colours
      final jewelleryNames = catalog
          .where((s) => s.category == TryOnCategory.jewellery)
          .map((s) => s.name)
          .toSet();
      expect(
        jewelleryNames,
        containsAll(['Gold', 'Silver', 'Rose Gold', 'Pearl Jewellery']),
      );

      // Required 5 skincare topics
      expect(
        topics.map((t) => t.title).toList(),
        [
          'Hand Care',
          'Dark Circles',
          'Darkness Around the Mouth',
          'Hydrated Skin',
          'Screen-Related Self-Care',
        ],
      );

      // Ethical check: never recommend skin bleaching or lemon/baking soda in gentle habits
      for (final topic in topics) {
        final combinedSafeText =
            '${topic.overview} ${topic.gentleHabits.join(' ')}'.toLowerCase();
        expect(combinedSafeText, isNot(contains('bleach')));
        expect(combinedSafeText, isNot(contains('lemon juice')));
        expect(combinedSafeText, isNot(contains('baking soda')));
      }

      // All 4 skincare routine types populated
      for (final type in SkincareRoutineType.values) {
        expect(steps.where((s) => s.routineType == type), isNotEmpty);
      }
    });

    test('persists colour analysis, saved swatches, combinations, and routine state to local JSON',
        () async {
      final tempDir = await Directory.systemTemp.createTemp('hp_skin_studio_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final filePath = '${tempDir.path}/skin_studio.json';
      final writer = SkinColourController(
        repository: LocalSkinColourRepository(
          persistToDisk: true,
          storageFilePath: filePath,
        ),
        autoLoad: false,
      );

      writer.selectShade(SkinShadeDepth.deep);
      writer.selectUndertone(SkinUndertone.warm);
      await writer.runSkinToneAnalysis();
      await writer.toggleSwatchSaved('cloth_emerald');
      await writer.saveCurrentCombination(customTitle: 'Evening Emerald & Gold');
      await writer.toggleRoutineStepCompleted('rt_am_spf');

      final reader = SkinColourController(
        repository: LocalSkinColourRepository(
          persistToDisk: true,
          storageFilePath: filePath,
        ),
        autoLoad: false,
      );
      await reader.load();

      expect(reader.analysisResult?.approximateShade, SkinShadeDepth.deep);
      expect(reader.analysisResult?.undertone, SkinUndertone.warm);
      expect(reader.isSwatchSaved('cloth_emerald'), isTrue);
      expect(reader.savedCombinations.length, 1);
      expect(reader.savedCombinations.first.title, 'Evening Emerald & Gold');
      expect(reader.isRoutineStepCompleted('rt_am_spf'), isTrue);
    });
  });

  group('Skin & Colour Studio UI workflows', () {
    testWidgets(
      'navigates from Home Dashboard through Scanner (consent + face/hand photos), Try-On (swatches + compare), Lookbook, Education, and Routine Builder',
      (tester) async {
        final picker = FakeStudioPhotoPicker([
          '/tmp/mock_face_photo.jpg',
          '/tmp/mock_hand_photo.jpg',
        ]);
        final controller = SkinColourController(
          repository: LocalSkinColourRepository(persistToDisk: false),
          photoPicker: picker,
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            skinColourController: controller,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Enter Skin & Colour Studio from Home Dashboard
        await tester.ensureVisible(find.text('Skin & Colour Studio'));
        await tester.tap(find.text('Skin & Colour Studio'));
        await tester.pumpAndSettle();
        expect(find.byType(SkinColourStudioScreen), findsOneWidget);

        // 1. Open Skin Tone Scanner
        await tester.ensureVisible(find.text('Skin Tone Scanner'));
        await tester.tap(find.text('Skin Tone Scanner'));
        await tester.pumpAndSettle();
        expect(find.byType(SkinToneScannerScreen), findsOneWidget);

        // Tap Take Photo on Face -> consent dialog appears first
        await tester.ensureVisible(find.text('Take Photo').first);
        await tester.tap(find.text('Take Photo').first);
        await tester.pumpAndSettle();
        expect(find.text('Photo Privacy & Permission'), findsOneWidget);

        await tester.tap(find.text('I Consent'));
        await tester.pumpAndSettle();
        expect(controller.photoConsentGranted, isTrue);
        expect(
          controller.photoPathFor(StudioPhotoZone.face),
          '/tmp/mock_face_photo.jpg',
        );

        // Upload optional Back of Hand photo (3rd card -> Upload Photo index 2)
        final uploadHandBtn = find.text('Upload Photo').at(2);
        await tester.ensureVisible(uploadHandBtn);
        await tester.tap(uploadHandBtn);
        await tester.pumpAndSettle();
        expect(
          controller.photoPathFor(StudioPhotoZone.hand),
          '/tmp/mock_hand_photo.jpg',
        );

        // Wait for photo-saved SnackBar to dismiss so bottom button is unobstructed
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        // Select Olive undertone & generate analysis
        await tester.ensureVisible(find.text('Olive'));
        await tester.tap(find.text('Olive'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Generate Colour Analysis'));
        await tester.tap(find.text('Generate Colour Analysis'));
        await tester.pumpAndSettle();

        expect(find.text('Analysis Result (Approximate)'), findsOneWidget);
        expect(find.text('Face, Neck & Hand Shade Comparison'), findsOneWidget);

        // Wait for analysis SnackBar to clear before tapping bottom navigation button
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        // 2. Open Virtual Colour Try-On Studio
        await tester.ensureVisible(find.text('Try On Suggested Colours'));
        await tester.tap(find.text('Try On Suggested Colours'));
        await tester.pumpAndSettle();
        expect(find.byType(VirtualTryOnScreen), findsOneWidget);

        // Enable side-by-side comparison & select Emerald Green + save colour
        await tester.ensureVisible(
          find.text('Compare Two Clothing Colours Side-by-Side'),
        );
        await tester.tap(
          find.text('Compare Two Clothing Colours Side-by-Side'),
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('Option A ·'), findsOneWidget);
        expect(find.textContaining('Option B ·'), findsOneWidget);

        await tester.ensureVisible(find.text('Emerald Green'));
        await tester.tap(find.text('Emerald Green'));
        await tester.pumpAndSettle();
        expect(controller.selectedClothingSwatch.name, 'Emerald Green');

        // Switch to Nail Polish and Jewellery categories
        await tester.ensureVisible(find.text('Nail Polish'));
        await tester.tap(find.text('Nail Polish'));
        await tester.pumpAndSettle();
        expect(find.text('Wine'), findsOneWidget);

        await tester.ensureVisible(find.text('Jewellery'));
        await tester.tap(find.text('Jewellery'));
        await tester.pumpAndSettle();
        expect(find.text('Rose Gold'), findsOneWidget);
        expect(find.text('Pearl Jewellery'), findsOneWidget);

        // Save full colour combination and open Lookbook
        await tester.ensureVisible(find.text('Save Full Colour Combination'));
        await tester.tap(find.text('Save Full Colour Combination'));
        await tester.pumpAndSettle();
        expect(controller.savedCombinations.length, 1);

        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('View Personal Colour Lookbook'));
        await tester.tap(find.text('View Personal Colour Lookbook'));
        await tester.pumpAndSettle();
        expect(find.byType(PersonalColourProfileScreen), findsOneWidget);
        expect(find.text('Personal Colour Lookbook'), findsOneWidget);
        expect(find.text('Saved Colour Combinations'), findsOneWidget);

        // Pop back to Studio Hub
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byIcon(Icons.arrow_back));
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();
        expect(find.byType(SkinColourStudioScreen), findsOneWidget);

        // 3. Open Face & Hand Skincare Education and verify topics
        await tester.ensureVisible(find.text('Face & Hand Skincare Education'));
        await tester.tap(find.text('Face & Hand Skincare Education'));
        await tester.pumpAndSettle();
        expect(find.byType(SkincareEducationScreen), findsOneWidget);
        expect(find.text('Hand Care'), findsWidgets);

        await tester.tap(find.text('Dark Circles'));
        await tester.pumpAndSettle();
        expect(find.text('When to Consult a Professional'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        // 4. Open Skincare Routine Builder, check off step & add custom step
        await tester.ensureVisible(find.text('Skincare Routine Builder'));
        await tester.tap(find.text('Skincare Routine Builder'));
        await tester.pumpAndSettle();
        expect(find.byType(SkincareRoutineBuilderScreen), findsOneWidget);

        await tester.tap(
          find.text('Gentle lukewarm rinse or mild cleanser'),
        );
        await tester.pumpAndSettle();
        expect(controller.isRoutineStepCompleted('rt_am_cleanse'), isTrue);

        await tester.ensureVisible(
          find.text('Add Step to Morning Skincare'),
        );
        await tester.tap(find.text('Add Step to Morning Skincare'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byType(TextField).at(0),
          'Apply hydrating mist',
        );
        await tester.tap(find.text('Save Routine Step'));
        await tester.pumpAndSettle();
        expect(find.text('Apply hydrating mist'), findsOneWidget);
      },
    );

    testWidgets(
      'Skin & Colour Studio renders cleanly on compact 360x640 Android viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          HerPresenceApp(
            skinColourController: SkinColourController(
              repository: LocalSkinColourRepository(persistToDisk: false),
              autoLoad: false,
            ),
            initialRoute: AppRoutes.skinColourStudio,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Skin & Colour Studio'), findsOneWidget);
        expect(find.text('Skin Tone Scanner'), findsOneWidget);
      },
    );
  });
}
