import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

/// Immutable anatomical facial contour coordinates detected on an image.
/// All points are in the oriented image's pixel coordinate system
/// (`0..imageSize.width`, `0..imageSize.height`).
class DetectedFaceContours {
  const DetectedFaceContours({
    required this.imageSize,
    required this.upperLipTop,
    required this.upperLipBottom,
    required this.lowerLipTop,
    required this.lowerLipBottom,
    required this.leftEye,
    required this.rightEye,
    required this.leftEyebrowBottom,
    required this.rightEyebrowBottom,
    required this.leftCheekCenter,
    required this.rightCheekCenter,
    required this.faceWidth,
    required this.faceHeight,
  });

  final ui.Size imageSize;
  final List<ui.Offset> upperLipTop;
  final List<ui.Offset> upperLipBottom;
  final List<ui.Offset> lowerLipTop;
  final List<ui.Offset> lowerLipBottom;
  final List<ui.Offset> leftEye;
  final List<ui.Offset> rightEye;
  final List<ui.Offset> leftEyebrowBottom;
  final List<ui.Offset> rightEyebrowBottom;
  final ui.Offset? leftCheekCenter;
  final ui.Offset? rightCheekCenter;
  final double faceWidth;
  final double faceHeight;

  bool get hasLipContours =>
      upperLipTop.length >= 3 &&
      upperLipBottom.length >= 3 &&
      lowerLipTop.length >= 3 &&
      lowerLipBottom.length >= 3;

  bool get hasEyelidContours =>
      leftEye.length >= 6 &&
      rightEye.length >= 6 &&
      leftEyebrowBottom.length >= 3 &&
      rightEyebrowBottom.length >= 3;

  bool get hasCheekAnchors =>
      leftCheekCenter != null && rightCheekCenter != null && faceWidth > 20;
}

/// Result of attempting real on-device ML face contour detection on a local photo.
class FaceDetectionResult {
  const FaceDetectionResult({
    required this.status,
    this.image,
    this.contours,
    this.message,
  });

  final FaceDetectionStatus status;
  final ui.Image? image;
  final DetectedFaceContours? contours;
  final String? message;

  bool get hasLiveContours =>
      status == FaceDetectionStatus.detected &&
      image != null &&
      contours != null;
}

enum FaceDetectionStatus {
  idle,
  noPhoto,
  processing,
  detected,
  noFaceFound,
  error,
}

/// Modular abstraction for face landmark/contour detection so ML Kit can be
/// swapped or upgraded with a future backend/AR SDK without modifying UI widgets.
abstract interface class FaceTryOnEngine {
  Future<FaceDetectionResult> analyzeFacePhoto(String filePath);
  Future<void> dispose();
}

/// On-device Google ML Kit Face Contour engine.
/// Extracts exact upper/lower lip contours, eye & eyebrow contours, and cheek
/// anchors strictly in oriented image-pixel coordinates — never hardcoded screen offsets.
class MlKitFaceTryOnEngine implements FaceTryOnEngine {
  MlKitFaceTryOnEngine()
      : _detector = FaceDetector(
          options: FaceDetectorOptions(
            performanceMode: FaceDetectorMode.accurate,
            enableContours: true,
            enableLandmarks: true,
            minFaceSize: 0.15,
          ),
        );

  final FaceDetector _detector;

  @override
  Future<FaceDetectionResult> analyzeFacePhoto(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        return const FaceDetectionResult(
          status: FaceDetectionStatus.noPhoto,
          message: 'No face photograph found on device.',
        );
      }

      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final decodedImage = frame.image;
      final imageSize = ui.Size(
        decodedImage.width.toDouble(),
        decodedImage.height.toDouble(),
      );

      final inputImage = InputImage.fromFilePath(filePath);
      final faces = await _detector.processImage(inputImage);
      if (faces.isEmpty) {
        return FaceDetectionResult(
          status: FaceDetectionStatus.noFaceFound,
          image: decodedImage,
          message:
              'No clear front-facing face was detected in this photo. Showing a studio sample preview instead of misplaced overlays.',
        );
      }

