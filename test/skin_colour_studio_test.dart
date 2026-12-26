import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/skin_colour_studio/data/repositories/local_skin_colour_repository.dart';
import 'package:her_presence/features/skin_colour_studio/domain/entities/skin_colour_entities.dart';
import 'package:her_presence/features/skin_colour_studio/domain/services/face_try_on_engine.dart';
import 'package:her_presence/features/skin_colour_studio/domain/services/photo_skin_analyzer.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/personal_colour_profile_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skin_tone_scanner_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skincare_education_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/screens/skincare_routine_builder_screen.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/state/skin_colour_controller.dart';
import 'package:her_presence/features/skin_colour_studio/presentation/widgets/studio_category_bar.dart';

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

class FakeFaceTryOnEngine implements FaceTryOnEngine {
  FakeFaceTryOnEngine({this.shouldDetect = true});

  final bool shouldDetect;

  @override
  Future<FaceDetectionResult> analyzeFacePhoto(String filePath) async {
    if (!shouldDetect) {
      return const FaceDetectionResult(
        status: FaceDetectionStatus.noFaceFound,
        message: 'No clear front-facing face detected.',
      );
    }

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 200, 240),
      Paint()..color = const Color(0xFFD9AB82),
    );
    final image = await recorder.endRecording().toImage(200, 240);

    const contours = DetectedFaceContours(
      imageSize: Size(200, 240),
      upperLipTop: [Offset(75, 165), Offset(100, 160), Offset(125, 165)],
      upperLipBottom: [Offset(78, 172), Offset(100, 171), Offset(122, 172)],
      lowerLipTop: [Offset(78, 174), Offset(100, 175), Offset(122, 174)],
      lowerLipBottom: [Offset(76, 184), Offset(100, 188), Offset(124, 184)],
      leftEye: [
        Offset(56, 98),
        Offset(64, 94),
        Offset(74, 94),
        Offset(82, 98),
        Offset(74, 102),
        Offset(64, 102),
      ],
      rightEye: [
        Offset(118, 98),
        Offset(126, 94),
        Offset(136, 94),
        Offset(144, 98),
        Offset(136, 102),
        Offset(126, 102),
      ],
      leftEyebrowBottom: [Offset(54, 82), Offset(69, 78), Offset(84, 82)],
      rightEyebrowBottom: [Offset(116, 82), Offset(131, 78), Offset(146, 82)],
      leftCheekCenter: Offset(62, 134),
      rightCheekCenter: Offset(138, 134),
      faceWidth: 130,
      faceHeight: 170,
    );

    return FaceDetectionResult(
      status: FaceDetectionStatus.detected,
      image: image,
      contours: contours,
    );
  }

  @override
  Future<void> dispose() async {}
}

class FakeRegionalSkinAnalyzer implements PhotoSkinAnalyzer {
  @override
  Future<RegionalSkinAnalysis> analyzePhoto({
    required StudioPhotoZone zone,
    required String filePath,
    DetectedFaceContours? faceContours,
  }) async {
    return switch (zone) {
      StudioPhotoZone.face => const RegionalSkinAnalysis(
          zone: StudioPhotoZone.face,
          provided: true,
          confidence: AnalysisConfidence.moderate,
          estimatedDepth: SkinShadeDepth.medium,
          estimatedUndertone: SkinUndertone.warm,
          sampledHexColor: 0xFFC48E62,
          characteristics: 'Estimated Medium depth with warm undertone.',
          guidanceNote: 'Face tone analysed cleanly.',
        ),
      StudioPhotoZone.hand => const RegionalSkinAnalysis(
          zone: StudioPhotoZone.hand,
          provided: true,
          confidence: AnalysisConfidence.moderate,
          estimatedDepth: SkinShadeDepth.tan,
          estimatedUndertone: SkinUndertone.olive,
          sampledHexColor: 0xFFA26A43,
          characteristics: 'Estimated Tan depth with olive undertone.',
          guidanceNote: 'Hand carries deeper sun-warmed depth than face.',
        ),
      StudioPhotoZone.neck => const RegionalSkinAnalysis(
          zone: StudioPhotoZone.neck,
          provided: true,
          confidence: AnalysisConfidence.moderate,
          estimatedDepth: SkinShadeDepth.lightMedium,
          estimatedUndertone: SkinUndertone.neutral,
          sampledHexColor: 0xFFD9AB82,
          characteristics: 'Estimated Light-Medium depth with neutral undertone.',
          guidanceNote: 'Neck is slightly lighter than cheek area.',
        ),
    };
  }
}

