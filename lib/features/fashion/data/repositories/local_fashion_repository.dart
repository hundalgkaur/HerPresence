import '../../domain/entities/fashion_entities.dart';
import '../../domain/repositories/fashion_repository.dart';
import '../datasources/local_fashion_mock_data.dart';

/// Local mock implementation of [FashionRepository] that parses REST-shaped
/// JSON payloads so swapping in an Express.js HTTP client later is seamless.
class LocalFashionRepository implements FashionRepository {
  LocalFashionRepository({
    this.simulateError = false,
    Set<String>? initialSavedIds,
    List<String>? initialRecentIds,
  })  : _savedIds = Set<String>.from(
          initialSavedIds ?? const {'outfit_formal_ivory_camel', 'outfit_indian_ivory_chanderi'},
        ),
        _recentlyViewedIds = List<String>.from(
          initialRecentIds ?? const ['outfit_western_cashmere_edit', 'outfit_smart_casual_rose_knit'],
        );

  final bool simulateError;
  final Set<String> _savedIds;
  final List<String> _recentlyViewedIds;

  @override
  Future<List<OutfitLook>> fetchOutfits({OutfitCategory? category}) async {
    if (simulateError) {
      throw Exception('Unable to reach the fashion styling service.');
    }

    final all = LocalFashionMockData.outfitsJson
        .map(OutfitLook.fromJson)
        .toList();

    if (category == null) {
      return all;
    }
    return all.where((look) => look.category == category).toList();
  }

  @override
  Future<List<ColourPaletteGuide>> fetchColourGuides() async {
    if (simulateError) {
      throw Exception('Unable to load colour styling guides.');
    }
    return LocalFashionMockData.colourGuidesJson
        .map(ColourPaletteGuide.fromJson)
        .toList();
  }

  @override
  Future<Set<String>> fetchSavedOutfitIds() async => Set<String>.from(_savedIds);

  @override
  Future<void> saveOutfit(String outfitId) async {
    _savedIds.add(outfitId);
  }

  @override
  Future<void> removeSavedOutfit(String outfitId) async {
    _savedIds.remove(outfitId);
  }

  @override
  Future<List<String>> fetchRecentlyViewedIds() async =>
      List<String>.from(_recentlyViewedIds);

  @override
  Future<void> recordOutfitView(String outfitId) async {
    _recentlyViewedIds.remove(outfitId);
    _recentlyViewedIds.insert(0, outfitId);
    if (_recentlyViewedIds.length > 6) {
      _recentlyViewedIds.removeLast();
    }
  }
}
