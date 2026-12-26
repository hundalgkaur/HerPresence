import 'package:flutter/material.dart';

/// Inclusive skin depth spectrum (Section 1B: fair, light, light-medium,
/// medium, tan, deep) represented respectfully with zero hierarchy.
enum SkinShadeDepth {
  fair('Fair', 'Porcelain to Soft Ivory', Color(0xFFF3DEC9)),
  light('Light', 'Warm Cream to Soft Peach', Color(0xFFE8C4A2)),
  lightMedium('Light-Medium', 'Warm Sand to Golden Beige', Color(0xFFD9AB82)),
  medium('Medium', 'Golden Almond to Warm Honey', Color(0xFFC48E62)),
  tan('Tan', 'Sun-Warmed Caramel to Amber', Color(0xFFA26A43)),
  deep('Deep', 'Rich Bronze to Velvet Espresso', Color(0xFF6B3E26));

  const SkinShadeDepth(this.label, this.description, this.previewColor);

  final String label;
  final String description;
  final Color previewColor;

  static SkinShadeDepth? fromNameOrNull(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    if (raw == 'mediumDeep') return SkinShadeDepth.tan;
    if (raw == 'richDeep') return SkinShadeDepth.deep;
    for (final value in SkinShadeDepth.values) {
      if (value.name == raw) return value;
    }
    return null;
  }

  static SkinShadeDepth fromName(String? raw) =>
      fromNameOrNull(raw) ?? SkinShadeDepth.medium;
}

/// Cosmetic undertone categories (Section 1B: warm, cool, neutral, olive, unsure).
enum SkinUndertone {
  warm(
    'Warm',
    'Golden, peachy, or honey warmth beneath the surface.',
    'Cream, ivory, olive green, terracotta, chocolate brown, emerald, and warm gold metals harmonize effortlessly.',
  ),
  cool(
    'Cool',
    'Rosy, soft pink, or crisp blue-red coolness beneath the surface.',
    'Ivory, navy blue, lavender, pastel pink, burgundy, berry lips, silver, and pearl accents bring crisp balance.',
  ),
  neutral(
    'Neutral',
    'A balanced blend of both warm and cool characteristics.',
    'Versatile across cream, navy blue, burgundy, emerald green, mauve, rose pink, rose gold, gold, and silver.',
  ),
  olive(
    'Olive',
    'Subtle golden-green or muted earthy balance beneath the surface.',
    'Burgundy, olive green, cream, chocolate brown, emerald green, terracotta, antique gold, and soft rose gold shine naturally.',
  ),
  unsure(
    'Unsure',
    'Undertone not yet determined — exploring universally balanced shades.',
    'Balanced neutrals and jewel tones such as ivory, navy blue, burgundy, emerald green, rose pink, and soft pearl flatter broadly.',
  );

  const SkinUndertone(this.label, this.summary, this.stylingDirection);

  final String label;
  final String summary;
  final String stylingDirection;

  static SkinUndertone? fromNameOrNull(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final value in SkinUndertone.values) {
      if (value.name == raw) return value;
    }
    return null;
  }

  static SkinUndertone fromName(String? raw) =>
      fromNameOrNull(raw) ?? SkinUndertone.unsure;
}

/// Two explicit analysis modes presented in Personal Colour Analysis.
enum ColourAnalysisMethod {
  uploadPhotos('Upload Photographs'),
  manualSelection('Manual Selection');

  const ColourAnalysisMethod(this.label);

  final String label;
}

/// Three separate optional photo upload zones (Section 1A).
enum StudioPhotoZone {
  face(
    'Face Photograph',
    'Keep face clearly visible in natural daylight with no beauty filters.',
  ),
  hand(
    'Hand Photograph',
    'Keep the back of your hand and fingernails clearly visible in even daylight.',
  ),
  neck(
    'Neck & Upper-Body Photograph',
    'Keep neck, collarbones, and upper chest visible for clothing colour analysis.',
  );

  const StudioPhotoZone(this.label, this.helperText);

  final String label;
  final String helperText;

