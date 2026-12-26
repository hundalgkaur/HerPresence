import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/repositories/local_skin_colour_repository.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/repositories/skin_colour_repository.dart';
import '../../domain/services/skin_colour_analysis_service.dart';

/// Abstraction over device camera & gallery picking so Skin & Colour Studio
/// uses Flutter's official `image_picker` in production while staying
/// deterministically testable in widget and unit tests.
abstract interface class StudioPhotoPicker {
  Future<String?> pickImage({required ImageSource source});
}

class DeviceStudioPhotoPicker implements StudioPhotoPicker {
  DeviceStudioPhotoPicker({ImagePicker? picker})
      : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<String?> pickImage({required ImageSource source}) async {
    final file = await _picker.pickImage(
      source: source,
      maxWidth: 1280,
      maxHeight: 1280,
      imageQuality: 85,
    );
    return file?.path;
  }
}

/// Centralized local state controller for Skin & Colour Studio.
class SkinColourController extends ChangeNotifier {
  SkinColourController({
    SkinColourRepository? repository,
    SkinColourAnalysisService? analysisService,
    StudioPhotoPicker? photoPicker,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalSkinColourRepository(),
        analysisService = analysisService ?? const SkinColourAnalysisService(),
        _photoPicker = photoPicker ?? DeviceStudioPhotoPicker() {
    _catalog = _repository.getColourCatalog();
    _skincareTopics = _repository.getSkincareTopics();
    _defaultRoutineSteps = _repository.getDefaultRoutineSteps();
    if (autoLoad) {
      load();
    }
  }

  final SkinColourRepository _repository;
  final SkinColourAnalysisService analysisService;
  final StudioPhotoPicker _photoPicker;

  late final List<StudioColourSwatch> _catalog;
  late final List<SkincareEducationTopic> _skincareTopics;
  late final List<SkincareRoutineStep> _defaultRoutineSteps;

  SkinStudioPersistedState _state = const SkinStudioPersistedState();
  int _mutationRevision = 0;

  // Interactive selections for Scanner & Virtual Try-On
  SkinShadeDepth _selectedShade = SkinShadeDepth.medium;
  SkinUndertone _selectedUndertone = SkinUndertone.neutral;

  TryOnCategory _activeTryOnCategory = TryOnCategory.clothing;
  String _selectedClothingId = 'cloth_burgundy';
  String _compareClothingId = 'cloth_emerald';
  String _selectedLipstickId = 'lip_rosewood';
  String _selectedBlushId = 'blush_warm_peach';
  String _selectedEyeshadowId = 'eye_champagne';
  String _selectedNailId = 'nail_wine';
  String _selectedJewelleryId = 'jewel_gold';
  bool _compareModeEnabled = false;

  // Read-only accessors
  List<StudioColourSwatch> get catalog => _catalog;
  List<SkincareEducationTopic> get skincareTopics => _skincareTopics;
  bool get photoConsentGranted => _state.photoConsentGranted;
  Map<StudioPhotoZone, String> get photoPaths =>
      Map.unmodifiable(_state.photoPaths);
  SkinAnalysisResult? get analysisResult => _state.analysisResult;
  Set<String> get savedSwatchIds => Set.unmodifiable(_state.savedSwatchIds);
  List<SavedColourCombination> get savedCombinations =>
      List.unmodifiable(_state.savedCombinations);
  Set<String> get completedRoutineStepIds =>
      Set.unmodifiable(_state.completedRoutineStepIds);

  SkinShadeDepth get selectedShade => _selectedShade;
  SkinUndertone get selectedUndertone => _selectedUndertone;
  TryOnCategory get activeTryOnCategory => _activeTryOnCategory;
  bool get compareModeEnabled => _compareModeEnabled;

  String? photoPathFor(StudioPhotoZone zone) => _state.photoPaths[zone];

  List<StudioColourSwatch> swatchesForCategory(TryOnCategory category) {
    return _catalog.where((s) => s.category == category).toList();
  }

  StudioColourSwatch swatchById(String id) {
    return _catalog.firstWhere(
      (s) => s.id == id,
      orElse: () => _catalog.first,
    );
  }

  StudioColourSwatch get selectedClothingSwatch =>
      swatchById(_selectedClothingId);
  StudioColourSwatch get compareClothingSwatch =>
      swatchById(_compareClothingId);
  StudioColourSwatch get selectedLipstickSwatch =>
      swatchById(_selectedLipstickId);
  StudioColourSwatch get selectedBlushSwatch => swatchById(_selectedBlushId);
  StudioColourSwatch get selectedEyeshadowSwatch =>
      swatchById(_selectedEyeshadowId);
  StudioColourSwatch get selectedNailSwatch => swatchById(_selectedNailId);
  StudioColourSwatch get selectedJewellerySwatch =>
      swatchById(_selectedJewelleryId);

  StudioColourSwatch activeSwatchForCategory(TryOnCategory category) {
    return switch (category) {
      TryOnCategory.clothing => selectedClothingSwatch,
      TryOnCategory.lipstick => selectedLipstickSwatch,
      TryOnCategory.blush => selectedBlushSwatch,
      TryOnCategory.eyeshadow => selectedEyeshadowSwatch,
      TryOnCategory.nailPolish => selectedNailSwatch,
      TryOnCategory.jewellery => selectedJewellerySwatch,
    };
  }

  List<StudioColourSwatch> savedSwatchesForCategory(TryOnCategory category) {
    return _catalog
        .where(
          (s) => s.category == category && _state.savedSwatchIds.contains(s.id),
        )
        .toList();
  }

  bool isSwatchSaved(String swatchId) =>
      _state.savedSwatchIds.contains(swatchId);

  List<SkincareRoutineStep> stepsForRoutine(SkincareRoutineType type) {
    return [
      ..._defaultRoutineSteps.where((s) => s.routineType == type),
      ..._state.customRoutineSteps.where((s) => s.routineType == type),
    ];
  }

  bool isRoutineStepCompleted(String stepId) =>
      _state.completedRoutineStepIds.contains(stepId);

  int completedCountForRoutine(SkincareRoutineType type) {
    final steps = stepsForRoutine(type);
    return steps.where((s) => isRoutineStepCompleted(s.id)).length;
  }

  double progressForRoutine(SkincareRoutineType type) {
    final steps = stepsForRoutine(type);
    if (steps.isEmpty) return 0;
    return completedCountForRoutine(type) / steps.length;
  }

  int get totalCompletedRoutineSteps {
    final allIds = {
      ..._defaultRoutineSteps.map((s) => s.id),
      ..._state.customRoutineSteps.map((s) => s.id),
    };
    return _state.completedRoutineStepIds.where(allIds.contains).length;
  }

  int get totalRoutineSteps =>
      _defaultRoutineSteps.length + _state.customRoutineSteps.length;

  Future<void> load() async {
    final rev = _mutationRevision;
    final loaded = await _repository.loadState();
    if (_mutationRevision != rev) return;
    _state = loaded;
    if (loaded.analysisResult != null) {
      _selectedShade = loaded.analysisResult!.approximateShade;
      _selectedUndertone = loaded.analysisResult!.undertone;
    }
    notifyListeners();
  }

  Future<void> _persist(SkinStudioPersistedState next) async {
    _mutationRevision++;
    _state = next;
    notifyListeners();
    await _repository.saveState(next);
  }

  Future<void> setPhotoConsent(bool granted) async {
    await _persist(_state.copyWith(photoConsentGranted: granted));
  }

  /// Captures or uploads a local photo for [zone] only after consent is granted.
  /// Returns an error message if cancelled/denied, or null on success.
  Future<String?> captureOrPickPhoto({
    required StudioPhotoZone zone,
    required ImageSource source,
  }) async {
    if (!_state.photoConsentGranted) {
      return 'Please review and confirm photo privacy consent before capturing or uploading.';
    }
    try {
      final path = await _photoPicker.pickImage(source: source);
      if (path == null || path.isEmpty) {
        return null;
      }
      final updatedPhotos = Map<StudioPhotoZone, String>.from(_state.photoPaths)
        ..[zone] = path;
      await _persist(_state.copyWith(photoPaths: updatedPhotos));
      return null;
    } catch (_) {
      return 'Unable to access ${source == ImageSource.camera ? 'camera' : 'photo library'}. Please check device permissions and try again.';
    }
  }

  Future<void> removePhoto(StudioPhotoZone zone) async {
    final updatedPhotos = Map<StudioPhotoZone, String>.from(_state.photoPaths)
      ..remove(zone);
    await _persist(_state.copyWith(photoPaths: updatedPhotos));
  }

  void selectShade(SkinShadeDepth shade) {
    _selectedShade = shade;
    notifyListeners();
  }

  void selectUndertone(SkinUndertone undertone) {
    _selectedUndertone = undertone;
    notifyListeners();
  }

  /// Generates & persists an approximate Personal Colour Profile.
  Future<SkinAnalysisResult> runSkinToneAnalysis() async {
    final result = analysisService.buildAnalysis(
      selectedShade: _selectedShade,
      selectedUndertone: _selectedUndertone,
      capturedPhotos: _state.photoPaths,
    );
    await _persist(_state.copyWith(analysisResult: result));
    return result;
  }

  void setActiveTryOnCategory(TryOnCategory category) {
    _activeTryOnCategory = category;
    notifyListeners();
  }

  void setCompareMode(bool enabled) {
    _compareModeEnabled = enabled;
    notifyListeners();
  }

  void selectSwatch(StudioColourSwatch swatch, {bool asCompare = false}) {
    switch (swatch.category) {
      case TryOnCategory.clothing:
        if (asCompare) {
          _compareClothingId = swatch.id;
        } else {
          _selectedClothingId = swatch.id;
        }
      case TryOnCategory.lipstick:
        _selectedLipstickId = swatch.id;
      case TryOnCategory.blush:
        _selectedBlushId = swatch.id;
      case TryOnCategory.eyeshadow:
        _selectedEyeshadowId = swatch.id;
      case TryOnCategory.nailPolish:
        _selectedNailId = swatch.id;
      case TryOnCategory.jewellery:
        _selectedJewelleryId = swatch.id;
    }
    notifyListeners();
  }

  Future<void> toggleSwatchSaved(String swatchId) async {
    final nextSaved = Set<String>.from(_state.savedSwatchIds);
    if (nextSaved.contains(swatchId)) {
      nextSaved.remove(swatchId);
    } else {
      nextSaved.add(swatchId);
    }
    await _persist(_state.copyWith(savedSwatchIds: nextSaved));
  }

  Future<void> saveCurrentCombination({String? customTitle}) async {
    final title = (customTitle != null && customTitle.trim().isNotEmpty)
        ? customTitle.trim()
        : '${selectedClothingSwatch.name} & ${selectedJewellerySwatch.name}';
    final combo = SavedColourCombination(
      id: 'combo_${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      clothingSwatchId: _selectedClothingId,
      lipstickSwatchId: _selectedLipstickId,
      nailSwatchId: _selectedNailId,
      jewellerySwatchId: _selectedJewelleryId,
      createdAtIso: DateTime.now().toIso8601String(),
    );
    final nextList = [combo, ..._state.savedCombinations];
    await _persist(_state.copyWith(savedCombinations: nextList));
  }

  Future<void> removeSavedCombination(String comboId) async {
    final nextList =
        _state.savedCombinations.where((c) => c.id != comboId).toList();
    await _persist(_state.copyWith(savedCombinations: nextList));
  }

  Future<void> toggleRoutineStepCompleted(String stepId) async {
    final nextCompleted = Set<String>.from(_state.completedRoutineStepIds);
    if (nextCompleted.contains(stepId)) {
      nextCompleted.remove(stepId);
    } else {
      nextCompleted.add(stepId);
    }
    await _persist(_state.copyWith(completedRoutineStepIds: nextCompleted));
  }

  Future<void> addCustomRoutineStep({
    required SkincareRoutineType routineType,
    required String title,
    required String detail,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;
    final step = SkincareRoutineStep(
      id: 'custom_rt_${DateTime.now().microsecondsSinceEpoch}',
      routineType: routineType,
      title: trimmedTitle,
      detail: detail.trim().isEmpty ? 'Personal custom step' : detail.trim(),
      isCustom: true,
    );
    final nextSteps = [..._state.customRoutineSteps, step];
    await _persist(_state.copyWith(customRoutineSteps: nextSteps));
  }

  Future<void> removeCustomRoutineStep(String stepId) async {
    final nextSteps =
        _state.customRoutineSteps.where((s) => s.id != stepId).toList();
    final nextCompleted = Set<String>.from(_state.completedRoutineStepIds)
      ..remove(stepId);
    await _persist(
      _state.copyWith(
        customRoutineSteps: nextSteps,
        completedRoutineStepIds: nextCompleted,
      ),
    );
  }
}

/// Inherited scope exposing [SkinColourController] throughout the widget tree.
class SkinColourScope extends InheritedNotifier<SkinColourController> {
  const SkinColourScope({
    super.key,
    required SkinColourController controller,
    required super.child,
  }) : super(notifier: controller);

  static SkinColourController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<SkinColourScope>()
        ?.notifier;
  }

  static SkinColourController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'SkinColourScope not found in widget tree.');
    return controller!;
  }
}
