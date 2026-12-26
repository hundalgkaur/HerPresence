import '../entities/skin_colour_entities.dart';

/// Pure domain service separating skin-tone estimation, colour harmony logic,
/// and foundation/palette recommendations from UI widgets.
///
/// IMPORTANT PRINCIPLES:
/// - Celebrates every skin tone equally; never promotes lightening or bleaching.
/// - Colour suggestions are gentle inspiration, never rigid beauty rules.
/// - Frontend estimation is an approximate prototype until calibrated backend
///   computer-vision analysis is integrated.
class SkinColourAnalysisService {
  const SkinColourAnalysisService();

  static const String daylightGuidance =
      'For more consistent colour observations, take photographs near a window in natural indirect daylight without filters or makeup.';

  static const String singlePhotoDisclaimer =
      'Approximate cosmetic guide only — a single photograph varies with ambient lighting and camera sensors and is never an exact or medical skin tone measurement.';

  static const String ethicalPrinciplesNote =
      'Every skin shade is naturally radiant. All clothing, makeup, nail, and jewellery palettes here are optional styling suggestions — never beauty rules.';

  static const String privacyNotice =
      'Photos are completely optional and stay strictly on your device in local storage. They are never uploaded or shared without your explicit consent, and you can delete them anytime.';

  /// Produces an approximate skin colour profile using either optional
  /// captured photos (prototype local estimation) or the user's self-selected
  /// shade and undertone preference.
  SkinAnalysisResult buildAnalysis({
    required SkinShadeDepth selectedShade,
    required SkinUndertone selectedUndertone,
    required Map<StudioPhotoZone, String> capturedPhotos,
  }) {
    final hasFace = (capturedPhotos[StudioPhotoZone.face] ?? '').isNotEmpty;
    final hasNeck = (capturedPhotos[StudioPhotoZone.neck] ?? '').isNotEmpty;
    final hasHand = (capturedPhotos[StudioPhotoZone.hand] ?? '').isNotEmpty;

    final seasonFamily = _seasonStyleFamily(selectedShade, selectedUndertone);
    final foundationGuidance = _buildFoundationGuidance(
      selectedShade,
      selectedUndertone,
    );
    final paletteSummary = _buildPaletteSummary(
      selectedShade,
      selectedUndertone,
    );

    final comparisons = <ZoneShadeComparison>[
      ZoneShadeComparison(
        zone: StudioPhotoZone.face,
        captured: hasFace,
        approximateTone:
            '${selectedShade.label} · ${selectedUndertone.label} undertone',
        observation: hasFace
            ? 'Face photo added locally. Observe cheek and jawline light reflection in indirect daylight alongside your selected shade.'
            : 'No face photo uploaded — profile generated cleanly from your selected shade & undertone.',
      ),
      ZoneShadeComparison(
        zone: StudioPhotoZone.neck,
        captured: hasNeck,
        approximateTone: hasNeck
            ? '${selectedShade.label} (typically softer shadow than cheek)'
            : 'Not provided',
        observation: hasNeck
            ? 'Neck area captured. Matching foundation along the jaw-to-neck transition creates the most seamless everyday finish.'
            : 'Optional — upload a neck photo anytime to compare face-to-neck foundation harmony.',
      ),
      ZoneShadeComparison(
        zone: StudioPhotoZone.hand,
        captured: hasHand,
        approximateTone: hasHand
            ? '${selectedShade.label} (natural sun-exposed warmth)'
            : 'Not provided',
        observation: hasHand
            ? 'Back of hand captured. Hands often show slightly deeper warmth from daily sun exposure; ideal for testing nail polish & jewellery metals.'
            : 'Optional — add a back-of-hand photo anytime to preview nail polish and jewellery tones.',
      ),
    ];

    return SkinAnalysisResult(
      approximateShade: selectedShade,
      undertone: selectedUndertone,
      seasonStyleFamily: seasonFamily,
      foundationGuidance: foundationGuidance,
      paletteSummary: paletteSummary,
      zoneComparisons: comparisons,
      usedUploadedPhoto: hasFace || hasNeck || hasHand,
      analyzedAtIso: DateTime.now().toIso8601String(),
    );
  }

  /// Filters and prioritizes swatches from the catalog that harmonize smoothly
  /// with a given undertone while keeping all options open for experimentation.
  List<StudioColourSwatch> recommendedSwatchesFor({
    required List<StudioColourSwatch> catalog,
    required TryOnCategory category,
    required SkinUndertone undertone,
  }) {
    final inCategory =
        catalog.where((item) => item.category == category).toList();
    final matched = inCategory
        .where((item) => item.recommendedUndertones.contains(undertone))
        .toList();
    return matched.isNotEmpty ? matched : inCategory;
  }

  String _seasonStyleFamily(SkinShadeDepth shade, SkinUndertone undertone) {
    final isDeeper = shade == SkinShadeDepth.mediumDeep ||
        shade == SkinShadeDepth.deep ||
        shade == SkinShadeDepth.richDeep;
    return switch (undertone) {
      SkinUndertone.warm =>
        isDeeper ? 'Rich Warm Autumn' : 'Soft Golden Autumn',
      SkinUndertone.cool =>
        isDeeper ? 'Luminous Deep Winter' : 'Editorial Soft Summer',
      SkinUndertone.neutral =>
        isDeeper ? 'Velvet Neutral Classic' : 'Timeless Soft Neutral',
      SkinUndertone.olive =>
        isDeeper ? 'Deep Earthy Olive' : 'Warm Muted Olive',
    };
  }

  String _buildFoundationGuidance(
    SkinShadeDepth shade,
    SkinUndertone undertone,
  ) {
    final undertoneCue = switch (undertone) {
      SkinUndertone.warm => 'golden or warm-peach base (avoid ashy grey tones)',
      SkinUndertone.cool => 'soft rosy or cool-beige base (avoid overly yellow tones)',
      SkinUndertone.neutral =>
        'balanced neutral base that blends smoothly into both jaw and neck',
      SkinUndertone.olive =>
        'neutral-olive or muted golden-beige base to prevent orange or chalky casts',
    };
    return 'For an approximate ${shade.label.toLowerCase()} depth with ${undertone.label.toLowerCase()} undertone, test swatches along the jawline in daylight looking for a $undertoneCue. Match to your natural neck tone rather than trying to lighten your complexion.';
  }

  String _buildPaletteSummary(
    SkinShadeDepth shade,
    SkinUndertone undertone,
  ) {
    return '${undertone.stylingDirection} These colours are inspiration to highlight your natural ${shade.label.toLowerCase()} radiance — wear any shade that makes you feel confident.';
  }
}
