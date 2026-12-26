import 'package:flutter/material.dart';

/// Approximate skin shade depth tiers representing the full human spectrum
/// respectfully and without hierarchy.
enum SkinShadeDepth {
  fair('Fair', 'Luminous Porcelain to Ivory', Color(0xFFF3DEC9)),
  light('Light', 'Soft Cream to Light Peach', Color(0xFFE8C4A2)),
  lightMedium('Light-Medium', 'Warm Sand to Golden Beige', Color(0xFFD9AB82)),
  medium('Medium', 'Honey Tan to Golden Almond', Color(0xFFC48E62)),
  mediumDeep('Medium-Deep', 'Caramel to Warm Chestnut', Color(0xFFA26A43)),
  deep('Deep', 'Rich Bronze to Mahogany', Color(0xFF7B4A2D)),
  richDeep('Rich Deep', 'Velvet Espresso to Ebony', Color(0xFF54301D));

  const SkinShadeDepth(this.label, this.description, this.previewColor);

  final String label;
  final String description;
  final Color previewColor;

  static SkinShadeDepth fromName(String? raw) {
    for (final value in SkinShadeDepth.values) {
      if (value.name == raw) return value;
    }
    return SkinShadeDepth.medium;
  }
}

/// Cosmetic skin undertone categories.
enum SkinUndertone {
  warm(
    'Warm',
    'Golden, peachy, or honey warmth beneath the surface.',
    'Earthy neutrals, olive, camel, terracotta, emerald, burgundy, and warm gold metals feel effortless.',
  ),
  cool(
    'Cool',
    'Rosy, pink, or soft blue-red coolness beneath the surface.',
    'Crisp ivory, navy, berry, rose pink, plum, emerald, silver, and luminous pearl accents bring crisp balance.',
  ),
  neutral(
    'Neutral',
    'A balanced blend of both warm and cool notes.',
    'Versatile across soft beige, black, navy, dusty rose, chocolate brown, rose gold, gold, and silver.',
  ),
  olive(
    'Olive',
    'Subtle golden-green or muted earthy balance beneath the surface.',
    'Rich burgundy, emerald, chocolate brown, cream, navy, antique gold, and soft rose gold look especially harmonious.',
  );

  const SkinUndertone(this.label, this.summary, this.stylingDirection);

  final String label;
  final String summary;
  final String stylingDirection;

  static SkinUndertone fromName(String? raw) {
    for (final value in SkinUndertone.values) {
      if (value.name == raw) return value;
    }
    return SkinUndertone.neutral;
  }
}

