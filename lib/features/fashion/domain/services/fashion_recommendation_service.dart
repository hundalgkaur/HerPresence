import 'package:flutter/material.dart';

import '../../../profile/domain/entities/user_profile.dart';
import '../entities/fashion_entities.dart';

/// Pure domain service separating personalized styling recommendation logic
/// from UI widgets. Designed to be swappable with a backend Node.js/Express.js
/// recommendation endpoint later.
///
/// All guidance prioritizes personal preference, comfort, and desired appearance —
/// never describing any body shape as unattractive or unsuitable.
class FashionRecommendationService {
  const FashionRecommendationService();

  /// Builds a warm personalized welcome subtitle for the Fashion Dashboard.
  String buildWelcomeSubtitle(UserProfile profile) {
    final recipient = profile.firstName.isNotEmpty ? profile.firstName : 'you';
    final topStyles = profile.stylePreferences.take(2).join(' & ');
    if (topStyles.isEmpty) {
      return 'Curated for $recipient · Effortless wardrobe elegance';
    }
    return 'Curated for $recipient · $topStyles';
  }

  /// Selects Today's Outfit Inspiration based on the user's saved style preferences.
  OutfitLook selectTodaysInspiration({
    required UserProfile profile,
    required List<OutfitLook> catalog,
  }) {
    if (catalog.isEmpty) {
      throw StateError('Outfit catalog cannot be empty.');
    }

    final preferredLower =
        profile.stylePreferences.map((s) => s.toLowerCase()).toSet();

    for (final look in catalog) {
      final matchesPreference = look.styleTags.any(
        (tag) => preferredLower.contains(tag.toLowerCase()),
      );
      if (matchesPreference) {
        return look;
      }
    }
    return catalog.first;
  }