  static StudioPhotoZone fromName(String? raw) {
    for (final value in StudioPhotoZone.values) {
      if (value.name == raw) return value;
    }
    return StudioPhotoZone.face;
  }
}

/// Confidence level reported transparently for every photo-based estimation.
enum AnalysisConfidence {
  manual('Manual Selection'),
  moderate('Moderate Confidence · Daylight Estimated'),
  low('Low Confidence · Lighting Dependent'),
  unusable('Retake Suggested · Unclear Lighting');

  const AnalysisConfidence(this.label);

  final String label;

  static AnalysisConfidence fromName(String? raw) {
    for (final value in AnalysisConfidence.values) {
      if (value.name == raw) return value;
    }
    return AnalysisConfidence.low;
  }
}

/// Categories inside Virtual Colour Try-On Studio.
enum TryOnCategory {
  clothing('Clothing', 'Fabric Drape'),
  lipstick('Lipstick', 'Lip Shade'),
  blush('Blush', 'Cheek Flush'),
  eyeshadow('Eyeshadow', 'Eye Tint'),
  nailPolish('Nail Polish', 'Manicure'),
  jewellery('Jewellery', 'Metals & Pearls');

  const TryOnCategory(this.label, this.regionLabel);

  final String label;
  final String regionLabel;

  static TryOnCategory fromName(String? raw) {
    for (final value in TryOnCategory.values) {
      if (value.name == raw) return value;
    }
    return TryOnCategory.clothing;
  }
}

/// Routine categories inside Skincare Routine Builder.
enum SkincareRoutineType {
  morning('Morning Skincare'),
  evening('Evening Skincare'),
  handCare('Hand-Care Routine'),
  weekly('Weekly Self-Care');

  const SkincareRoutineType(this.label);

  final String label;

  static SkincareRoutineType fromName(String? raw) {
    for (final value in SkincareRoutineType.values) {
      if (value.name == raw) return value;
    }
    return SkincareRoutineType.morning;
  }
}

/// Selectable colour swatch for clothing, makeup, nail polish, or jewellery.
class StudioColourSwatch {
  const StudioColourSwatch({
    required this.id,
    required this.category,
    required this.name,
    required this.hexValue,
    required this.note,
    required this.recommendedUndertones,
    this.finish = 'Classic',
  });

  factory StudioColourSwatch.fromJson(Map<String, dynamic> json) {
    return StudioColourSwatch(
      id: json['id'] as String,
      category: TryOnCategory.fromName(json['category'] as String?),
      name: json['name'] as String,
      hexValue: (json['hexValue'] as num).toInt(),
      note: (json['note'] as String?) ?? '',
      recommendedUndertones: (json['recommendedUndertones'] as List<dynamic>?)
              ?.map((u) => SkinUndertone.fromName(u as String?))
              .toList() ??
          const [],
      finish: (json['finish'] as String?) ?? 'Classic',
    );
  }

  final String id;
  final TryOnCategory category;
  final String name;
  final int hexValue;
  final String note;
  final List<SkinUndertone> recommendedUndertones;
  final String finish;

  Color get color => Color(hexValue);

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category.name,
        'name': name,
        'hexValue': hexValue,
        'note': note,
        'recommendedUndertones':
            recommendedUndertones.map((u) => u.name).toList(),
        'finish': finish,
      };
}

/// Independent regional analysis for Face, Hand, or Neck & Upper-Body.
/// Never assumes all three body regions share identical skin depth or undertone.
class RegionalSkinAnalysis {
  const RegionalSkinAnalysis({
    required this.zone,
    required this.provided,
    required this.confidence,
    this.estimatedDepth,
    this.estimatedUndertone,
    this.sampledHexColor,
    required this.characteristics,
    required this.guidanceNote,
    this.qualityWarning,
  });

