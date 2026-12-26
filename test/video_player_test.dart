import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/theme/app_theme.dart';
import 'package:her_presence/core/constants/app_assets.dart';
import 'package:her_presence/core/video/hp_video_player.dart';
import 'package:her_presence/core/video/video_catalog.dart';
import 'package:her_presence/features/communication/data/datasources/local_communication_mock_data.dart';
import 'package:her_presence/features/communication/domain/entities/communication_entities.dart';
import 'package:her_presence/features/confidence/data/datasources/local_academy_mock_data.dart';
import 'package:her_presence/features/confidence/domain/entities/academy_entities.dart';
import 'package:her_presence/features/fashion/data/datasources/local_fashion_mock_data.dart';
import 'package:her_presence/features/fashion/domain/entities/fashion_entities.dart';
import 'package:her_presence/features/grooming/data/datasources/local_grooming_mock_data.dart';
import 'package:her_presence/features/grooming/domain/entities/grooming_entities.dart';

class FakeVideoPlaybackController extends HpVideoPlaybackController {
  FakeVideoPlaybackController({
    this.shouldFailInitialize = false,
    this.totalDuration = const Duration(seconds: 15),
  });

  final bool shouldFailInitialize;
  final Duration totalDuration;

  bool _initialized = false;
  bool _playing = false;
  bool _hasError = false;
  String? _errorDescription;
  Duration _position = Duration.zero;
  double _volume = 1.0;
  bool disposed = false;

  @override
  bool get isInitialized => _initialized;

  @override
  bool get isPlaying => _playing;

  @override
  bool get isBuffering => false;

  @override
  bool get hasError => _hasError;

  @override
  String? get errorDescription => _errorDescription;

  @override
  Duration get position => _position;

  @override
  Duration get duration => totalDuration;

  @override
  double get volume => _volume;

  @override
  double get aspectRatio => 16 / 9;

  @override
  Future<void> initialize() async {
    if (shouldFailInitialize) {
      _hasError = true;
      _errorDescription = 'SocketException: Failed host lookup';
      throw Exception(_errorDescription);
    }
    _initialized = true;
    notifyListeners();
  }

  @override
  Future<void> play() async {
    _playing = true;
    notifyListeners();
  }

  @override
  Future<void> pause() async {
    _playing = false;
    notifyListeners();
  }

  @override
  Future<void> seekTo(Duration position) async {
    _position = position;
    notifyListeners();
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume.clamp(0.0, 1.0);
    notifyListeners();
  }

  @override
  Widget buildVideoSurface() {
    return Container(
      key: const Key('fake_video_surface'),
      color: Colors.black87,
      alignment: Alignment.center,
      child: Text(
        _playing ? 'PLAYING' : 'PAUSED',
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  @override
  void dispose() {
    disposed = true;
    super.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('VideoCatalog metadata & URLs', () {
    test('provides valid HTTPS MP4 streams for all lesson modules and supports JSON',
        () {
      final academyLesson =
          AcademyLesson.fromJson(LocalAcademyMockData.lessonsJson.first);
      final commLesson = CommunicationLesson.fromJson(
        LocalCommunicationMockData.lessonsJson.first,
      );
      final outfit = OutfitLook.fromJson(LocalFashionMockData.outfitsJson.first);
      final groomingLesson =
          GroomingLesson.fromJson(LocalGroomingMockData.lessonsJson.first);

      final items = [
        VideoCatalog.forAcademyLesson(academyLesson),
        VideoCatalog.forCommunicationLesson(commLesson),
        VideoCatalog.forFashionOutfit(outfit),
        VideoCatalog.forGroomingLesson(groomingLesson),
      ];

      for (final item in items) {
        final uri = Uri.tryParse(item.videoUrl);
        expect(uri, isNotNull);
        expect(uri!.scheme, 'https');
        expect(item.videoUrl, endsWith('.mp4'));
        final roundTrip = VideoMediaItem.fromJson(item.toJson());
        expect(roundTrip.id, item.id);
        expect(roundTrip.videoUrl, item.videoUrl);
      }
    });
  });

  group('HpVideoPlayer playback, seek, volume, fullscreen, error & retry', () {
    const sampleMedia = VideoMediaItem(
      id: 'vid_test_1',
      module: 'Walking Academy',
      title: 'Natural Confident Stride',
      subtitle: 'Guided demonstration',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      posterAsset: AppAssets.onboardingPoise,
      durationLabel: '0:15',
      sourceAttribution: 'Sample MP4 · Flutter API Docs',
    );

    testWidgets(
      'initializes on Play, pauses/resumes, seeks, toggles volume, opens fullscreen, and disposes cleanly',
      (tester) async {
        late FakeVideoPlaybackController fakeController;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: SingleChildScrollView(
                child: HpVideoPlayer(
                  media: sampleMedia,
                  controllerFactory: (_) {
                    fakeController = FakeVideoPlaybackController();
                    return fakeController;
                  },
                ),
              ),
            ),
          ),
        );

        // Tap Play button -> initializes & starts playing
        await tester.tap(find.byTooltip('Play'));
        await tester.pumpAndSettle();

        expect(fakeController.isInitialized, isTrue);
        expect(fakeController.isPlaying, isTrue);
        expect(find.byKey(const Key('fake_video_surface')), findsOneWidget);

        // Pause playback
        await tester.tap(find.byTooltip('Pause'));
        await tester.pumpAndSettle();
        expect(fakeController.isPlaying, isFalse);

        // Resume playback
        await tester.tap(find.byTooltip('Play'));
        await tester.pumpAndSettle();
        expect(fakeController.isPlaying, isTrue);

        // Seek via controller verification + Slider present
        await fakeController.seekTo(const Duration(seconds: 6));
        await tester.pumpAndSettle();
        expect(find.text('0:06'), findsOneWidget);

        // Open volume controls and mute
        await tester.tap(find.byTooltip('Volume & Mute'));
        await tester.pumpAndSettle();
        expect(find.text('Mute'), findsOneWidget);
        await tester.tap(find.text('Mute'));
        await tester.pumpAndSettle();
        expect(fakeController.volume, 0.0);
        expect(find.text('Unmute'), findsOneWidget);

        // Open full-screen playback and exit
        await tester.tap(find.byTooltip('Full screen'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Exit full screen'), findsOneWidget);

        await tester.tap(find.byTooltip('Exit full screen'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Full screen'), findsOneWidget);

        // Dispose widget -> disposes underlying video controller
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
        expect(fakeController.disposed, isTrue);
      },
    );

    testWidgets('displays error overlay on failure and recovers on Retry',
        (tester) async {
      var attempt = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: HpVideoPlayer(
              media: sampleMedia,
              controllerFactory: (_) {
                attempt++;
                return FakeVideoPlaybackController(
                  shouldFailInitialize: attempt == 1,
                );
              },
            ),
          ),
        ),
      );

      // First play attempt fails -> shows error & Retry button
      await tester.tap(find.byTooltip('Play'));
      await tester.pumpAndSettle();
      expect(find.text('Retry'), findsOneWidget);
      expect(find.textContaining('internet connection'), findsOneWidget);

      // Tap Retry -> succeeds on second attempt
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Retry'), findsNothing);
      expect(find.byKey(const Key('fake_video_surface')), findsOneWidget);
    });
  });
}
