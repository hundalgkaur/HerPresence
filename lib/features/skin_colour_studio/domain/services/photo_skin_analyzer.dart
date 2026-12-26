import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';

import '../entities/skin_colour_entities.dart';
import 'face_try_on_engine.dart';

/// Abstraction for on-device pixel-based regional skin analysis so unit/widget
/// tests can supply deterministic pixel analyses while real devices run genuine
/// CIE L*a*b* pixel sampling on uploaded photographs.
abstract interface class PhotoSkinAnalyzer {
  Future<RegionalSkinAnalysis> analyzePhoto({
    required StudioPhotoZone zone,
    required String filePath,
    DetectedFaceContours? faceContours,
  });
}

/// Real on-device read-only pixel analyzer.
///
/// - Never alters, filters, whitens, or saves modified photographs.
/// - Samples skin pixels strictly from anatomically relevant regions:
///   * Face: ML Kit detected cheek patches (avoiding eyes, hair, lips, background).
///   * Hand: YCbCr skin-range pixels in the central hand region.
///   * Neck: YCbCr skin-range pixels in the central neck/collarbone region.
/// - Converts sampled sRGB to perceptual **CIE L*a*b*** to estimate approximate
///   skin depth (`L*`) and undertone (`a*` vs `b*`), plus checks for underexposure,
///   overexposure, or extreme artificial lighting casts.
class OnDevicePhotoSkinAnalyzer implements PhotoSkinAnalyzer {
  const OnDevicePhotoSkinAnalyzer();