  /// Generates all 7 personalized garment recommendations using the user's
  /// saved profile, style preferences, goals, and optional proportion guide.
  List<GarmentRecommendation> buildPersonalizedGarmentGuides(
    UserProfile profile,
  ) {
    final guide = profile.measurements.computeStylingGuide();
    final proportionLabel = guide?.category;
    final likesTraditional =
        profile.stylePreferences.contains('Traditional Indian');
    final likesFormal = profile.stylePreferences.contains('Formal');
    final wantsProfessional = profile.developmentGoals
        .contains('Develop professional personality');

    final proportionNote = proportionLabel != null
        ? 'Tailored alongside your optional $proportionLabel guide for effortless drape.'
        : 'Focused on breathable ease, refined proportion, and your saved style preferences.';

    return [
      GarmentRecommendation(
        id: 'garment_jeans',
        garmentCategory: 'Jeans recommendations',
        headline: 'High-Rise Straight & Soft Wide-Leg Denim',
        recommendation: proportionLabel == 'Lower-Accentuated Silhouette'
            ? 'Mid-to-high-rise straight or gentle bootcut denim in dark indigo or ecru creates a clean, elongated vertical line.'
            : 'Structured high-rise straight or softly tailored wide-leg jeans in cream, ecru, or deep indigo pair effortlessly with silk tops and blazers.',
        comfortTip:
            'Look for 1–2% elastane cotton blends so the waistband sits softly when sitting or walking.',
        tailoredReason: proportionNote,
        icon: Icons.straighten_outlined,
      ),
      GarmentRecommendation(
        id: 'garment_trousers',
        garmentCategory: 'Formal trousers',
        headline: 'Pleated High-Waist Fluid Wool & Linen Trousers',
        recommendation: likesFormal || wantsProfessional
            ? 'Front-pleated tailored trousers in warm taupe, charcoal, or ivory drape cleanly over heels or loafers for composed boardroom authority.'
            : 'Ankle-grazing cigarette or relaxed wide-leg trousers in sand beige transition smoothly from daytime meetings to evening dinners.',
        comfortTip:
            'Choose side-zip or partially elasticated back waistbands for unrestricted movement.',
        tailoredReason: likesFormal
            ? 'Aligned with your Formal style preference.'
            : proportionNote,
        icon: Icons.business_center_outlined,
      ),
      GarmentRecommendation(
        id: 'garment_shirts_tops',
        garmentCategory: 'Shirts and tops',
        headline: 'Draped Silk Blouses & Fine-Knit Boat Necks',
        recommendation: proportionLabel == 'Structured-Shoulder Silhouette'
            ? 'Softly draped V-neck silk blouses and fluid wrap tops create an airy, graceful neckline with natural movement.'
            : 'Ivory silk button-downs, subtle boat-neck knits, and satin shell tops frame the collarbone with quiet editorial polish.',
        comfortTip:
            'Natural silk, modal, or breathable cotton poplin keeps your posture relaxed all day.',
        tailoredReason: proportionNote,
        icon: Icons.checkroom_outlined,
      ),
      GarmentRecommendation(
        id: 'garment_blazers',
        garmentCategory: 'Blazers',
        headline: 'Single-Breasted Softly Tailored Camel & Ivory Blazers',
        recommendation: proportionLabel == 'Clean Column Silhouette'
            ? 'Belted or gently nipped single-breasted blazers in warm camel or dusty rose add refined architectural shape.'
            : 'Unstructured linen-blend or crepe blazers hitting at mid-hip create poised polish over dresses, trousers, or jeans.',
        comfortTip:
            'Slightly eased armholes and soft shoulder pads preserve fluid arm swing while walking.',
        tailoredReason: wantsProfessional
            ? 'Supports your goal to develop a professional personality.'
            : proportionNote,
        icon: Icons.dry_cleaning_outlined,
      ),
      GarmentRecommendation(
        id: 'garment_dresses',
        garmentCategory: 'Dresses',
        headline: 'Bias-Cut Midi, Wrap & Tailored A-Line Silhouettes',
        recommendation: proportionLabel == 'Balanced Defined-Waist Silhouette'
            ? 'Midi wrap dresses and softly belted shirt dresses celebrate effortless drape and graceful stride.'
            : 'Fluid A-line midi dresses and bias-cut slip silhouettes in champagne, dusty rose, or ivory move beautifully in every room.',
        comfortTip:
            'Midi lengths with subtle side slits or pleated hems support unhurried, confident walking.',
        tailoredReason: proportionNote,
        icon: Icons.style_outlined,
      ),
      GarmentRecommendation(
        id: 'garment_kurtis_suits',
        garmentCategory: 'Kurtis and suits',
        headline: 'Chanderi Straight Kurtis & Ivory Anarkali Sets',
        recommendation: likesTraditional
            ? 'A-line Chanderi silk kurtis with sheer organza dupattas, tailored straight-cut cotton-silk sets, and pastel floral Anarkalis deliver timeless elegance.'
            : 'Minimalist monochrome straight kurtis in ivory, sage, or blush paired with cigarette pants offer refined modern Indian poise.',
        comfortTip:
            'Lightweight mulmul linings and breathable silk-cotton weaves keep festive looks effortless for hours.',
        tailoredReason: likesTraditional
            ? 'Highlighted for your Traditional Indian style preference.'
            : proportionNote,
        icon: Icons.auto_awesome_outlined,
      ),
      GarmentRecommendation(
        id: 'garment_shoes_accessories',
        garmentCategory: 'Shoes and accessories',
        headline: 'Block-Heel Slingbacks, Sculpted Gold & Structured Totes',
        recommendation:
            'Nude or champagne low block-heel slingbacks, cushioned leather loafers, delicate muted-gold hoops, and a structured dusty-rose or tan leather tote anchor every outfit.',
        comfortTip:
            'A 1.5–2 inch block heel or cushioned flat supports aligned posture and an unhurried, steady stride.',
        tailoredReason:
            'Curated for posture comfort and timeless ivory-and-gold versatility.',
        icon: Icons.diamond_outlined,
      ),
    ];
  }
}