  factory RegionalSkinAnalysis.fromJson(Map<String, dynamic> json) {
    return RegionalSkinAnalysis(
      zone: StudioPhotoZone.fromName(json['zone'] as String?),
      provided: (json['provided'] as bool?) ?? false,
      confidence: AnalysisConfidence.fromName(json['confidence'] as String?),
      estimatedDepth:
          SkinShadeDepth.fromNameOrNull(json['estimatedDepth'] as String?),
      estimatedUndertone:
          SkinUndertone.fromNameOrNull(json['estimatedUndertone'] as String?),
      sampledHexColor: (json['sampledHexColor'] as num?)?.toInt(),
      characteristics: (json['characteristics'] as String?) ?? '',
      guidanceNote: (json['guidanceNote'] as String?) ?? '',
      qualityWarning: json['qualityWarning'] as String?,
    );
  }

  final StudioPhotoZone zone;
  final bool provided;
  final AnalysisConfidence confidence;
  final SkinShadeDepth? estimatedDepth;
  final SkinUndertone? estimatedUndertone;
  final int? sampledHexColor;
  final String characteristics;
  final String guidanceNote;
  final String? qualityWarning;

  Color? get sampledColor =>
      sampledHexColor != null ? Color(sampledHexColor!) : null;

  bool get needsBetterPhoto =>
      qualityWarning != null && qualityWarning!.trim().isNotEmpty;

  Map<String, dynamic> toJson() => {
        'zone': zone.name,
        'provided': provided,
        'confidence': confidence.name,
        'estimatedDepth': estimatedDepth?.name,
        'estimatedUndertone': estimatedUndertone?.name,
        'sampledHexColor': sampledHexColor,
        'characteristics': characteristics,
        'guidanceNote': guidanceNote,
        'qualityWarning': qualityWarning,
      };
}

/// Complete approximate personal colour analysis result supporting independent
/// Face, Hand, and Neck analyses plus honest confidence & non-diagnostic disclosures.
class SkinAnalysisResult {
  const SkinAnalysisResult({
    required this.approximateShade,
    required this.undertone,
    required this.confidence,
    required this.seasonStyleFamily,
    required this.foundationGuidance,
    required this.paletteSummary,
    required this.complimentComplexionNarrative,
    required this.faceNeckRelationship,
    required this.regionalAnalyses,
    required this.usedUploadedPhoto,
    required this.analyzedAtIso,
  });

