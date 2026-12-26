import '../../../profile/domain/entities/user_profile.dart';
import '../entities/presence_entities.dart';

/// Pure domain service implementing Context-Aware Coaching and personalized
/// recommendations for Presence Academy.
///
/// Strictly filters out irrelevant clothing or occasion lessons so a user
/// preparing for a Job Interview in Western Formal never sees Saree Pleats,
/// and a user attending a Family Gathering in a Saree never sees Jeans lessons.
class PresenceRecommendationService {
  const PresenceRecommendationService();

  /// Builds a curated, ordered coaching plan matching BOTH the selected
  /// [occasion] and [clothing] context.
  ContextCoachingPlan buildContextPlan({
    required PresenceOccasion occasion,
    required PresenceClothing clothing,
    required List<PresenceLesson> allLessons,
    required List<HabitToAvoidItem> allHabits,
  }) {
    final relevant = allLessons.where((lesson) {
      final hasClothingConstraint = lesson.clothingTypes.isNotEmpty;
      final hasOccasionConstraint = lesson.occasions.isNotEmpty;

      final clothingMatches =
          !hasClothingConstraint || lesson.clothingTypes.contains(clothing);
      final occasionMatches =
          !hasOccasionConstraint || lesson.occasions.contains(occasion);

      // Must satisfy clothing compatibility AND match either the chosen
      // occasion or be a directly matched clothing-specific movement lesson.
      if (!clothingMatches) return false;
      if (occasionMatches) return true;

      return hasClothingConstraint &&
          lesson.clothingTypes.contains(clothing) &&
          (lesson.category == PresenceCategory.sittingStyle ||
              lesson.category == PresenceCategory.walkingStyle);
    }).toList()
      ..sort((a, b) {
        final exactA = _relevanceScore(a, occasion, clothing);
        final exactB = _relevanceScore(b, occasion, clothing);
        if (a.contextOrder != b.contextOrder) {
          return a.contextOrder.compareTo(b.contextOrder);
        }
        return exactB.compareTo(exactA);
      });

    final relevantHabits = allHabits.where((habit) {
      final occasionMatch =
          habit.occasions.isEmpty || habit.occasions.contains(occasion);
      final clothingMatch =
          habit.clothingTypes.isEmpty || habit.clothingTypes.contains(clothing);
      return occasionMatch && clothingMatch;
    }).toList();

    return ContextCoachingPlan(
      occasion: occasion,
      clothing: clothing,
      headline: '${occasion.label} · ${clothing.label}',
      summary: _buildPlanSummary(occasion, clothing),
      relevantLessons: relevant,
      habitsToAvoid: relevantHabits,
    );
  }

  int _relevanceScore(
    PresenceLesson lesson,
    PresenceOccasion occasion,
    PresenceClothing clothing,
  ) {
    var score = 0;
    if (lesson.occasions.contains(occasion)) score += 3;
    if (lesson.clothingTypes.contains(clothing)) score += 3;
    if (lesson.clothingTypes.length == 1 &&
        lesson.clothingTypes.contains(clothing)) {
      score += 2;
    }
    return score;
  }

  String _buildPlanSummary(
    PresenceOccasion occasion,
    PresenceClothing clothing,
  ) {
    return 'Focused coaching for your ${occasion.label.toLowerCase()} in ${clothing.label.toLowerCase()}: entering calmly, comfortable movement and posture, natural expressions, and poised conversation.';
  }

  /// Selects top recommended lessons for the Presence Academy Home screen using
  /// saved user preferences and optional profile style/goal preferences.
  List<PresenceLesson> buildRecommendedForYou({
    required List<PresenceLesson> allLessons,
    required PresencePersistedState progress,
    UserProfile? profile,
    int limit = 4,
  }) {
    final preferredClothing = <PresenceClothing>{...progress.preferredClothing};
    if (profile != null) {
      if (profile.stylePreferences.contains('Traditional Indian')) {
        preferredClothing.addAll([
          PresenceClothing.saree,
          PresenceClothing.salwarKameez,
        ]);
      }
      if (profile.stylePreferences.contains('Formal')) {
        preferredClothing.add(PresenceClothing.westernFormal);
      }
      if (profile.stylePreferences.contains('Western') ||
          profile.stylePreferences.contains('Casual')) {
        preferredClothing.add(PresenceClothing.westernCasual);
      }
    }

    final scored = allLessons
        .where((l) => !progress.completedLessonIds.contains(l.id))
        .toList()
      ..sort((a, b) {
        final scoreA = _personalScore(a, progress, preferredClothing);
        final scoreB = _personalScore(b, progress, preferredClothing);
        return scoreB.compareTo(scoreA);
      });

    final result = scored.take(limit).toList();
    if (result.isEmpty) {
      return allLessons.take(limit).toList();
    }
    return result;
  }

  int _personalScore(
    PresenceLesson lesson,
    PresencePersistedState progress,
    Set<PresenceClothing> preferredClothing,
  ) {
    var score = 0;
    for (final occ in progress.preferredOccasions) {
      if (lesson.occasions.contains(occ)) score += 3;
    }
    for (final cloth in preferredClothing) {
      if (lesson.clothingTypes.contains(cloth)) score += 2;
    }
    if (progress.savedLessonIds.contains(lesson.id)) score += 1;
    return score;
  }
}