/// Optional photo capture zones for Skin Tone Scanner.
enum StudioPhotoZone {
  face(
    'Face Photograph',
    'Optional primary portrait in natural indirect daylight.',
  ),
  neck(
    'Neck Area (Optional)',
    'Helpful for checking foundation harmony between face and neck.',
  ),
  hand(
    'Back of Hand (Optional)',
    'Helpful for nail polish & jewellery previews and comparing sun exposure.',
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

/// A selectable colour swatch for clothing, makeup, nail polish, or jewellery.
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

/// Comparison insight across optional face, neck, and hand photos.
class ZoneShadeComparison {
  const ZoneShadeComparison({
    required this.zone,
    required this.captured,
    required this.approximateTone,
    required this.observation,
  });

  factory ZoneShadeComparison.fromJson(Map<String, dynamic> json) {
    return ZoneShadeComparison(
      zone: StudioPhotoZone.fromName(json['zone'] as String?),
      captured: (json['captured'] as bool?) ?? false,
      approximateTone: (json['approximateTone'] as String?) ?? 'Not provided',
      observation: (json['observation'] as String?) ?? '',
    );
  }

  final StudioPhotoZone zone;
  final bool captured;
  final String approximateTone;
  final String observation;

  Map<String, dynamic> toJson() => {
        'zone': zone.name,
        'captured': captured,
        'approximateTone': approximateTone,
        'observation': observation,
      };
}

/// Complete approximate personal colour analysis result.
/// Explicitly non-diagnostic and designed to match future REST API payloads.
class SkinAnalysisResult {
  const SkinAnalysisResult({
    required this.approximateShade,
    required this.undertone,
    required this.seasonStyleFamily,
    required this.foundationGuidance,
    required this.paletteSummary,
    required this.zoneComparisons,
    required this.usedUploadedPhoto,
    required this.analyzedAtIso,
  });

  factory SkinAnalysisResult.fromJson(Map<String, dynamic> json) {
    return SkinAnalysisResult(
      approximateShade:
          SkinShadeDepth.fromName(json['approximateShade'] as String?),
      undertone: SkinUndertone.fromName(json['undertone'] as String?),
      seasonStyleFamily: (json['seasonStyleFamily'] as String?) ?? '',
      foundationGuidance: (json['foundationGuidance'] as String?) ?? '',
      paletteSummary: (json['paletteSummary'] as String?) ?? '',
      zoneComparisons: (json['zoneComparisons'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .map(ZoneShadeComparison.fromJson)
              .toList() ??
          const [],
      usedUploadedPhoto: (json['usedUploadedPhoto'] as bool?) ?? false,
      analyzedAtIso: (json['analyzedAtIso'] as String?) ?? '',
    );
  }

  final SkinShadeDepth approximateShade;
  final SkinUndertone undertone;
  final String seasonStyleFamily;
  final String foundationGuidance;
  final String paletteSummary;
  final List<ZoneShadeComparison> zoneComparisons;
  final bool usedUploadedPhoto;
  final String analyzedAtIso;

  Map<String, dynamic> toJson() => {
        'approximateShade': approximateShade.name,
        'undertone': undertone.name,
        'seasonStyleFamily': seasonStyleFamily,
        'foundationGuidance': foundationGuidance,
        'paletteSummary': paletteSummary,
        'zoneComparisons': zoneComparisons.map((z) => z.toJson()).toList(),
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
class SkinStudioPersistedState {
  const SkinStudioPersistedState({
    this.photoConsentGranted = false,
    this.photoPaths = const {},
    this.analysisResult,
    this.savedSwatchIds = const {},
    this.savedCombinations = const [],
    this.completedRoutineStepIds = const {},
    this.customRoutineSteps = const [],
  });

  factory SkinStudioPersistedState.fromJson(Map<String, dynamic> json) {
    final rawPhotos = json['photoPaths'];
    final mappedPhotos = <StudioPhotoZone, String>{};
    if (rawPhotos is Map<String, dynamic>) {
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
      photoPaths: mappedPhotos,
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
  final Map<StudioPhotoZone, String> photoPaths;
  final SkinAnalysisResult? analysisResult;
  final Set<String> savedSwatchIds;
  final List<SavedColourCombination> savedCombinations;
  final Set<String> completedRoutineStepIds;
  final List<SkincareRoutineStep> customRoutineSteps;

  Map<String, dynamic> toJson() => {
        'photoConsentGranted': photoConsentGranted,
        'photoPaths': {
          for (final entry in photoPaths.entries) entry.key.name: entry.value,
        },
        'analysisResult': analysisResult?.toJson(),
        'savedSwatchIds': savedSwatchIds.toList(),
        'savedCombinations': savedCombinations.map((c) => c.toJson()).toList(),
        'completedRoutineStepIds': completedRoutineStepIds.toList(),
        'customRoutineSteps':
            customRoutineSteps.map((s) => s.toJson()).toList(),
      };

  SkinStudioPersistedState copyWith({
    bool? photoConsentGranted,
    Map<StudioPhotoZone, String>? photoPaths,
    SkinAnalysisResult? analysisResult,
    bool clearAnalysisResult = false,
    Set<String>? savedSwatchIds,
    List<SavedColourCombination>? savedCombinations,
    Set<String>? completedRoutineStepIds,
    List<SkincareRoutineStep>? customRoutineSteps,
  }) {
    return SkinStudioPersistedState(
      photoConsentGranted: photoConsentGranted ?? this.photoConsentGranted,
      photoPaths: photoPaths ?? this.photoPaths,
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