  @override
  Future<RegionalSkinAnalysis> analyzePhoto({
    required StudioPhotoZone zone,
    required String filePath,
    DetectedFaceContours? faceContours,
  }) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        return RegionalSkinAnalysis(
          zone: zone,
          provided: false,
          confidence: AnalysisConfidence.unusable,
          characteristics: 'Photo file unavailable.',
          guidanceNote: 'Please upload or capture a photograph to analyse.',
          qualityWarning: 'Could not read this photograph from device storage.',
        );
      }

      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(
        bytes,
        targetWidth: 240,
      );
      final frame = await codec.getNextFrame();
      final image = frame.image;
      final byteData =
          await image.toByteData(format: ui.ImageByteFormat.rawRgba);

      if (byteData == null) {
        return _unusable(
          zone,
          'Unable to decode image pixels. Please upload a clearer JPEG/PNG photograph.',
        );
      }

      final pixels = byteData.buffer.asUint8List();
      final w = image.width;
      final h = image.height;

      // Determine region-of-interest patches in scaled image space
      final samples = <List<int>>[];
      if (zone == StudioPhotoZone.face &&
          faceContours != null &&
          faceContours.hasCheekAnchors) {
        final sx = w / faceContours.imageSize.width;
        final sy = h / faceContours.imageSize.height;
        final radius = (faceContours.faceWidth * sx * 0.09).clamp(4.0, 22.0);
        for (final center in [
          faceContours.leftCheekCenter!,
          faceContours.rightCheekCenter!,
        ]) {
          _collectCircularRegion(
            pixels: pixels,
            width: w,
            height: h,
            cx: center.dx * sx,
            cy: center.dy * sy,
            radius: radius,
            requireSkinFilter: true,
            out: samples,
          );
        }
      } else {
        // Central anatomical window tailored per zone (hand vs neck vs fallback face)
        final (leftF, topF, rightF, bottomF) = switch (zone) {
          StudioPhotoZone.face => (0.28, 0.25, 0.72, 0.68),
          StudioPhotoZone.hand => (0.22, 0.25, 0.78, 0.78),
          StudioPhotoZone.neck => (0.28, 0.18, 0.72, 0.62),
        };
        _collectRectRegion(
          pixels: pixels,
          width: w,
          height: h,
          left: (w * leftF).round(),
          top: (h * topF).round(),
          right: (w * rightF).round(),
          bottom: (h * bottomF).round(),
          requireSkinFilter: true,
          out: samples,
        );
      }

      if (samples.length < 25) {
        return _unusable(
          zone,
          'Skin area was not clearly visible or lighting was too dim/coloured. Try retaking in natural indirect daylight.',
        );
      }

      // Compute robust trimmed median RGB to ignore specular glare or stray shadows
      final rVals = samples.map((p) => p[0]).toList()..sort();
      final gVals = samples.map((p) => p[1]).toList()..sort();
      final bVals = samples.map((p) => p[2]).toList()..sort();
      final mid = samples.length ~/ 2;
      final medR = rVals[mid];
      final medG = gVals[mid];
      final medB = bVals[mid];

      final lab = _rgbToLab(medR, medG, medB);
      final lStar = lab[0];
      final aStar = lab[1];
      final bStar = lab[2];

      // Quality & lighting checks
      if (lStar < 18.0) {
        return _unusable(
          zone,
          'This photograph appears very dark or heavily shadowed. Please retake near a bright daylight window.',
        );
      }
      if (lStar > 93.0) {
        return _unusable(
          zone,
          'This photograph appears overexposed or washed out. Please retake in soft indirect daylight without flash.',
        );
      }

      final depth = _classifyDepth(lStar);
      final undertone = _classifyUndertone(aStar, bStar);

      // Estimate confidence based on lighting neutrality & face contour confirmation
      final strongColorCast = bStar.abs() > 38 || aStar.abs() > 28;
      final hasFaceAnchors =
          zone == StudioPhotoZone.face && faceContours != null;
      final confidence = strongColorCast
          ? AnalysisConfidence.low
          : (hasFaceAnchors || samples.length > 160
              ? AnalysisConfidence.moderate
              : AnalysisConfidence.low);

      final warning = strongColorCast
          ? 'Warm/coloured ambient lighting detected — result is approximate. Retaking near indirect daylight improves consistency.'
          : null;

      final hex = (0xFF << 24) | (medR << 16) | (medG << 8) | medB;

      return RegionalSkinAnalysis(
        zone: zone,
        provided: true,
        confidence: confidence,
        estimatedDepth: depth,
        estimatedUndertone: undertone,
        sampledHexColor: hex,
        characteristics:
            'Estimated ${depth.label} depth with approximate ${undertone.label.toLowerCase()} undertone characteristics.',
        guidanceNote: _zoneGuidance(zone, depth, undertone),
        qualityWarning: warning,
      );
    } catch (error) {
      debugPrint('OnDevicePhotoSkinAnalyzer error ($zone): $error');
      return _unusable(
        zone,
        'Could not analyse this photograph cleanly. You can retake it or use Manual Selection.',
      );
    }
  }

  RegionalSkinAnalysis _unusable(StudioPhotoZone zone, String warning) {
    return RegionalSkinAnalysis(
      zone: zone,
      provided: true,
      confidence: AnalysisConfidence.unusable,
      characteristics: 'Lighting or framing prevented a reliable estimate.',
      guidanceNote:
          'Upload a clearer photograph taken in indirect daylight, or switch to Manual Selection.',
      qualityWarning: warning,
    );
  }

  void _collectCircularRegion({
    required Uint8List pixels,
    required int width,
    required int height,
    required double cx,
    required double cy,
    required double radius,
    required bool requireSkinFilter,
    required List<List<int>> out,
  }) {
    final left = math.max(0, (cx - radius).floor());
    final right = math.min(width - 1, (cx + radius).ceil());
    final top = math.max(0, (cy - radius).floor());
    final bottom = math.min(height - 1, (cy + radius).ceil());
    final r2 = radius * radius;
    for (var y = top; y <= bottom; y += 2) {
      for (var x = left; x <= right; x += 2) {
        final dx = x - cx;
        final dy = y - cy;
        if (dx * dx + dy * dy > r2) continue;
        final idx = (y * width + x) * 4;
        final r = pixels[idx];
        final g = pixels[idx + 1];
        final b = pixels[idx + 2];
        if (!requireSkinFilter || _isLikelySkinPixel(r, g, b)) {
          out.add([r, g, b]);
        }
      }
    }
  }

  void _collectRectRegion({
    required Uint8List pixels,
    required int width,
    required int height,
    required int left,
    required int top,
    required int right,
    required int bottom,
    required bool requireSkinFilter,
    required List<List<int>> out,
  }) {
    final x0 = left.clamp(0, width - 1);
    final x1 = right.clamp(0, width - 1);
    final y0 = top.clamp(0, height - 1);
    final y1 = bottom.clamp(0, height - 1);
    for (var y = y0; y <= y1; y += 2) {
      for (var x = x0; x <= x1; x += 2) {
        final idx = (y * width + x) * 4;
        final r = pixels[idx];
        final g = pixels[idx + 1];
        final b = pixels[idx + 2];
        if (!requireSkinFilter || _isLikelySkinPixel(r, g, b)) {
          out.add([r, g, b]);
        }
      }
    }
  }

  /// Inclusive YCbCr skin-chroma filter spanning fair through deep espresso tones
  /// while rejecting pure white walls, grey shadows, blue jeans, or bright backgrounds.
  bool _isLikelySkinPixel(int r, int g, int b) {
    final y = 0.299 * r + 0.587 * g + 0.114 * b;
    final cb = 128 - 0.168736 * r - 0.331264 * g + 0.5 * b;
    final cr = 128 + 0.5 * r - 0.418688 * g - 0.081312 * b;
    return y >= 32 &&
        y <= 245 &&
        cb >= 72 &&
        cb <= 132 &&
        cr >= 131 &&
        cr <= 178 &&
        r >= g - 12 &&
        r >= b;
  }

  /// Standard sRGB (0..255) -> CIE L*a*b* (D65 illuminant).
  List<double> _rgbToLab(int r8, int g8, int b8) {
    double linearize(int c) {
      final v = c / 255.0;
      return v <= 0.04045
          ? v / 12.92
          : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
    }

    final r = linearize(r8);
    final g = linearize(g8);
    final b = linearize(b8);

    final x = (r * 0.4124564 + g * 0.3575761 + b * 0.1804375) / 0.95047;
    final y = (r * 0.2126729 + g * 0.7151522 + b * 0.0721750) / 1.00000;
    final z = (r * 0.0193339 + g * 0.1191920 + b * 0.9503041) / 1.08883;

    double f(double t) => t > 0.008856
        ? math.pow(t, 1.0 / 3.0).toDouble()
        : (7.787 * t) + (16.0 / 116.0);

    final fx = f(x);
    final fy = f(y);
    final fz = f(z);

    final lStar = (116.0 * fy) - 16.0;
    final aStar = 500.0 * (fx - fy);
    final bStar = 200.0 * (fy - fz);
    return [lStar, aStar, bStar];
  }

  SkinShadeDepth _classifyDepth(double lStar) {
    if (lStar >= 78.0) return SkinShadeDepth.fair;
    if (lStar >= 69.0) return SkinShadeDepth.light;
    if (lStar >= 60.0) return SkinShadeDepth.lightMedium;
    if (lStar >= 50.0) return SkinShadeDepth.medium;
    if (lStar >= 39.0) return SkinShadeDepth.tan;
    return SkinShadeDepth.deep;
  }

  SkinUndertone _classifyUndertone(double aStar, double bStar) {
    // Olive: noticeable yellow/muted warmth (b*) with comparatively low pink/redness (a*)
    if (bStar >= 11.5 && aStar <= 9.5 && (bStar - aStar) >= 5.0) {
      return SkinUndertone.olive;
    }
    // Warm: golden/peach b* significantly stronger than rosy a*
    if ((bStar - aStar) >= 4.5 && bStar >= 14.0) {
      return SkinUndertone.warm;
    }
    // Cool: rosy/pink a* comparable to or stronger than b*
    if (aStar >= 10.5 && (bStar - aStar) <= 2.0) {
      return SkinUndertone.cool;
    }
    return SkinUndertone.neutral;
  }

  String _zoneGuidance(
    StudioPhotoZone zone,
    SkinShadeDepth depth,
    SkinUndertone undertone,
  ) {
    return switch (zone) {
      StudioPhotoZone.face =>
        'Used to guide flattering lipstick, blush, eyeshadow, and neckline colours for your natural ${depth.label.toLowerCase()} face tone.',
      StudioPhotoZone.hand =>
        'Hands naturally carry their own sun-exposed tone. These ${undertone.label.toLowerCase()}-friendly nail polishes and metals complement your hands directly.',
      StudioPhotoZone.neck =>
        'Clothing colours sit right beside your neck and collarbones; harmonizing with this ${depth.label.toLowerCase()} area creates an effortless glow.',
    };
  }
}
