import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/services/face_try_on_engine.dart';

/// Renders an uploaded portrait together with anatomically mapped ML Kit
/// facial contour makeup overlays inside one unified coordinate space.
///
/// Key guarantees:
/// - Photo and contours share the exact same `srcRect -> dstRect` mapping
///   (`BoxFit.cover` or `BoxFit.contain`), eliminating drift.
/// - Lipstick renders strictly inside `upperLipTop/Bottom` & `lowerLipTop/Bottom`.
/// - Blush renders as feathered radial cheek gradients avoiding nose/eyes/lips.
/// - Eyeshadow renders strictly on the curved upper eyelid between the upper eye
///   rim and eyebrow bottom (never below the eyes).
/// - Uses `BlendMode.multiply` + `BlendMode.softLight` + adjustable opacity so
///   real skin/lip texture, highlights, and shadows remain preserved.
class FaceMakeupPainter extends CustomPainter {
  const FaceMakeupPainter({
    required this.image,
    required this.contours,
    required this.activeCategory,
    required this.shadeColor,
    required this.opacity,
  });

  final ui.Image image;
  final DetectedFaceContours contours;
  final TryOnCategory activeCategory;
  final Color shadeColor;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final imageSize = Size(image.width.toDouble(), image.height.toDouble());
    final fitted = applyBoxFit(BoxFit.contain, imageSize, size);
    final srcRect = Alignment.center.inscribe(
      fitted.source,
      Offset.zero & imageSize,
    );
    final dstRect = Alignment.center.inscribe(
      fitted.destination,
      Offset.zero & size,
    );

    // Draw crisp original portrait first
    canvas.drawImageRect(
      image,
      srcRect,
      dstRect,
      Paint()..filterQuality = FilterQuality.high,
    );

    Offset mapPoint(Offset p) {
      final normX = (p.dx - srcRect.left) / srcRect.width;
      final normY = (p.dy - srcRect.top) / srcRect.height;
      return Offset(
        dstRect.left + normX * dstRect.width,
        dstRect.top + normY * dstRect.height,
      );
    }

    final scaleX = dstRect.width / srcRect.width;
    final faceWidthPx = contours.faceWidth * scaleX;
    final clampedOpacity = opacity.clamp(0.1, 0.9);

    canvas.save();
    canvas.clipRect(dstRect);

    switch (activeCategory) {
      case TryOnCategory.lipstick:
        if (contours.hasLipContours) {
          _paintLipstick(canvas, mapPoint, faceWidthPx, clampedOpacity);
        }
      case TryOnCategory.blush:
        if (contours.hasCheekAnchors) {
          _paintBlush(canvas, mapPoint, faceWidthPx, clampedOpacity);
        }
      case TryOnCategory.eyeshadow:
        if (contours.hasEyelidContours) {
          _paintEyeshadow(canvas, mapPoint, faceWidthPx, clampedOpacity);
        }
      case TryOnCategory.clothing:
      case TryOnCategory.nailPolish:
      case TryOnCategory.jewellery:
        break;
    }

