import '../../features/communication/domain/entities/communication_entities.dart';
import '../../features/confidence/domain/entities/academy_entities.dart';
import '../../features/fashion/domain/entities/fashion_entities.dart';
import '../../features/grooming/domain/entities/grooming_entities.dart';
import '../../features/presence_academy/domain/entities/presence_entities.dart';
import '../constants/app_assets.dart';

/// Backend-ready video metadata entity kept strictly separate from UI widgets.
/// Designed so video URLs and captions can be served from the future Node.js
/// and Express.js REST API without changing player UI code.
class VideoMediaItem {
  const VideoMediaItem({
    required this.id,
    required this.module,
    required this.title,
    required this.subtitle,
    required this.videoUrl,
    required this.posterAsset,
    required this.durationLabel,
    required this.sourceAttribution,
    this.isSampleStream = true,
  });

  factory VideoMediaItem.fromJson(Map<String, dynamic> json) {
    return VideoMediaItem(
      id: json['id'] as String,
      module: json['module'] as String,
      title: json['title'] as String,
      subtitle: (json['subtitle'] as String?) ?? '',
      videoUrl: json['videoUrl'] as String,
      posterAsset: (json['posterAsset'] as String?) ?? AppAssets.onboardingPoise,
      durationLabel: (json['durationLabel'] as String?) ?? '0:15',
      sourceAttribution: (json['sourceAttribution'] as String?) ?? '',
      isSampleStream: (json['isSampleStream'] as bool?) ?? false,
    );
  }

  final String id;
  final String module;
  final String title;
  final String subtitle;
  final String videoUrl;
  final String posterAsset;
  final String durationLabel;
  final String sourceAttribution;
  final bool isSampleStream;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'module': module,
      'title': title,
      'subtitle': subtitle,
      'videoUrl': videoUrl,
      'posterAsset': posterAsset,
      'durationLabel': durationLabel,
      'sourceAttribution': sourceAttribution,
      'isSampleStream': isSampleStream,
    };
  }
}

/// Centralized video catalog with verified, legally usable HTTPS MP4 sample
/// streams (HTTP 200, H.264/AAC compatible with Android ExoPlayer & iOS AVPlayer).
///
/// Replace these URLs with Node.js/CDN lesson streams when backend media hosting
/// is connected.
abstract final class VideoCatalog {
  static const String _flutterButterflyUrl =
      'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';
  static const String _flutterBeeUrl =
      'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';
  static const String _mdnFlowerUrl =
      'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4';
  static const String _w3cSintelTrailerUrl =
      'https://media.w3.org/2010/05/sintel/trailer.mp4';

  /// Verified sample stream list for catalog audits and tests.
  static const List<String> verifiedSampleUrls = [
    _flutterButterflyUrl,
    _flutterBeeUrl,
    _mdnFlowerUrl,
    _w3cSintelTrailerUrl,
  ];

  /// Walking, Sitting, and Body Language Academy lessons.
  static VideoMediaItem forAcademyLesson(AcademyLesson lesson) {
    final (url, duration, attribution) = switch (lesson.track) {
      AcademyTrack.walking => (
          _flutterButterflyUrl,
          '0:07',
          'Sample MP4 · Flutter API Docs (verified stream)',
        ),
      AcademyTrack.sitting => (
          _mdnFlowerUrl,
          '0:05',
          'Sample MP4 · MDN CC0 Public Domain (verified stream)',
        ),
      AcademyTrack.bodyLanguage => (
          _flutterBeeUrl,
          '0:04',
          'Sample MP4 · Flutter API Docs (verified stream)',
        ),
    };

    return VideoMediaItem(
      id: 'video_${lesson.id}',
      module: lesson.track.fullLabel,
      title: lesson.title,
      subtitle: 'Guided movement demonstration · ${lesson.durationLabel}',
      videoUrl: url,
      posterAsset: lesson.imageAsset,
      durationLabel: duration,
      sourceAttribution: attribution,
      isSampleStream: true,
    );
  }