Future<String> _createTempSolidPng(Color color, String name) async {
  final dir = await Directory.systemTemp.createTemp('hp_img_');
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(
    const Rect.fromLTWH(0, 0, 120, 120),
    Paint()..color = color,
  );
  final image = await recorder.endRecording().toImage(120, 120);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File('${dir.path}/$name.png');
  await file.writeAsBytes(bytes!.buffer.asUint8List());
  return file.path;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Real photo pixel analyzer, shade catalog & privacy persistence', () {
    test('catalog covers all required Clothing, Lipstick, Nail Polish, Jewellery shades & safe skincare guides',
        () {
      final repo = LocalSkinColourRepository(persistToDisk: false);
      final catalog = repo.getColourCatalog();
      final topics = repo.getSkincareTopics();

      final clothing = catalog
          .where((s) => s.category == TryOnCategory.clothing)
          .map((s) => s.name)
          .toSet();
      expect(
        clothing,
        containsAll([
          'Cream',
          'Ivory',
          'Olive Green',
          'Burgundy',
          'Navy Blue',
          'Lavender',
          'Terracotta',
          'Chocolate Brown',
          'Pastel Pink',
          'Emerald Green',
        ]),
      );

      final lipsticks = catalog
          .where((s) => s.category == TryOnCategory.lipstick)
          .map((s) => s.name)
          .toSet();
      expect(
        lipsticks,
        containsAll([
          'Nude',
          'Rose Pink',
          'Peach',
          'Coral',
          'Classic Red',
          'Wine',
          'Maroon',
          'Mauve',
          'Brown Nude',
        ]),
      );

      final nails = catalog
          .where((s) => s.category == TryOnCategory.nailPolish)
          .map((s) => s.name)
          .toSet();
      expect(
        nails,
        containsAll([
          'Nude',
          'Pink',
          'Red',
          'Maroon',
          'Burgundy',
          'Brown',
          'Wine',
          'Pastel Blush',
          'French Manicure',
        ]),
      );

      for (final topic in topics) {
        final safeCopy =
            '${topic.overview} ${topic.gentleHabits.join(' ')}'.toLowerCase();
        expect(safeCopy, isNot(contains('bleach')));
        expect(safeCopy, isNot(contains('lemon juice')));
        expect(safeCopy, isNot(contains('baking soda')));
      }
    });

    test('OnDevicePhotoSkinAnalyzer classifies real RGB pixels into CIE L*a*b* depth/undertone and flags dark photos',
        () async {
      const analyzer = OnDevicePhotoSkinAnalyzer();
      final warmMediumPath =
          await _createTempSolidPng(const Color(0xFFC68B59), 'warm_medium');
      final tooDarkPath =
          await _createTempSolidPng(const Color(0xFF140E0C), 'too_dark');

      final good = await analyzer.analyzePhoto(
        zone: StudioPhotoZone.hand,
        filePath: warmMediumPath,
      );
      expect(good.provided, isTrue);
      expect(good.estimatedDepth, isNotNull);
      expect(good.estimatedUndertone, SkinUndertone.warm);
      expect(good.sampledHexColor, isNotNull);

      final dark = await analyzer.analyzePhoto(
        zone: StudioPhotoZone.face,
        filePath: tooDarkPath,
      );
      expect(dark.confidence, AnalysisConfidence.unusable);
      expect(dark.needsBetterPhoto, isTrue);
    });

    test('never auto-selects default skin tone and keeps photos session-only unless user opts in to save',
        () async {
      final tempDir = await Directory.systemTemp.createTemp('hp_priv_');
      addTearDown(() async {
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      });
      final filePath = '${tempDir.path}/studio.json';

      final writer = SkinColourController(
        repository: LocalSkinColourRepository(
          persistToDisk: true,
          storageFilePath: filePath,
        ),
        photoPicker: FakeStudioPhotoPicker(['/tmp/session_face.jpg']),
        faceTryOnEngine: FakeFaceTryOnEngine(shouldDetect: false),
        photoSkinAnalyzer: FakeRegionalSkinAnalyzer(),
        autoLoad: false,
      );

      // Scenario 1: No auto-selected defaults on start
      expect(writer.selectedShade, isNull);
      expect(writer.selectedUndertone, isNull);
      expect(writer.hasAnalysis, isFalse);

      // Upload photo with persistUploadedPhotos == false (default)
      await writer.setPhotoConsent(true);
      await writer.captureOrPickPhoto(
        zone: StudioPhotoZone.face,
        source: ImageSource.gallery,
      );
      expect(writer.photoPathFor(StudioPhotoZone.face), '/tmp/session_face.jpg');

      // Reload fresh controller -> session photo was NOT permanently saved
      final reader = SkinColourController(
        repository: LocalSkinColourRepository(
          persistToDisk: true,
          storageFilePath: filePath,
        ),
        autoLoad: false,
      );
      await reader.load();
      expect(reader.photoPathFor(StudioPhotoZone.face), isNull);

      // Opt in to persist photos + save favourite shade -> persists cleanly
      await writer.setPersistUploadedPhotos(true);
      await writer.toggleSwatchSaved('lip_mauve');
      await reader.load();
      expect(reader.photoPathFor(StudioPhotoZone.face), '/tmp/session_face.jpg');
      expect(reader.isSwatchSaved('lip_mauve'), isTrue);
    });
  });

  group('All 13 End-to-End Colour Studio User Scenarios', () {
    testWidgets(
      'Scenarios 1 & 2: Opens empty state with no auto-selected tone, then completes Manual Skin Tone Selection',
      (tester) async {
        final controller = SkinColourController(
          repository: LocalSkinColourRepository(persistToDisk: false),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            skinColourController: controller,
            initialRoute: AppRoutes.skinColourStudio,
          ),
        );
        await tester.pumpAndSettle();

        // Scenario 1: Empty state on Studio Hub
        expect(find.text('No Skin Analysis Yet'), findsOneWidget);
        expect(controller.selectedShade, isNull);
        expect(controller.selectedUndertone, isNull);

        // Open Personal Colour Analysis
        await tester.ensureVisible(find.text('Start Personal Colour Analysis'));
        await tester.tap(find.text('Start Personal Colour Analysis'));
        await tester.pumpAndSettle();
        expect(find.byType(SkinToneScannerScreen), findsOneWidget);
        expect(find.text('Ready When You Are'), findsOneWidget);

        // Scenario 2: Switch to Option B (Manual Selection), choose Tan + Olive
        await tester.ensureVisible(find.text('Manual Selection'));
        await tester.tap(find.text('Manual Selection'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Tan'));
        await tester.tap(find.text('Tan'));
        await tester.ensureVisible(find.text('Olive'));
        await tester.tap(find.text('Olive'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Generate Manual Colour Profile'));
        await tester.tap(find.text('Generate Manual Colour Profile'));
        await tester.pumpAndSettle();

        expect(controller.analysisResult?.approximateShade, SkinShadeDepth.tan);
        expect(controller.analysisResult?.undertone, SkinUndertone.olive);
        expect(find.text('Tan · Olive Undertone'), findsOneWidget);
      },
    );

    testWidgets(
      'Scenarios 3, 4, 5, 6 & 12: Progressive uploads (Face only -> Face+Hand -> All 3), independent regional analysis, and photo removal',
      (tester) async {
        final paths = await tester.runAsync(() async {
          return [
            await _createTempSolidPng(const Color(0xFFC48E62), 'face'),
            await _createTempSolidPng(const Color(0xFFA26A43), 'hand'),
            await _createTempSolidPng(const Color(0xFFD9AB82), 'neck'),
          ];
        });
        final facePng = paths![0];
        final handPng = paths[1];
        final neckPng = paths[2];

        final controller = SkinColourController(
          repository: LocalSkinColourRepository(persistToDisk: false),
          photoPicker: FakeStudioPhotoPicker([facePng, handPng, neckPng]),
          faceTryOnEngine: FakeFaceTryOnEngine(shouldDetect: true),
          photoSkinAnalyzer: FakeRegionalSkinAnalyzer(),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            skinColourController: controller,
            initialRoute: AppRoutes.skinToneScanner,
          ),
        );
        await tester.pumpAndSettle();

        // Scenario 3: Upload Face photo only -> consent dialog appears first
        await tester.ensureVisible(find.text('Upload Photo').at(0));
        await tester.tap(find.text('Upload Photo').at(0));
        await tester.pumpAndSettle();
        expect(find.text('Photo Privacy & Permission'), findsOneWidget);
        await tester.tap(find.text('I Consent'));
        await tester.pumpAndSettle();
        expect(controller.photoPathFor(StudioPhotoZone.face), facePng);

        await tester.runAsync(() => controller.analyzeUploadedPhotos());
        await tester.pumpAndSettle();
        expect(
          controller.analysisResult?.analysisForZone(StudioPhotoZone.face)?.provided,
          isTrue,
        );
        expect(
          controller.analysisResult?.analysisForZone(StudioPhotoZone.hand)?.provided,
          isFalse,
        );

        // Scenario 4 & 5: Add Hand and Neck photos -> independent regional results!
        final allThree = await tester.runAsync(() async {
          await controller.captureOrPickPhoto(
            zone: StudioPhotoZone.hand,
            source: ImageSource.gallery,
          );
          await controller.captureOrPickPhoto(
            zone: StudioPhotoZone.neck,
            source: ImageSource.gallery,
          );
          return controller.analyzeUploadedPhotos();
        });
        await tester.pumpAndSettle();

        // Scenario 6: Verify separate regional depths/undertones (never forced identical)
        expect(
          allThree?.analysisForZone(StudioPhotoZone.face)?.estimatedDepth,
          SkinShadeDepth.medium,
        );
        expect(
          allThree?.analysisForZone(StudioPhotoZone.hand)?.estimatedDepth,
          SkinShadeDepth.tan,
        );
        expect(
          allThree?.analysisForZone(StudioPhotoZone.neck)?.estimatedDepth,
          SkinShadeDepth.lightMedium,
        );
        expect(allThree?.faceNeckRelationship, contains('slightly lighter'));

        // Open Full Profile and check "Colours that complement your natural complexion"
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
        await tester.ensureVisible(
          find.text('Open Full Personal Colour Profile'),
        );
        await tester.tap(find.text('Open Full Personal Colour Profile'));
        await tester.pumpAndSettle();
        expect(find.byType(PersonalColourProfileScreen), findsOneWidget);
        expect(
          find.text('Colours that complement your natural complexion'),
          findsOneWidget,
        );

        // Scenario 12: Remove an uploaded photograph cleanly
        await controller.removePhoto(StudioPhotoZone.hand);
        expect(controller.photoPathFor(StudioPhotoZone.hand), isNull);
        expect(controller.photoPathFor(StudioPhotoZone.face), facePng);
      },
    );

    testWidgets(
      'Scenarios 7, 8, 9, 10, 11 & 13: Try-On Lipstick, Nail Polish, Clothing (Neck photo), Side-by-Side Compare, Reset Original Photo, and Save Favourite',
      (tester) async {
        final paths = await tester.runAsync(() async {
          return [
            await _createTempSolidPng(const Color(0xFFC48E62), 'tryon_face'),
            await _createTempSolidPng(const Color(0xFFD9AB82), 'tryon_neck'),
            await _createTempSolidPng(const Color(0xFFA26A43), 'tryon_hand'),
          ];
        });
        final facePng = paths![0];
        final neckPng = paths[1];
        final handPng = paths[2];

        final controller = SkinColourController(
          repository: LocalSkinColourRepository(
            persistToDisk: false,
            initialState: SkinStudioPersistedState(
              photoConsentGranted: true,
              persistUploadedPhotos: true,
              photoPaths: {
                StudioPhotoZone.face: facePng,
                StudioPhotoZone.neck: neckPng,
                StudioPhotoZone.hand: handPng,
              },
            ),
          ),
          faceTryOnEngine: FakeFaceTryOnEngine(shouldDetect: true),
          photoSkinAnalyzer: FakeRegionalSkinAnalyzer(),
          autoLoad: false,
        );
        await tester.runAsync(() async {
          await controller.load();
          await controller.analyzeUploadedPhotos();
        });

        await tester.pumpWidget(
          HerPresenceApp(
            skinColourController: controller,
            initialRoute: AppRoutes.virtualTryOn,
          ),
        );
        await tester.pumpAndSettle();

        // Scenario 9 & 10: Clothing uses Neck photo, switches to Olive Green, compares side-by-side
        expect(controller.clothingPreviewPhotoPath, neckPng);
        expect(find.byType(StudioCategoryBar), findsOneWidget);
        await tester.ensureVisible(find.text('Olive Green'));
        await tester.tap(find.text('Olive Green'));
        await tester.pumpAndSettle();
        expect(controller.selectedClothingSwatch.name, 'Olive Green');

        await tester.ensureVisible(
          find.text('Compare Two Clothing Colours Side-by-Side'),
        );
        await tester.tap(
          find.text('Compare Two Clothing Colours Side-by-Side'),
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('Option A · Olive Green'), findsWidgets);

        // Scenario 11: Reset Original Photo -> shows unmodified original photo
        await tester.ensureVisible(find.text('Reset Original Photo'));
        await tester.tap(find.text('Reset Original Photo'));
        await tester.pumpAndSettle();
        expect(find.text('Original Photo (Unmodified)'), findsOneWidget);

        // Scenario 7 & 10 & 13: Switch to Lipstick -> live ML contours, switch to Mauve, compare side-by-side, save favourite
        await tester.ensureVisible(find.text('Lipstick'));
        await tester.tap(find.text('Lipstick'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Live Landmark Try-On'), findsOneWidget);

        await tester.ensureVisible(find.text('Mauve'));
        await tester.tap(find.text('Mauve'));
        await tester.pumpAndSettle();
        expect(controller.selectedLipstickSwatch.name, 'Mauve');

        await tester.ensureVisible(
          find.text('Compare Two Lipstick Shades Side-by-Side'),
        );
        await tester.tap(
          find.text('Compare Two Lipstick Shades Side-by-Side'),
        );
        await tester.pumpAndSettle();
        expect(find.textContaining('Compare · Mauve vs Wine'), findsOneWidget);

        await tester.ensureVisible(find.text('Save'));
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(controller.isSwatchSaved('lip_mauve'), isTrue);
        expect(find.textContaining('Saved "Mauve"'), findsOneWidget);

        // Scenario 8: Switch to Nail Polish -> select French Manicure without affecting Lipstick
        await tester.ensureVisible(find.text('Nail Polish'));
        await tester.tap(find.text('Nail Polish'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('French Manicure'));
        await tester.tap(find.text('French Manicure'));
        await tester.pumpAndSettle();
        expect(controller.selectedNailSwatch.name, 'French Manicure');
        expect(controller.selectedLipstickSwatch.name, 'Mauve');
      },
    );

    testWidgets(
      'Skincare Education & Routine Builder remain fully intact on compact 360x640 viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final controller = SkinColourController(
          repository: LocalSkinColourRepository(persistToDisk: false),
          autoLoad: false,
        );

        await tester.pumpWidget(
          HerPresenceApp(
            skinColourController: controller,
            initialRoute: AppRoutes.skincareEducation,
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(SkincareEducationScreen), findsOneWidget);
        expect(find.text('Hand Care'), findsWidgets);

        await tester.pumpWidget(
          HerPresenceApp(
            key: const ValueKey('routine_app'),
            skinColourController: controller,
            initialRoute: AppRoutes.skincareRoutineBuilder,
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(SkincareRoutineBuilderScreen), findsOneWidget);
        await tester.tap(
          find.text('Gentle lukewarm rinse or mild cleanser'),
        );
        await tester.pumpAndSettle();
        expect(controller.isRoutineStepCompleted('rt_am_cleanse'), isTrue);
      },
    );
  });
}
