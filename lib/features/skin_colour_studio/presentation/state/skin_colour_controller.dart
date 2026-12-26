import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/repositories/local_skin_colour_repository.dart';
import '../../domain/entities/skin_colour_entities.dart';
import '../../domain/repositories/skin_colour_repository.dart';
import '../../domain/services/face_try_on_engine.dart';
import '../../domain/services/photo_skin_analyzer.dart';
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

/// Centralized state controller for Personal Colour Analysis & Try-On Studio.
///
/// Key guarantees:
/// - Never auto-selects a skin depth or undertone before user input or photo analysis.
/// - Analyses Face, Hand, and Neck photos independently via [PhotoSkinAnalyzer].
/// - Keeps uploaded photos session-only unless the user explicitly opts in to save.
/// - Always generates every try-on preview cleanly from the untouched original image.
class SkinColourController extends ChangeNotifier {
  SkinColourController({
    SkinColourRepository? repository,
    SkinColourAnalysisService? analysisService,
    StudioPhotoPicker? photoPicker,
    FaceTryOnEngine? faceTryOnEngine,
    PhotoSkinAnalyzer? photoSkinAnalyzer,
    bool autoLoad = true,
  })  : _repository = repository ?? LocalSkinColourRepository(),
        analysisService = analysisService ?? const SkinColourAnalysisService(),
        _photoPicker = photoPicker ?? DeviceStudioPhotoPicker(),
        _faceTryOnEngine = faceTryOnEngine,
        _photoSkinAnalyzer =
            photoSkinAnalyzer ?? const OnDevicePhotoSkinAnalyzer() {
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
  final PhotoSkinAnalyzer _photoSkinAnalyzer;
  FaceTryOnEngine? _faceTryOnEngine;
  bool _ownsFaceEngine = false;

  late final List<StudioColourSwatch> _catalog;
  late final List<SkincareEducationTopic> _skincareTopics;
  late final List<SkincareRoutineStep> _defaultRoutineSteps;

  SkinStudioPersistedState _state = const SkinStudioPersistedState();
  int _mutationRevision = 0;

  // On-device ML face contour cache for live Lipstick / Blush / Eyeshadow try-on
  FaceDetectionResult _faceDetection =
      const FaceDetectionResult(status: FaceDetectionStatus.noPhoto);
  String? _analyzedFacePhotoPath;
  int _faceAnalysisToken = 0;
  bool _isAnalyzingPhotos = false;

  // Two explicit analysis tabs
  ColourAnalysisMethod _analysisMethod = ColourAnalysisMethod.uploadPhotos;

  // Nullable manual selections (NEVER pre-selected by default!)
  SkinShadeDepth? _manualShade;
  SkinUndertone? _manualUndertone;

  // Independent try-on swatch selections per category
  TryOnCategory _activeTryOnCategory = TryOnCategory.clothing;
  String _selectedClothingId = 'cloth_burgundy';
  String _compareClothingId = 'cloth_emerald';
  String _selectedLipstickId = 'lip_rose_pink';
  String _compareLipstickId = 'lip_wine';
  String _selectedBlushId = 'blush_warm_peach';
  String _selectedEyeshadowId = 'eye_champagne';
  String _selectedNailId = 'nail_wine';
  String _selectedJewelleryId = 'jewel_gold';
  String _compareJewelleryId = 'jewel_rose_gold';

  bool _compareModeEnabled = false;
  bool _lipstickCompareModeEnabled = false;
  bool _jewelleryCompareModeEnabled = false;
  bool _showMyHandComparison = false;
  bool _showOriginalPhotoOnly = false;

  final Map<TryOnCategory, double> _makeupOpacity = {
    TryOnCategory.lipstick: 0.58,
    TryOnCategory.blush: 0.46,
    TryOnCategory.eyeshadow: 0.52,
  };

  // Read-only accessors
  List<StudioColourSwatch> get catalog => _catalog;
  List<SkincareEducationTopic> get skincareTopics => _skincareTopics;
  bool get photoConsentGranted => _state.photoConsentGranted;
  bool get persistUploadedPhotos => _state.persistUploadedPhotos;
  Map<StudioPhotoZone, String> get photoPaths =>
      Map.unmodifiable(_state.photoPaths);
  SkinAnalysisResult? get analysisResult => _state.analysisResult;
  Set<String> get savedSwatchIds => Set.unmodifiable(_state.savedSwatchIds);
  List<SavedColourCombination> get savedCombinations =>
      List.unmodifiable(_state.savedCombinations);
  Set<String> get completedRoutineStepIds =>
      Set.unmodifiable(_state.completedRoutineStepIds);
  FaceDetectionResult get faceDetection => _faceDetection;
  bool get isAnalyzingPhotos => _isAnalyzingPhotos;

  ColourAnalysisMethod get analysisMethod => _analysisMethod;
  SkinShadeDepth? get selectedShade =>
      _manualShade ?? _state.analysisResult?.approximateShade;
  SkinUndertone? get selectedUndertone =>
      _manualUndertone ?? _state.analysisResult?.undertone;
  SkinShadeDepth? get manualShade => _manualShade;
  SkinUndertone? get manualUndertone => _manualUndertone;

  bool get hasAnalysis => _state.analysisResult != null;
  bool get hasAnyPhoto => _state.photoPaths.isNotEmpty;
  bool get hasManualSelection =>
      _manualShade != null && _manualUndertone != null;

  TryOnCategory get activeTryOnCategory => _activeTryOnCategory;
  bool get compareModeEnabled => _compareModeEnabled;
  bool get lipstickCompareModeEnabled => _lipstickCompareModeEnabled;
  bool get jewelleryCompareModeEnabled => _jewelleryCompareModeEnabled;
  bool get showMyHandComparison => _showMyHandComparison;
  bool get showOriginalPhotoOnly => _showOriginalPhotoOnly;

  double opacityForCategory(TryOnCategory category) =>
      _makeupOpacity[category] ?? 0.55;

  String? photoPathFor(StudioPhotoZone zone) => _state.photoPaths[zone];

  /// Clothing try-on prioritizes Neck & Upper-Body photo, falling back to Face.
  String? get clothingPreviewPhotoPath =>
      photoPathFor(StudioPhotoZone.neck) ?? photoPathFor(StudioPhotoZone.face);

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
  StudioColourSwatch get compareLipstickSwatch =>
      swatchById(_compareLipstickId);
  StudioColourSwatch get selectedBlushSwatch => swatchById(_selectedBlushId);
  StudioColourSwatch get selectedEyeshadowSwatch =>
      swatchById(_selectedEyeshadowId);
  StudioColourSwatch get selectedNailSwatch => swatchById(_selectedNailId);
  StudioColourSwatch get selectedJewellerySwatch =>
      swatchById(_selectedJewelleryId);
  StudioColourSwatch get compareJewellerySwatch =>
      swatchById(_compareJewelleryId);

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

  FaceTryOnEngine _resolveFaceEngine() {
    if (_faceTryOnEngine != null) return _faceTryOnEngine!;
    _ownsFaceEngine = true;
    _faceTryOnEngine = MlKitFaceTryOnEngine();
    return _faceTryOnEngine!;
  }

  /// Lazily runs real on-device ML face contour detection for the active face
  /// photo (cached per path so switching shades stays instantaneous).
  Future<void> ensureFaceContoursLoaded() async {
    final facePath = photoPathFor(StudioPhotoZone.face);
    if (facePath == null || facePath.isEmpty) {
      if (_faceDetection.status != FaceDetectionStatus.noPhoto) {
        _analyzedFacePhotoPath = null;
        _faceDetection =
            const FaceDetectionResult(status: FaceDetectionStatus.noPhoto);
        notifyListeners();
      }
      return;
    }

    if (_analyzedFacePhotoPath == facePath &&
        (_faceDetection.status == FaceDetectionStatus.detected ||
            _faceDetection.status == FaceDetectionStatus.noFaceFound ||
            _faceDetection.status == FaceDetectionStatus.processing)) {
      return;
    }

    final token = ++_faceAnalysisToken;
    _analyzedFacePhotoPath = facePath;
    _faceDetection =
        const FaceDetectionResult(status: FaceDetectionStatus.processing);
    notifyListeners();

    final result = await _resolveFaceEngine().analyzeFacePhoto(facePath);
    if (token != _faceAnalysisToken) return;
    _faceDetection = result;
    notifyListeners();
  }

  Future<void> load() async {
    final rev = _mutationRevision;
    final loaded = await _repository.loadState();
    if (_mutationRevision != rev) return;
    _state = loaded;
    _manualShade = loaded.manualShade;
    _manualUndertone = loaded.manualUndertone;
    notifyListeners();
    if ((loaded.photoPaths[StudioPhotoZone.face] ?? '').isNotEmpty) {
      ensureFaceContoursLoaded();
    }
  }

  Future<void> _persist(SkinStudioPersistedState next) async {
    _mutationRevision++;
    _state = next;
    notifyListeners();
    await _repository.saveState(next);
  }

  void setAnalysisMethod(ColourAnalysisMethod method) {
    if (_analysisMethod == method) return;
    _analysisMethod = method;
    notifyListeners();
  }

  Future<void> setPhotoConsent(bool granted) async {
    await _persist(_state.copyWith(photoConsentGranted: granted));
  }

  Future<void> setPersistUploadedPhotos(bool persist) async {
    await _persist(_state.copyWith(persistUploadedPhotos: persist));
  }

  /// Captures or uploads a local photo for [zone] only after consent is granted.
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
      _showOriginalPhotoOnly = false;
      await _persist(_state.copyWith(photoPaths: updatedPhotos));
      if (zone == StudioPhotoZone.face) {
        _analyzedFacePhotoPath = null;
        ensureFaceContoursLoaded();
      }
      return null;
    } catch (_) {
      return 'Unable to access ${source == ImageSource.camera ? 'camera' : 'photo library'}. Please check device permissions and try again.';
    }
  }

  /// Removes an uploaded photograph cleanly and refreshes face contour state.
  Future<void> removePhoto(StudioPhotoZone zone) async {
    final updatedPhotos = Map<StudioPhotoZone, String>.from(_state.photoPaths)
      ..remove(zone);
    if (zone == StudioPhotoZone.face) {
      _analyzedFacePhotoPath = null;
      _faceAnalysisToken++;
      _faceDetection =
          const FaceDetectionResult(status: FaceDetectionStatus.noPhoto);
    }
    // If the user removed their last photo and has no manual selection, clear stale photo analysis
    final clearAnalysis = updatedPhotos.isEmpty && !hasManualSelection;
    await _persist(
      _state.copyWith(
        photoPaths: updatedPhotos,
        clearAnalysisResult: clearAnalysis,
      ),
    );
  }

  void selectManualShade(SkinShadeDepth shade) {
    _manualShade = shade;
    notifyListeners();
  }

  void selectManualUndertone(SkinUndertone undertone) {
    _manualUndertone = undertone;
    notifyListeners();
  }

  /// Analyses every uploaded photograph independently (Face, Hand, Neck) using
  /// on-device pixel sampling & ML cheek contours (never altering the photos).
  Future<SkinAnalysisResult?> analyzeUploadedPhotos() async {
    if (_state.photoPaths.isEmpty) return null;

    _isAnalyzingPhotos = true;
    notifyListeners();

    try {
      final facePath = _state.photoPaths[StudioPhotoZone.face];
      if (facePath != null && facePath.isNotEmpty) {
        await ensureFaceContoursLoaded();
      }

      final regionalResults = <RegionalSkinAnalysis>[];
      for (final zone in StudioPhotoZone.values) {
        final path = _state.photoPaths[zone];
        if (path == null || path.isEmpty) {
          regionalResults.add(
            RegionalSkinAnalysis(
              zone: zone,
              provided: false,
              confidence: AnalysisConfidence.low,
              characteristics: 'Not provided',
              guidanceNote:
                  'Optional — upload a ${zone.label.toLowerCase()} anytime for regional analysis.',
            ),
          );
          continue;
        }

        final analyzed = await _photoSkinAnalyzer.analyzePhoto(
          zone: zone,
          filePath: path,
          faceContours:
              zone == StudioPhotoZone.face ? _faceDetection.contours : null,
        );
        regionalResults.add(analyzed);
      }

      final result = analysisService.buildFromRegionalAndManual(
        regionalAnalyses: regionalResults,
        manualShade: _manualShade,
        manualUndertone: _manualUndertone,
      );
      await _persist(_state.copyWith(analysisResult: result));
      return result;
    } finally {
      _isAnalyzingPhotos = false;
      notifyListeners();
    }
  }

  /// Generates & persists a Personal Colour Profile from explicit manual selection.
  Future<SkinAnalysisResult?> applyManualSkinTone() async {
    final depth = _manualShade;
    final tone = _manualUndertone;
    if (depth == null || tone == null) return null;

    final result = analysisService.buildManualAnalysis(
      selectedShade: depth,
      selectedUndertone: tone,
    );
    await _persist(
      _state.copyWith(
        manualShade: depth,
        manualUndertone: tone,
        analysisResult: result,
      ),
    );
    return result;
  }

  void setActiveTryOnCategory(TryOnCategory category) {
    if (_activeTryOnCategory == category) return;
    _activeTryOnCategory = category;
    _showOriginalPhotoOnly = false;
    notifyListeners();
    if (category == TryOnCategory.lipstick ||
        category == TryOnCategory.blush ||
        category == TryOnCategory.eyeshadow) {
      ensureFaceContoursLoaded();
    }
  }

  void setCompareMode(bool enabled) {
    _compareModeEnabled = enabled;
    if (enabled) _showOriginalPhotoOnly = false;
    notifyListeners();
  }

  void setLipstickCompareMode(bool enabled) {
    _lipstickCompareModeEnabled = enabled;
    if (enabled) _showOriginalPhotoOnly = false;
    notifyListeners();
  }

  void setJewelleryCompareMode(bool enabled) {
    _jewelleryCompareModeEnabled = enabled;
    if (enabled) _showOriginalPhotoOnly = false;
    notifyListeners();
  }

  void setShowMyHandComparison(bool enabled) {
    _showMyHandComparison = enabled;
    notifyListeners();
  }

  /// Section 8: Toggle viewing the 100% untouched original photograph with zero overlays.
  void toggleResetOriginalPhoto() {
    _showOriginalPhotoOnly = !_showOriginalPhotoOnly;
    notifyListeners();
  }

  void setOpacityForCategory(TryOnCategory category, double value) {
    _makeupOpacity[category] = value.clamp(0.15, 0.85);
    _showOriginalPhotoOnly = false;
    notifyListeners();
  }

  void selectSwatch(StudioColourSwatch swatch, {bool asCompare = false}) {
    _showOriginalPhotoOnly = false;
    switch (swatch.category) {
      case TryOnCategory.clothing:
        if (asCompare) {
          _compareClothingId = swatch.id;
        } else {
          _selectedClothingId = swatch.id;
        }
      case TryOnCategory.lipstick:
        if (asCompare) {
          _compareLipstickId = swatch.id;
        } else {
          _selectedLipstickId = swatch.id;
        }
      case TryOnCategory.blush:
        _selectedBlushId = swatch.id;
      case TryOnCategory.eyeshadow:
        _selectedEyeshadowId = swatch.id;
      case TryOnCategory.nailPolish:
        _selectedNailId = swatch.id;
      case TryOnCategory.jewellery:
        if (asCompare) {
          _compareJewelleryId = swatch.id;
        } else {
          _selectedJewelleryId = swatch.id;
        }
    }
    notifyListeners();
  }

  /// Toggles favourite state for [swatchId] cleanly without duplicates.
  Future<bool> toggleSwatchSaved(String swatchId) async {
    final nextSaved = Set<String>.from(_state.savedSwatchIds);
    final bool isNowSaved;
    if (nextSaved.contains(swatchId)) {
      nextSaved.remove(swatchId);
      isNowSaved = false;
    } else {
      nextSaved.add(swatchId);
      isNowSaved = true;
    }
    await _persist(_state.copyWith(savedSwatchIds: nextSaved));
    return isNowSaved;
  }

  Future<void> saveCurrentCombination({String? customTitle}) async {
    final title = (customTitle != null && customTitle.trim().isNotEmpty)
        ? customTitle.trim()
        : '${selectedClothingSwatch.name} & ${selectedLipstickSwatch.name}';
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

  @override
  void dispose() {
    if (_ownsFaceEngine) {
      _faceTryOnEngine?.dispose();
    }
    super.dispose();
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
