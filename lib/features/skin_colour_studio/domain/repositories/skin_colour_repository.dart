import '../entities/skin_colour_entities.dart';

/// Repository contract for Skin & Colour Studio.
/// Structured asynchronously so local JSON persistence can later be synced
/// with a Node.js / Express.js REST backend without changing UI widgets.
abstract interface class SkinColourRepository {
  List<StudioColourSwatch> getColourCatalog();
  List<SkincareEducationTopic> getSkincareTopics();
  List<SkincareRoutineStep> getDefaultRoutineSteps();

  Future<SkinStudioPersistedState> loadState();
  Future<void> saveState(SkinStudioPersistedState state);
}