  /// Communication & Personality Coach lessons.
  static VideoMediaItem forCommunicationLesson(CommunicationLesson lesson) {
    final useLongerSample = lesson.lessonNumber.isEven;
    return VideoMediaItem(
      id: 'video_${lesson.id}',
      module: lesson.track.fullLabel,
      title: lesson.title,
      subtitle: 'Vocal pacing & delivery demo · ${lesson.durationLabel}',
      videoUrl: useLongerSample ? _w3cSintelTrailerUrl : _flutterButterflyUrl,
      posterAsset: AppAssets.onboardingVoice,
      durationLabel: useLongerSample ? '0:52' : '0:07',
      sourceAttribution: useLongerSample
          ? 'Sample MP4 · W3C / Blender CC-BY (verified stream)'
          : 'Sample MP4 · Flutter API Docs (verified stream)',
      isSampleStream: true,
    );
  }

  /// Fashion Academy outfit drape & styling walkthroughs.
  static VideoMediaItem forFashionOutfit(OutfitLook outfit) {
    return VideoMediaItem(
      id: 'video_${outfit.id}',
      module: 'Fashion Academy',
      title: '${outfit.title} · Styling Walkthrough',
      subtitle: 'Fabric drape, proportions & movement preview',
      videoUrl: _mdnFlowerUrl,
      posterAsset: outfit.imageAsset,
      durationLabel: '0:05',
      sourceAttribution: 'Sample MP4 · MDN CC0 Public Domain (verified stream)',
      isSampleStream: true,
    );
  }

  /// Grooming & Beauty Academy instructional tutorials.
  static VideoMediaItem forGroomingLesson(GroomingLesson lesson) {
    final useFlower = lesson.category == GroomingCategory.skincare ||
        lesson.category == GroomingCategory.homemadeMasks;
    return VideoMediaItem(
      id: 'video_${lesson.id}',
      module: lesson.category.fullLabel,
      title: lesson.title,
      subtitle: 'Step-by-step demonstration · ${lesson.durationLabel}',
      videoUrl: useFlower ? _mdnFlowerUrl : _flutterBeeUrl,
      posterAsset: lesson.imageAsset,
      durationLabel: useFlower ? '0:05' : '0:04',
      sourceAttribution: useFlower
          ? 'Sample MP4 · MDN CC0 Public Domain (verified stream)'
          : 'Sample MP4 · Flutter API Docs (verified stream)',
      isSampleStream: true,
    );
  }

  /// Presence Academy interactive coaching lessons.
  static VideoMediaItem forPresenceLesson(PresenceLesson lesson) {
    final (url, duration, attribution) = switch (lesson.category) {
      PresenceCategory.sittingStyle => (
          _mdnFlowerUrl,
          '0:05',
          'Sample MP4 · MDN CC0 Public Domain (verified stream)',
        ),
      PresenceCategory.walkingStyle => (
          _flutterButterflyUrl,
          '0:07',
          'Sample MP4 · Flutter API Docs (verified stream)',
        ),
      PresenceCategory.smileExpressions => (
          _flutterBeeUrl,
          '0:04',
          'Sample MP4 · Flutter API Docs (verified stream)',
        ),
      PresenceCategory.communicationCoach => (
          _w3cSintelTrailerUrl,
          '0:52',
          'Sample MP4 · W3C / Blender CC-BY (verified stream)',
        ),
      PresenceCategory.bodyLanguage || PresenceCategory.dailyConfidence => (
          _flutterButterflyUrl,
          '0:07',
          'Sample MP4 · Flutter API Docs (verified stream)',
        ),
    };

    return VideoMediaItem(
      id: 'video_${lesson.id}',
      module: lesson.category.fullTitle,
      title: lesson.title,
      subtitle: '${lesson.subgroup} · ${lesson.durationLabel}',
      videoUrl: url,
      posterAsset: lesson.imageAsset,
      durationLabel: duration,
      sourceAttribution: attribution,
      isSampleStream: true,
    );
  }
}