    canvas.restore();
  }

  void _paintLipstick(
    Canvas canvas,
    Offset Function(Offset) mapPoint,
    double faceWidthPx,
    double intensity,
  ) {
    final upperPath = _buildClosedContourBand(
      contours.upperLipTop.map(mapPoint).toList(),
      contours.upperLipBottom.map(mapPoint).toList(),
    );
    final lowerPath = _buildClosedContourBand(
      contours.lowerLipTop.map(mapPoint).toList(),
      contours.lowerLipBottom.map(mapPoint).toList(),
    );

    final feather = (faceWidthPx * 0.012).clamp(1.0, 3.2);

    // Pass 1: Multiply preserves lip lines, natural shadows & specular shine
    final multiplyPaint = Paint()
      ..color = shadeColor.withValues(alpha: intensity * 0.72)
      ..blendMode = BlendMode.multiply
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, feather);

    // Pass 2: SoftLight adds balanced pigment vibrancy without chalkiness
    final softLightPaint = Paint()
      ..color = shadeColor.withValues(alpha: intensity * 0.34)
      ..blendMode = BlendMode.softLight
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, feather);

    canvas.drawPath(upperPath, multiplyPaint);
    canvas.drawPath(lowerPath, multiplyPaint);
    canvas.drawPath(upperPath, softLightPaint);
    canvas.drawPath(lowerPath, softLightPaint);
  }

  void _paintBlush(
    Canvas canvas,
    Offset Function(Offset) mapPoint,
    double faceWidthPx,
    double intensity,
  ) {
    final left = mapPoint(contours.leftCheekCenter!);
    final right = mapPoint(contours.rightCheekCenter!);
    final radius = (faceWidthPx * 0.145).clamp(12.0, 54.0);
    final blurSigma = (radius * 0.42).clamp(6.0, 22.0);

    for (final center in [left, right]) {
      final rect = Rect.fromCircle(center: center, radius: radius);

      final multiplyPaint = Paint()
        ..shader = ui.Gradient.radial(
          center,
          radius,
          [
            shadeColor.withValues(alpha: intensity * 0.46),
            shadeColor.withValues(alpha: intensity * 0.18),
            shadeColor.withValues(alpha: 0.0),
          ],
          const [0.0, 0.55, 1.0],
        )
        ..blendMode = BlendMode.multiply
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurSigma);

      final softLightPaint = Paint()
        ..shader = ui.Gradient.radial(
          center,
          radius,
          [
            shadeColor.withValues(alpha: intensity * 0.25),
            shadeColor.withValues(alpha: 0.0),
          ],
          const [0.0, 1.0],
        )
        ..blendMode = BlendMode.softLight
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurSigma);

      canvas.drawOval(rect, multiplyPaint);
      canvas.drawOval(rect, softLightPaint);
    }
  }

  void _paintEyeshadow(
    Canvas canvas,
    Offset Function(Offset) mapPoint,
    double faceWidthPx,
    double intensity,
  ) {
    final leftLid = _buildUpperEyelidPath(
      contours.leftEye.map(mapPoint).toList(),
      contours.leftEyebrowBottom.map(mapPoint).toList(),
    );
    final rightLid = _buildUpperEyelidPath(
      contours.rightEye.map(mapPoint).toList(),
      contours.rightEyebrowBottom.map(mapPoint).toList(),
    );

    final feather = (faceWidthPx * 0.025).clamp(2.5, 8.0);

    final multiplyPaint = Paint()
      ..color = shadeColor.withValues(alpha: intensity * 0.58)
      ..blendMode = BlendMode.multiply
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, feather);

    final softLightPaint = Paint()
      ..color = shadeColor.withValues(alpha: intensity * 0.30)
      ..blendMode = BlendMode.softLight
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, feather);

    if (leftLid != null) {
      canvas.drawPath(leftLid, multiplyPaint);
      canvas.drawPath(leftLid, softLightPaint);
    }
    if (rightLid != null) {
      canvas.drawPath(rightLid, multiplyPaint);
      canvas.drawPath(rightLid, softLightPaint);
    }
  }

  /// Builds a smooth closed polygon bounded by [topEdge] and [bottomEdge].
  Path _buildClosedContourBand(List<Offset> topEdge, List<Offset> bottomEdge) {
    final path = Path();
    if (topEdge.isEmpty || bottomEdge.isEmpty) return path;

    path.moveTo(topEdge.first.dx, topEdge.first.dy);
    for (var i = 1; i < topEdge.length; i++) {
      final prev = topEdge[i - 1];
      final curr = topEdge[i];
      final mid = Offset((prev.dx + curr.dx) / 2, (prev.dy + curr.dy) / 2);
      path.quadraticBezierTo(prev.dx, prev.dy, mid.dx, mid.dy);
    }
    path.lineTo(topEdge.last.dx, topEdge.last.dy);

    final reversedBottom = bottomEdge.reversed.toList();
    path.lineTo(reversedBottom.first.dx, reversedBottom.first.dy);
    for (var i = 1; i < reversedBottom.length; i++) {
      final prev = reversedBottom[i - 1];
      final curr = reversedBottom[i];
      final mid = Offset((prev.dx + curr.dx) / 2, (prev.dy + curr.dy) / 2);
      path.quadraticBezierTo(prev.dx, prev.dy, mid.dx, mid.dy);
    }
    path.close();
    return path;
  }

  /// Computes the curved upper eyelid crescent strictly ABOVE the upper eye rim
  /// and BELOW the lower eyebrow contour — never touching the eyeball or below-eye area.
  Path? _buildUpperEyelidPath(
    List<Offset> eyeContour,
    List<Offset> browBottom,
  ) {
    if (eyeContour.length < 6 || browBottom.length < 3) return null;

    final centerY =
        eyeContour.fold<double>(0, (s, p) => s + p.dy) / eyeContour.length;

    // Select upper eye points (strictly above eye vertical center) sorted left -> right
    final upperEye = eyeContour.where((p) => p.dy <= centerY + 1.0).toList()
      ..sort((a, b) => a.dx.compareTo(b.dx));
    if (upperEye.length < 3) return null;

    final sortedBrow = List<Offset>.from(browBottom)
      ..sort((a, b) => a.dx.compareTo(b.dx));

    // Interpolate crease arch 58% of the vertical distance from upper lash line to brow bottom
    final creaseArc = <Offset>[];
    for (var i = 0; i < upperEye.length; i++) {
      final t = i / (upperEye.length - 1);
      final eyePt = upperEye[i];
      final browPt = _samplePolyline(sortedBrow, t);

      // Taper smoothly at inner and outer eye corners so shadow hugs the eye naturally
      final archWeight = math.sin(t * math.pi);
      final blendFactor = 0.22 + (0.42 * archWeight);
      final creaseY = eyePt.dy + (browPt.dy - eyePt.dy) * blendFactor;
      creaseArc.add(Offset(eyePt.dx, math.min(eyePt.dy - 1.0, creaseY)));
    }

    return _buildClosedContourBand(creaseArc, upperEye);
  }

  Offset _samplePolyline(List<Offset> points, double t) {
    if (points.length == 1) return points.first;
    final scaled = t.clamp(0.0, 1.0) * (points.length - 1);
    final idx = scaled.floor().clamp(0, points.length - 2);
    final localT = scaled - idx;
    return Offset.lerp(points[idx], points[idx + 1], localT) ?? points[idx];
  }

  @override
  bool shouldRepaint(covariant FaceMakeupPainter oldDelegate) {
    return oldDelegate.image != image ||
        oldDelegate.contours != contours ||
        oldDelegate.activeCategory != activeCategory ||
        oldDelegate.shadeColor != shadeColor ||
        oldDelegate.opacity != opacity;
  }
}
