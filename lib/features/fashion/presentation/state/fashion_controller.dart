import 'package:flutter/material.dart';

import '../../../profile/domain/entities/user_profile.dart';
import '../../data/repositories/local_fashion_repository.dart';
import '../../domain/entities/fashion_entities.dart';
import '../../domain/repositories/fashion_repository.dart';
import '../../domain/services/fashion_recommendation_service.dart';

enum FashionLoadStatus { loading, ready, error }

/// Local state controller for the AI Fashion Stylist module,
/// supporting loading/empty/error states, category filtering, favourites,
/// and recently viewed tracking.
class FashionController extends ChangeNotifier {
  FashionController({
    FashionRepository? repository,
    FashionRecommendationService? recommendationService,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalFashionRepository(),
        _recommendationService =
            recommendationService ?? const FashionRecommendationService() {
    if (autoLoad) {
      loadCatalog();
    }
  }

  final FashionRepository _repository;
  final FashionRecommendationService _recommendationService;

  FashionLoadStatus _status = FashionLoadStatus.loading;
  String? _errorMessage;

  List<OutfitLook> _outfits = const [];
  List<ColourPaletteGuide> _colourGuides = const [];
  Set<String> _savedIds = <String>{};
  List<String> _recentlyViewedIds = <String>[];

  OutfitCategory? _selectedCategory;
  String _searchQuery = '';

  FashionLoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  List<OutfitLook> get allOutfits => _outfits;
  List<ColourPaletteGuide> get colourGuides => _colourGuides;
  OutfitCategory? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  Set<String> get savedIds => Set<String>.unmodifiable(_savedIds);
  FashionRecommendationService get recommendationService =>
      _recommendationService;

  Future<void> loadCatalog() async {
    _status = FashionLoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait<Object>([
        _repository.fetchOutfits(),
        _repository.fetchColourGuides(),
        _repository.fetchSavedOutfitIds(),
        _repository.fetchRecentlyViewedIds(),
      ]);

      _outfits = results[0] as List<OutfitLook>;
      _colourGuides = results[1] as List<ColourPaletteGuide>;
      _savedIds = results[2] as Set<String>;
      _recentlyViewedIds = results[3] as List<String>;
      _status = FashionLoadStatus.ready;
    } catch (err) {
      _errorMessage = err.toString().replaceFirst('Exception: ', '');
      _status = FashionLoadStatus.error;
    }
    notifyListeners();
  }

  void selectCategory(OutfitCategory? category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    final normalized = query.trim();
    if (_searchQuery == normalized) return;
    _searchQuery = normalized;
    notifyListeners();
  }

  void clearFilters() {
    _selectedCategory = null;
    _searchQuery = '';
    notifyListeners();
  }

  bool isSaved(String outfitId) => _savedIds.contains(outfitId);

  Future<void> toggleSaved(String outfitId) async {
    if (_savedIds.contains(outfitId)) {
      _savedIds.remove(outfitId);
      await _repository.removeSavedOutfit(outfitId);
    } else {
      _savedIds.add(outfitId);
      await _repository.saveOutfit(outfitId);
    }
    notifyListeners();
  }

  Future<void> recordView(String outfitId) async {
    await _repository.recordOutfitView(outfitId);
    _recentlyViewedIds = await _repository.fetchRecentlyViewedIds();
    notifyListeners();
  }

  List<OutfitLook> get filteredOutfits {
    final queryLower = _searchQuery.toLowerCase();
    return _outfits.where((look) {
      final matchesCategory =
          _selectedCategory == null || look.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (queryLower.isEmpty) return true;

      return look.title.toLowerCase().contains(queryLower) ||
          look.occasion.toLowerCase().contains(queryLower) ||
          look.category.label.toLowerCase().contains(queryLower) ||
          look.pieces.any((p) => p.name.toLowerCase().contains(queryLower)) ||
          look.suggestedColours
              .any((c) => c.name.toLowerCase().contains(queryLower));
    }).toList();
  }

  List<OutfitLook> get savedOutfits {
    return _outfits.where((look) => _savedIds.contains(look.id)).toList();
  }

  List<OutfitLook> get recentlyViewedOutfits {
    final byId = {for (final look in _outfits) look.id: look};
    return _recentlyViewedIds
        .map((id) => byId[id])
        .whereType<OutfitLook>()
        .toList();
  }

  OutfitLook? getTodaysInspiration(UserProfile profile) {
    if (_outfits.isEmpty) return null;
    return _recommendationService.selectTodaysInspiration(
      profile: profile,
      catalog: _outfits,
    );
  }
}

/// Inherited scope exposing [FashionController] across the widget tree.
class FashionScope extends InheritedNotifier<FashionController> {
  const FashionScope({
    super.key,
    required FashionController controller,
    required super.child,
  }) : super(notifier: controller);

  static FashionController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<FashionScope>();
    assert(scope != null, 'FashionScope not found in widget tree.');
    return scope!.notifier!;
  }
}
