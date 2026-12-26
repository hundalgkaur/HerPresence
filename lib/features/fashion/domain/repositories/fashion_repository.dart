import '../entities/fashion_entities.dart';

/// Repository contract structured for async REST API integration
/// (e.g. Node.js + Express.js endpoints such as `GET /api/v1/fashion/outfits`).
abstract interface class FashionRepository {
  Future<List<OutfitLook>> fetchOutfits({OutfitCategory? category});
  Future<List<ColourPaletteGuide>> fetchColourGuides();
  Future<Set<String>> fetchSavedOutfitIds();
  Future<void> saveOutfit(String outfitId);
  Future<void> removeSavedOutfit(String outfitId);
  Future<List<String>> fetchRecentlyViewedIds();
  Future<void> recordOutfitView(String outfitId);
}