      // Select the largest prominent face in the frame
      faces.sort(
        (a, b) => (b.boundingBox.width * b.boundingBox.height)
            .compareTo(a.boundingBox.width * a.boundingBox.height),
      );
      final face = faces.first;

      List<ui.Offset> mapPoints(FaceContourType type) {
        final contour = face.contours[type];
        if (contour == null || contour.points.isEmpty) return const [];
        return contour.points
            .map((p) => ui.Offset(p.x.toDouble(), p.y.toDouble()))
            .toList();
      }

      final upperLipTop = mapPoints(FaceContourType.upperLipTop);
      final upperLipBottom = mapPoints(FaceContourType.upperLipBottom);
      final lowerLipTop = mapPoints(FaceContourType.lowerLipTop);
      final lowerLipBottom = mapPoints(FaceContourType.lowerLipBottom);
      final leftEye = mapPoints(FaceContourType.leftEye);
      final rightEye = mapPoints(FaceContourType.rightEye);
      final leftEyebrowBottom = mapPoints(FaceContourType.leftEyebrowBottom);
      final rightEyebrowBottom = mapPoints(FaceContourType.rightEyebrowBottom);

      // Compute anatomically grounded cheek anchors using ML Kit cheek contours
      // and landmarks (strictly outside the nose and below the lower eye margin).
      ui.Offset? cheekCenter(
        FaceContourType contourType,
        FaceLandmarkType landmarkType,
      ) {
        final pts = mapPoints(contourType);
        if (pts.isNotEmpty) {
          final avgX = pts.fold<double>(0, (s, p) => s + p.dx) / pts.length;
          final avgY = pts.fold<double>(0, (s, p) => s + p.dy) / pts.length;
          return ui.Offset(avgX, avgY);
        }
        final lm = face.landmarks[landmarkType];
        if (lm != null) {
          return ui.Offset(lm.position.x.toDouble(), lm.position.y.toDouble());
        }
        return null;
      }

      final leftCheek = cheekCenter(
        FaceContourType.leftCheek,
        FaceLandmarkType.leftCheek,
      );
      final rightCheek = cheekCenter(
        FaceContourType.rightCheek,
        FaceLandmarkType.rightCheek,
      );

      // Coordinate sanity validation: ensure contours lie cleanly inside decoded image bounds.
      final samplePoints = <ui.Offset>[
        ...upperLipTop,
        ...lowerLipBottom,
        ...leftEye,
        ...rightEye,
      ];
      final outOfBounds = samplePoints.any(
        (p) =>
            p.dx < -10 ||
            p.dy < -10 ||
            p.dx > imageSize.width + 10 ||
            p.dy > imageSize.height + 10,
      );
      if (samplePoints.isEmpty || outOfBounds) {
        return FaceDetectionResult(
          status: FaceDetectionStatus.noFaceFound,
          image: decodedImage,
          message:
              'Facial contours could not be aligned accurately on this photo. Showing a studio preview instead.',
        );
      }

      final contours = DetectedFaceContours(
        imageSize: imageSize,
        upperLipTop: upperLipTop,
        upperLipBottom: upperLipBottom,
        lowerLipTop: lowerLipTop,
        lowerLipBottom: lowerLipBottom,
        leftEye: leftEye,
        rightEye: rightEye,
        leftEyebrowBottom: leftEyebrowBottom,
        rightEyebrowBottom: rightEyebrowBottom,
        leftCheekCenter: leftCheek,
        rightCheekCenter: rightCheek,
        faceWidth: max(1, face.boundingBox.width),
        faceHeight: max(1, face.boundingBox.height),
      );

      return FaceDetectionResult(
        status: FaceDetectionStatus.detected,
        image: decodedImage,
        contours: contours,
      );
    } catch (error) {
      debugPrint('MlKitFaceTryOnEngine error: $error');
      return const FaceDetectionResult(
        status: FaceDetectionStatus.error,
        message:
            'On-device face detection is unavailable on this platform. Showing studio colour preview.',
      );
    }
  }

  @override
  Future<void> dispose() async {
    await _detector.close();
  }
}
