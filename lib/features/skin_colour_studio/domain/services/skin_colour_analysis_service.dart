import '../entities/skin_colour_entities.dart';

/// Pure domain service turning either regional photo analyses OR manual
/// skin-tone selections into an inclusive, non-diagnostic Personal Colour Profile.
///
/// IMPORTANT PRINCIPLES:
/// - Never fabricates a skin tone when neither photos nor manual selection exist.
/// - Never assumes face, hand, and neck share identical tones.
/// - Recommends clothing, lipstick, nail, and jewellery colours to complement
///   the user's natural complexion — never lightening or altering skin.
class SkinColourAnalysisService {
  const SkinColourAnalysisService();

  static const String daylightGuidance =
      'Use natural daylight where possible, avoid beauty filters or coloured lighting, and keep your face, hands/nails, or neck & upper chest clearly visible.';

  static const String singlePhotoDisclaimer =
      'Ordinary photographs vary with lighting and camera sensors and cannot provide an exact or medical skin measurement. All colour palettes are optional suggestions, not rules.';

  static const String ethicalPrinciplesNote =
      'We recommend clothing and makeup colours that harmonize with your natural complexion — never changing, whitening, or filtering your actual skin.';

  static const String privacyNotice =
      'Photographs are personal data. They are processed locally on your device, never uploaded externally without consent, not permanently saved unless you opt in, and removable anytime.';

  /// Builds a Personal Colour Profile from independent regional photo analyses
  /// (Face, Hand, Neck) and/or manual user selections.
  SkinAnalysisResult buildFromRegionalAndManual({
    required List<RegionalSkinAnalysis> regionalAnalyses,
    SkinShadeDepth? manualShade,
    SkinUndertone? manualUndertone,
  }) {
    RegionalSkinAnalysis? findZone(StudioPhotoZone zone) {
      for (final r in regionalAnalyses) {
        if (r.zone == zone) return r;
      }
      return null;
    }

    final face = findZone(StudioPhotoZone.face);
    final hand = findZone(StudioPhotoZone.hand);
    final neck = findZone(StudioPhotoZone.neck);

    final usableRegions = regionalAnalyses
        .where(
          (r) =>
              r.provided &&
              r.estimatedDepth != null &&
              r.estimatedUndertone != null &&
              r.confidence != AnalysisConfidence.unusable,
        )
        .toList();

    final usedPhoto = usableRegions.isNotEmpty;

    // Prioritize Face -> Neck -> Hand -> Manual for primary overall reference
    final primaryRegion = (face != null && face.estimatedDepth != null)
        ? face
        : (neck != null && neck.estimatedDepth != null)
            ? neck
            : (hand != null && hand.estimatedDepth != null ? hand : null);

    final overallDepth =
        primaryRegion?.estimatedDepth ?? manualShade ?? SkinShadeDepth.medium;
    final overallUndertone = primaryRegion?.estimatedUndertone ??
        manualUndertone ??
        SkinUndertone.unsure;

    final overallConfidence = usedPhoto
        ? (usableRegions.any((r) => r.confidence == AnalysisConfidence.moderate)
            ? AnalysisConfidence.moderate
            : AnalysisConfidence.low)
        : AnalysisConfidence.manual;

    final faceNeckRelation = _describeFaceNeckRelationship(face, neck);

    return SkinAnalysisResult(
      approximateShade: overallDepth,
      undertone: overallUndertone,
      confidence: overallConfidence,
      seasonStyleFamily: _seasonStyleFamily(overallDepth, overallUndertone),
      foundationGuidance: _buildFoundationGuidance(
        overallDepth,
        overallUndertone,
      ),
      paletteSummary: _buildPaletteSummary(overallDepth, overallUndertone),
      complimentComplexionNarrative: _buildComplementNarrative(
        overallDepth,
        overallUndertone,
      ),
      faceNeckRelationship: faceNeckRelation,
      regionalAnalyses: regionalAnalyses,
      usedUploadedPhoto: usedPhoto,
      analyzedAtIso: DateTime.now().toIso8601String(),
    );
  }

  /// Convenience wrapper for pure manual skin tone selection (no photos uploaded).
  SkinAnalysisResult buildManualAnalysis({
    required SkinShadeDepth selectedShade,
    required SkinUndertone selectedUndertone,
  }) {
    final manualRegions = [
      RegionalSkinAnalysis(
        zone: StudioPhotoZone.face,
        provided: false,
        confidence: AnalysisConfidence.manual,
        estimatedDepth: selectedShade,
        estimatedUndertone: selectedUndertone,
        characteristics:
            'Manual selection: ${selectedShade.label} depth · ${selectedUndertone.label} undertone.',
        guidanceNote:
            'Upload a daylight face photo anytime for pixel-based regional estimation and live lipstick try-on.',
      ),
      const RegionalSkinAnalysis(
        zone: StudioPhotoZone.hand,
        provided: false,
        confidence: AnalysisConfidence.manual,
        characteristics: 'Not provided',
        guidanceNote:
            'Optional — upload a hand photo anytime for independent hand skin analysis.',
      ),
      const RegionalSkinAnalysis(
        zone: StudioPhotoZone.neck,
        provided: false,
        confidence: AnalysisConfidence.manual,
        characteristics: 'Not provided',
        guidanceNote:
            'Optional — upload a neck & upper-body photo anytime for clothing colour comparison.',
      ),
    ];

    return buildFromRegionalAndManual(
      regionalAnalyses: manualRegions,
      manualShade: selectedShade,
      manualUndertone: selectedUndertone,
    );
  }