  factory SkinAnalysisResult.fromJson(Map<String, dynamic> json) {
    return SkinAnalysisResult(
      approximateShade:
          SkinShadeDepth.fromName(json['approximateShade'] as String?),
      undertone: SkinUndertone.fromName(json['undertone'] as String?),
      confidence: AnalysisConfidence.fromName(json['confidence'] as String?),
      seasonStyleFamily: (json['seasonStyleFamily'] as String?) ?? '',
      foundationGuidance: (json['foundationGuidance'] as String?) ?? '',
      paletteSummary: (json['paletteSummary'] as String?) ?? '',
      complimentComplexionNarrative:
          (json['complimentComplexionNarrative'] as String?) ?? '',
      faceNeckRelationship: (json['faceNeckRelationship'] as String?) ?? '',
      regionalAnalyses: (json['regionalAnalyses'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(RegionalSkinAnalysis.fromJson)
              .toList() ??
          const [],
      usedUploadedPhoto: (json['usedUploadedPhoto'] as bool?) ?? false,
      analyzedAtIso: (json['analyzedAtIso'] as String?) ?? '',
    );
  }

  final SkinShadeDepth approximateShade;
  final SkinUndertone undertone;
  final AnalysisConfidence confidence;
  final String seasonStyleFamily;
  final String foundationGuidance;
  final String paletteSummary;
  final String complimentComplexionNarrative;
  final String faceNeckRelationship;
  final List<RegionalSkinAnalysis> regionalAnalyses;
  final bool usedUploadedPhoto;
  final String analyzedAtIso;

  RegionalSkinAnalysis? analysisForZone(StudioPhotoZone zone) {
    for (final item in regionalAnalyses) {
      if (item.zone == zone) return item;
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
        'approximateShade': approximateShade.name,
        'undertone': undertone.name,
        'confidence': confidence.name,
        'seasonStyleFamily': seasonStyleFamily,
        'foundationGuidance': foundationGuidance,
        'paletteSummary': paletteSummary,
        'complimentComplexionNarrative': complimentComplexionNarrative,
        'faceNeckRelationship': faceNeckRelationship,
        'regionalAnalyses': regionalAnalyses.map((r) => r.toJson()).toList(),
        'usedUploadedPhoto': usedUploadedPhoto,
        'analyzedAtIso': analyzedAtIso,
      };
}

/// User-saved curated colour combination for the Personal Colour Lookbook.
class SavedColourCombination {
  const SavedColourCombination({
    required this.id,
    required this.title,
    required this.clothingSwatchId,
    required this.lipstickSwatchId,
    required this.nailSwatchId,
    required this.jewellerySwatchId,
    required this.createdAtIso,
  });

  factory SavedColourCombination.fromJson(Map<String, dynamic> json) {
    return SavedColourCombination(
      id: json['id'] as String,
      title: json['title'] as String,
      clothingSwatchId: json['clothingSwatchId'] as String,
      lipstickSwatchId: json['lipstickSwatchId'] as String,
      nailSwatchId: json['nailSwatchId'] as String,
      jewellerySwatchId: json['jewellerySwatchId'] as String,
      createdAtIso: (json['createdAtIso'] as String?) ?? '',
    );
  }

  final String id;
  final String title;
  final String clothingSwatchId;
  final String lipstickSwatchId;
  final String nailSwatchId;
  final String jewellerySwatchId;
  final String createdAtIso;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'clothingSwatchId': clothingSwatchId,
        'lipstickSwatchId': lipstickSwatchId,
        'nailSwatchId': nailSwatchId,
        'jewellerySwatchId': jewellerySwatchId,
        'createdAtIso': createdAtIso,
      };
}

/// Educational skincare article (strictly non-diagnostic and evidence-conscious).
class SkincareEducationTopic {
  const SkincareEducationTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.overview,
    required this.keyPoints,
    required this.gentleHabits,
    required this.avoidList,
    required this.whenToConsultProfessional,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String overview;
  final List<String> keyPoints;
  final List<String> gentleHabits;
  final List<String> avoidList;
  final String whenToConsultProfessional;
}

/// Single step in a skincare or self-care routine checklist.
class SkincareRoutineStep {
  const SkincareRoutineStep({
    required this.id,
    required this.routineType,
    required this.title,
    required this.detail,
    this.isCustom = false,
  });

  factory SkincareRoutineStep.fromJson(Map<String, dynamic> json) {
    return SkincareRoutineStep(
      id: json['id'] as String,
      routineType: SkincareRoutineType.fromName(json['routineType'] as String?),
      title: json['title'] as String,
      detail: (json['detail'] as String?) ?? '',
      isCustom: (json['isCustom'] as bool?) ?? false,
    );
  }

  final String id;
  final SkincareRoutineType routineType;
  final String title;
  final String detail;
  final bool isCustom;

  Map<String, dynamic> toJson() => {
        'id': id,
        'routineType': routineType.name,
        'title': title,
        'detail': detail,
        'isCustom': isCustom,
      };
}

/// Persisted local state for Skin & Colour Studio.
/// Photos are NOT persisted to disk unless [persistUploadedPhotos] is explicitly enabled.
class SkinStudioPersistedState {
  const SkinStudioPersistedState({
    this.photoConsentGranted = false,
    this.persistUploadedPhotos = false,
    this.photoPaths = const {},
    this.manualShade,
    this.manualUndertone,
    this.analysisResult,
    this.savedSwatchIds = const {},
    this.savedCombinations = const [],
    this.completedRoutineStepIds = const {},
    this.customRoutineSteps = const [],
  });

  factory SkinStudioPersistedState.fromJson(Map<String, dynamic> json) {
    final persistPhotos = (json['persistUploadedPhotos'] as bool?) ?? false;
    final rawPhotos = json['photoPaths'];
    final mappedPhotos = <StudioPhotoZone, String>{};
    if (persistPhotos && rawPhotos is Map<String, dynamic>) {
      for (final entry in rawPhotos.entries) {
        if (entry.value is String && (entry.value as String).isNotEmpty) {
          mappedPhotos[StudioPhotoZone.fromName(entry.key)] =
              entry.value as String;
        }
      }
    }

    final rawAnalysis = json['analysisResult'];
    return SkinStudioPersistedState(
      photoConsentGranted: (json['photoConsentGranted'] as bool?) ?? false,
      persistUploadedPhotos: persistPhotos,
      photoPaths: mappedPhotos,
      manualShade:
          SkinShadeDepth.fromNameOrNull(json['manualShade'] as String?),
      manualUndertone:
          SkinUndertone.fromNameOrNull(json['manualUndertone'] as String?),
      analysisResult: rawAnalysis is Map<String, dynamic>
          ? SkinAnalysisResult.fromJson(rawAnalysis)
          : null,
      savedSwatchIds: (json['savedSwatchIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toSet() ??
          const {},
      savedCombinations: (json['savedCombinations'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(SavedColourCombination.fromJson)
              .toList() ??
          const [],
      completedRoutineStepIds:
          (json['completedRoutineStepIds'] as List<dynamic>?)
                  ?.map((e) => e.toString())
                  .toSet() ??
              const {},
      customRoutineSteps: (json['customRoutineSteps'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(SkincareRoutineStep.fromJson)
              .toList() ??
          const [],
    );
  }

  final bool photoConsentGranted;
  final bool persistUploadedPhotos;
  final Map<StudioPhotoZone, String> photoPaths;
  final SkinShadeDepth? manualShade;
  final SkinUndertone? manualUndertone;
  final SkinAnalysisResult? analysisResult;
  final Set<String> savedSwatchIds;
  final List<SavedColourCombination> savedCombinations;
  final Set<String> completedRoutineStepIds;
  final List<SkincareRoutineStep> customRoutineSteps;

  Map<String, dynamic> toJson() => {
        'photoConsentGranted': photoConsentGranted,
        'persistUploadedPhotos': persistUploadedPhotos,
        // Privacy rule (Section 11): only persist photo paths if explicitly opted in.
        'photoPaths': persistUploadedPhotos
            ? {
                for (final entry in photoPaths.entries)
                  entry.key.name: entry.value,
              }
            : const <String, String>{},
        'manualShade': manualShade?.name,
        'manualUndertone': manualUndertone?.name,
        'analysisResult': analysisResult?.toJson(),
        'savedSwatchIds': savedSwatchIds.toList(),
        'savedCombinations': savedCombinations.map((c) => c.toJson()).toList(),
        'completedRoutineStepIds': completedRoutineStepIds.toList(),
        'customRoutineSteps':
            customRoutineSteps.map((s) => s.toJson()).toList(),
      };

  SkinStudioPersistedState copyWith({
    bool? photoConsentGranted,
    bool? persistUploadedPhotos,
    Map<StudioPhotoZone, String>? photoPaths,
    SkinShadeDepth? manualShade,
    bool clearManualShade = false,
    SkinUndertone? manualUndertone,
    bool clearManualUndertone = false,
    SkinAnalysisResult? analysisResult,
    bool clearAnalysisResult = false,
    Set<String>? savedSwatchIds,
    List<SavedColourCombination>? savedCombinations,
    Set<String>? completedRoutineStepIds,
    List<SkincareRoutineStep>? customRoutineSteps,
  }) {
    return SkinStudioPersistedState(
      photoConsentGranted: photoConsentGranted ?? this.photoConsentGranted,
      persistUploadedPhotos:
          persistUploadedPhotos ?? this.persistUploadedPhotos,
      photoPaths: photoPaths ?? this.photoPaths,
      manualShade: clearManualShade ? null : (manualShade ?? this.manualShade),
      manualUndertone: clearManualUndertone
          ? null
          : (manualUndertone ?? this.manualUndertone),
      analysisResult: clearAnalysisResult
          ? null
          : (analysisResult ?? this.analysisResult),
      savedSwatchIds: savedSwatchIds ?? this.savedSwatchIds,
      savedCombinations: savedCombinations ?? this.savedCombinations,
      completedRoutineStepIds:
          completedRoutineStepIds ?? this.completedRoutineStepIds,
      customRoutineSteps: customRoutineSteps ?? this.customRoutineSteps,
    );
  }
}
