import 'package:flutter/material.dart';

/// The 6 core outfit categories for the HerPresence Fashion Stylist.
enum OutfitCategory {
  westernWear('western_wear', 'Western wear'),
  formalOffice('formal_office', 'Formal office wear'),
  smartCasual('smart_casual', 'Smart casual'),
  traditionalIndian('traditional_indian', 'Traditional Indian wear'),
  partyWear('party_wear', 'Party wear'),
  weddingOutfits('wedding_outfits', 'Wedding outfits');

  const OutfitCategory(this.apiKey, this.label);

  final String apiKey;
  final String label;

  static OutfitCategory fromApiKey(String key) {
    return OutfitCategory.values.firstWhere(
      (cat) => cat.apiKey == key,
      orElse: () => OutfitCategory.westernWear,
    );
  }
}

/// Colour styling pillars for Feature 4.
enum ColourGuideType {
  combinations('combinations', 'Colour combinations'),
  neutrals('neutrals', 'Neutral palettes'),
  outfitMatching('outfit_matching', 'Outfit matching'),
  occasionBased('occasion_based', 'Occasion colours');

  const ColourGuideType(this.apiKey, this.label);

  final String apiKey;
  final String label;

  static ColourGuideType fromApiKey(String key) {
    return ColourGuideType.values.firstWhere(
      (type) => type.apiKey == key,
      orElse: () => ColourGuideType.combinations,
    );
  }
}

/// Individual clothing piece within an outfit breakdown.
class OutfitPiece {
  const OutfitPiece({
    required this.name,
    required this.role,
  });

  factory OutfitPiece.fromJson(Map<String, dynamic> json) {
    return OutfitPiece(
      name: json['name'] as String,
      role: json['role'] as String,
    );
  }

  final String name;
  final String role;

  Map<String, dynamic> toJson() => {
        'name': name,
        'role': role,
      };
}

/// Named colour swatch serializable for Node.js/Express.js REST APIs.
class ColourSwatchItem {
  const ColourSwatchItem({
    required this.name,
    required this.hex,
  });

  factory ColourSwatchItem.fromJson(Map<String, dynamic> json) {
    return ColourSwatchItem(
      name: json['name'] as String,
      hex: json['hex'] as String,
    );
  }

  final String name;
  final String hex;

  Color get color {
    final cleaned = hex.replaceFirst('#', '');
    final value = int.tryParse('FF$cleaned', radix: 16) ?? 0xFFFDF9F3;
    return Color(value);
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'hex': hex,
      };
}

/// Complete outfit look entity designed to match future REST API responses.
class OutfitLook {
  const OutfitLook({
    required this.id,
    required this.title,
    required this.category,
    required this.occasion,
    required this.imageAsset,
    required this.pieces,
    required this.suggestedColours,
    required this.stylingExplanation,
    required this.accessoriesAndFootwear,
    required this.comfortNote,
    required this.styleTags,
  });

  factory OutfitLook.fromJson(Map<String, dynamic> json) {
    return OutfitLook(
      id: json['id'] as String,
      title: json['title'] as String,
      category: OutfitCategory.fromApiKey(json['category'] as String),
      occasion: json['occasion'] as String,
      imageAsset: json['imageAsset'] as String,
      pieces: (json['pieces'] as List<dynamic>)
          .map((e) => OutfitPiece.fromJson(e as Map<String, dynamic>))
          .toList(),
      suggestedColours: (json['suggestedColours'] as List<dynamic>)
          .map((e) => ColourSwatchItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      stylingExplanation: json['stylingExplanation'] as String,
      accessoriesAndFootwear:
          List<String>.from(json['accessoriesAndFootwear'] as List<dynamic>),
      comfortNote: json['comfortNote'] as String,
      styleTags: List<String>.from(json['styleTags'] as List<dynamic>),
    );
  }

  final String id;
  final String title;
  final OutfitCategory category;
  final String occasion;
  final String imageAsset;
  final List<OutfitPiece> pieces;
  final List<ColourSwatchItem> suggestedColours;
  final String stylingExplanation;
  final List<String> accessoriesAndFootwear;
  final String comfortNote;
  final List<String> styleTags;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category.apiKey,
        'occasion': occasion,
        'imageAsset': imageAsset,
        'pieces': pieces.map((e) => e.toJson()).toList(),
        'suggestedColours': suggestedColours.map((e) => e.toJson()).toList(),
        'stylingExplanation': stylingExplanation,
        'accessoriesAndFootwear': accessoriesAndFootwear,
        'comfortNote': comfortNote,
        'styleTags': styleTags,
      };
}

/// Personalized garment styling recommendation (Feature 3).
class GarmentRecommendation {
  const GarmentRecommendation({
    required this.id,
    required this.garmentCategory,
    required this.headline,
    required this.recommendation,
    required this.comfortTip,
    required this.tailoredReason,
    required this.icon,
  });

  final String id;
  final String garmentCategory;
  final String headline;
  final String recommendation;
  final String comfortTip;
  final String tailoredReason;
  final IconData icon;
}

/// Curated colour styling guide (Feature 4), REST JSON-serializable.
class ColourPaletteGuide {
  const ColourPaletteGuide({
    required this.id,
    required this.title,
    required this.type,
    required this.occasion,
    required this.swatches,
    required this.matchingTip,
    required this.outfitPairing,
  });

  factory ColourPaletteGuide.fromJson(Map<String, dynamic> json) {
    return ColourPaletteGuide(
      id: json['id'] as String,
      title: json['title'] as String,
      type: ColourGuideType.fromApiKey(json['type'] as String),
      occasion: json['occasion'] as String,
      swatches: (json['swatches'] as List<dynamic>)
          .map((e) => ColourSwatchItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      matchingTip: json['matchingTip'] as String,
      outfitPairing: json['outfitPairing'] as String,
    );
  }

  final String id;
  final String title;
  final ColourGuideType type;
  final String occasion;
  final List<ColourSwatchItem> swatches;
  final String matchingTip;
  final String outfitPairing;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'type': type.apiKey,
        'occasion': occasion,
        'swatches': swatches.map((e) => e.toJson()).toList(),
        'matchingTip': matchingTip,
        'outfitPairing': outfitPairing,
      };
}