  /// Filters swatches harmonizing with [undertone] while keeping all options open.
  List<StudioColourSwatch> recommendedSwatchesFor({
    required List<StudioColourSwatch> catalog,
    required TryOnCategory category,
    required SkinUndertone undertone,
  }) {
    final inCategory =
        catalog.where((item) => item.category == category).toList();
    if (undertone == SkinUndertone.unsure) {
      return inCategory;
    }
    final matched = inCategory
        .where((item) => item.recommendedUndertones.contains(undertone))
        .toList();
    return matched.isNotEmpty ? matched : inCategory;
  }

  String _describeFaceNeckRelationship(
    RegionalSkinAnalysis? face,
    RegionalSkinAnalysis? neck,
  ) {
    final hasFace = face != null && face.provided && face.estimatedDepth != null;
    final hasNeck = neck != null && neck.provided && neck.estimatedDepth != null;

    if (hasFace && hasNeck) {
      final faceIdx = face.estimatedDepth!.index;
      final neckIdx = neck.estimatedDepth!.index;
      if (faceIdx == neckIdx &&
          face.estimatedUndertone == neck.estimatedUndertone) {
        return 'Your face and neck photos show a very close tonal depth (${face.estimatedDepth!.label}) and similar undertone — clothing colours near the collarbone will frame your face seamlessly.';
      }
      if (neckIdx < faceIdx) {
        return 'Your neck appears slightly lighter than your face (very common from daily outdoor light). Choose necklines and foundation tones that bridge both smoothly.';
      }
      if (neckIdx > faceIdx) {
        return 'Your neck carries slightly deeper warmth than your cheek area. Rich, grounded neckline colours harmonize both regions effortlessly.';
      }
      return 'Your face (${face.estimatedUndertone?.label ?? ''}) and neck (${neck.estimatedUndertone?.label ?? ''}) show subtle undertone variation — balanced neutrals and jewel tones flatter both together.';
    }
    if (hasNeck) {
      return 'Neck & upper-body photo analysed (${neck.estimatedDepth!.label}, ${neck.estimatedUndertone?.label ?? 'neutral'}). Add a face photo anytime to compare face-to-neck balance.';
    }
    if (hasFace) {
      return 'Face photo analysed (${face.estimatedDepth!.label}). Add an optional neck & upper-body photo anytime to compare face-to-neck harmony.';
    }
    return 'Upload both a face photo and a neck & upper-body photo to compare face-to-neck tonal harmony.';
  }

  String _seasonStyleFamily(SkinShadeDepth shade, SkinUndertone undertone) {
    final isDeeper =
        shade == SkinShadeDepth.tan || shade == SkinShadeDepth.deep;
    return switch (undertone) {
      SkinUndertone.warm =>
        isDeeper ? 'Rich Warm Autumn' : 'Soft Golden Autumn',
      SkinUndertone.cool =>
        isDeeper ? 'Luminous Deep Winter' : 'Editorial Soft Summer',
      SkinUndertone.neutral =>
        isDeeper ? 'Velvet Neutral Classic' : 'Timeless Soft Neutral',
      SkinUndertone.olive =>
        isDeeper ? 'Deep Earthy Olive' : 'Warm Muted Olive',
      SkinUndertone.unsure => 'Balanced Universal Palette',
    };
  }

  String _buildFoundationGuidance(
    SkinShadeDepth shade,
    SkinUndertone undertone,
  ) {
    final cue = switch (undertone) {
      SkinUndertone.warm => 'golden or warm-peach base (avoid ashy grey casts)',
      SkinUndertone.cool => 'soft rosy or cool-beige base (avoid overly yellow tones)',
      SkinUndertone.neutral =>
        'balanced neutral base that blends smoothly along jaw and neck',
      SkinUndertone.olive =>
        'neutral-olive or muted golden-beige base to prevent orange or chalky casts',
      SkinUndertone.unsure =>
        'sheer neutral-to-golden swatch tested along the jawline in indirect daylight',
    };
    return 'For an approximate ${shade.label.toLowerCase()} depth (${undertone.label.toLowerCase()} undertone), test along the jawline in natural daylight looking for a $cue. Match your natural neck skin rather than trying to lighten your complexion.';
  }

  String _buildPaletteSummary(
    SkinShadeDepth shade,
    SkinUndertone undertone,
  ) {
    return '${undertone.stylingDirection} These colours are inspiration to complement your natural ${shade.label.toLowerCase()} complexion.';
  }

  String _buildComplementNarrative(
    SkinShadeDepth shade,
    SkinUndertone undertone,
  ) {
    return 'Surrounding your natural ${shade.label.toLowerCase()} complexion with harmonious ${undertone.label.toLowerCase()}-friendly clothing and lip shades creates balanced contrast — helping your eyes and natural skin appear calm, radiant, and well-rested without ever altering or lightening your actual skin tone.';
  }
}
