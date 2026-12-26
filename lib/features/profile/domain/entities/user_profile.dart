/// Measurement unit preference for optional body measurements and height.
enum MeasurementUnit {
  cm('cm'),
  inches('inches');

  const MeasurementUnit(this.label);

  final String label;
  String get shortLabel => this == MeasurementUnit.cm ? 'cm' : 'in';

  static MeasurementUnit fromName(String? raw) {
    for (final unit in MeasurementUnit.values) {
      if (unit.name == raw || unit.label == raw) {
        return unit;
      }
    }
    return MeasurementUnit.cm;
  }
}

/// Optional body measurements strictly for garment styling guidance.
/// Never combined with weight, never auto-populated, and never used for
/// medical or attractiveness claims.
class BodyMeasurements {
  const BodyMeasurements({
    this.shoulder,
    this.bust,
    this.waist,
    this.hips,
  });

  factory BodyMeasurements.fromJson(Map<String, dynamic> json) {
    return BodyMeasurements(
      shoulder: (json['shoulder'] as num?)?.toDouble(),
      bust: (json['bust'] as num?)?.toDouble(),
      waist: (json['waist'] as num?)?.toDouble(),
      hips: (json['hips'] as num?)?.toDouble(),
    );
  }

  final double? shoulder;
  final double? bust;
  final double? waist;
  final double? hips;

  bool get hasAny =>
      shoulder != null || bust != null || waist != null || hips != null;

  bool get hasAllForProportionGuide =>
      shoulder != null && bust != null && waist != null && hips != null;

  /// Computes an approximate styling proportion guide using ONLY structural
  /// garment measurements (shoulder, bust, waist, hips) — never weight.
  ProportionGuideResult? computeStylingGuide() {
    if (!hasAllForProportionGuide) return null;

    final s = shoulder!;
    final b = bust!;
    final w = waist!;
    final h = hips!;
    final upper = s > b ? s : b;
    final waistToUpperRatio = w / upper;
    final waistToHipRatio = w / h;
    final upperToHipRatio = upper / h;

    if (waistToUpperRatio <= 0.78 &&
        waistToHipRatio <= 0.78 &&
        (upperToHipRatio >= 0.92 && upperToHipRatio <= 1.08)) {
      return const ProportionGuideResult(
        category: 'Balanced Defined-Waist Silhouette',
        stylingTip:
            'Tailored wrap dresses, softly cinched blazers, and high-waisted fluid trousers highlight natural balance.',
      );
    }

    if (upperToHipRatio < 0.92) {
      return const ProportionGuideResult(
        category: 'Lower-Accentuated Silhouette',
        stylingTip:
            'Structured shoulders, boat or square necklines, and fluid A-line skirts create effortless upper-to-lower harmony.',
      );
    }

    if (upperToHipRatio > 1.08) {
      return const ProportionGuideResult(
        category: 'Structured-Shoulder Silhouette',
        stylingTip:
            'Softly draped V-necklines, pleated midi skirts, and wide-leg tailoring add graceful movement to the lower line.',
      );
    }

    return const ProportionGuideResult(
      category: 'Clean Column Silhouette',
      stylingTip:
          'Monochrome layering, belted coats, and bias-cut silks bring refined dimension and quiet polish.',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shoulder': shoulder,
      'bust': bust,
      'waist': waist,
      'hips': hips,
    };
  }

  BodyMeasurements copyWith({
    double? shoulder,
    double? bust,
    double? waist,
    double? hips,
    bool clearShoulder = false,
    bool clearBust = false,
    bool clearWaist = false,
    bool clearHips = false,
  }) {
    return BodyMeasurements(
      shoulder: clearShoulder ? null : (shoulder ?? this.shoulder),
      bust: clearBust ? null : (bust ?? this.bust),
      waist: clearWaist ? null : (waist ?? this.waist),
      hips: clearHips ? null : (hips ?? this.hips),
    );
  }
}

/// Approximate styling proportion category with mandatory non-medical disclaimer.
class ProportionGuideResult {
  const ProportionGuideResult({
    required this.category,
    required this.stylingTip,
  });

  static const String disclaimer =
      'Approximate styling guide only — derived solely from optional garment ratios (never weight), not a medical or attractiveness assessment.';

  final String category;
  final String stylingTip;
}

/// Domain entity representing the user's HerPresence profile and preferences.
/// Structured with JSON serialization for local persistence and future
/// Node.js / Express.js REST API integration.
class UserProfile {
  const UserProfile({
    this.fullName = '',
    this.email = '',
    this.age,
    this.height,
    this.weightKg,
    this.location,
    this.preferredLanguage = 'English',
    this.measurementUnit = MeasurementUnit.cm,
    this.measurements = const BodyMeasurements(),
    this.stylePreferences = const [],
    this.developmentGoals = const [],
    this.memberSince = 'Autumn 2026',
    this.dayStreak = 0,
    this.completedLessons = 0,
    this.poiseScore = 0,
    this.savedLooksCount = 0,
    this.savedLessonsCount = 0,
    this.showOptionalPhoto = false,
    this.showPrivateMetricsOnSummary = false,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final measurementsJson = json['measurements'];
    return UserProfile(
      fullName: (json['fullName'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      age: (json['age'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toDouble(),
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      location: json['location'] as String?,
      preferredLanguage: (json['preferredLanguage'] as String?) ?? 'English',
      measurementUnit:
          MeasurementUnit.fromName(json['measurementUnit'] as String?),
      measurements: measurementsJson is Map<String, dynamic>
          ? BodyMeasurements.fromJson(measurementsJson)
          : const BodyMeasurements(),
      stylePreferences: (json['stylePreferences'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      developmentGoals: (json['developmentGoals'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      memberSince: (json['memberSince'] as String?) ?? 'Autumn 2026',
      dayStreak: (json['dayStreak'] as num?)?.toInt() ?? 0,
      completedLessons: (json['completedLessons'] as num?)?.toInt() ?? 0,
      poiseScore: (json['poiseScore'] as num?)?.toInt() ?? 0,
      savedLooksCount: (json['savedLooksCount'] as num?)?.toInt() ?? 0,
      savedLessonsCount: (json['savedLessonsCount'] as num?)?.toInt() ?? 0,
      showOptionalPhoto: (json['showOptionalPhoto'] as bool?) ?? false,
      showPrivateMetricsOnSummary:
          (json['showPrivateMetricsOnSummary'] as bool?) ?? false,
    );
  }

  /// Clean default profile with no hardcoded placeholder user identity or
  /// pre-populated measurements.
  static const UserProfile empty = UserProfile();

  static const String notProvidedLabel = 'Not provided';

  // Personal Information
  final String fullName;
  final String email;
  final int? age;
  final double? height;
  final double? weightKg;
  final String? location;
  final String preferredLanguage;

  // Optional Body Measurements
  final MeasurementUnit measurementUnit;
  final BodyMeasurements measurements;

  // Multi-select Preferences & Goals
  final List<String> stylePreferences;
  final List<String> developmentGoals;

  // Profile Summary Stats & Privacy Preferences
  final String memberSince;
  final int dayStreak;
  final int completedLessons;
  final int poiseScore;
  final int savedLooksCount;
  final int savedLessonsCount;
  final bool showOptionalPhoto;
  final bool showPrivateMetricsOnSummary;

  static const List<String> availableLanguages = [
    'English',
    'Hindi',
    'Punjabi',
    'French',
    'Spanish',
    'Arabic',
  ];

  static const List<String> availableStylePreferences = [
    'Western',
    'Traditional Indian',
    'Formal',
    'Casual',
    'Party wear',
    'Smart casual',
  ];

  static const List<String> availableDevelopmentGoals = [
    'Improve dressing sense',
    'Improve walking style',
    'Improve sitting posture',
    'Improve communication',
    'Improve public confidence',
    'Improve grooming',
    'Develop professional personality',
  ];

  String get displayName =>
      fullName.trim().isNotEmpty ? fullName.trim() : 'HerPresence Member';

  String get firstName {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    return parts.isEmpty ? '' : parts.first;
  }

  String get greetingTitle =>
      firstName.isNotEmpty ? 'Good morning, $firstName' : 'Good morning';

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'HP';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get formattedEmail =>
      email.trim().isNotEmpty ? email.trim() : notProvidedLabel;

  String get formattedLocation =>
      (location != null && location!.trim().isNotEmpty)
          ? location!.trim()
          : notProvidedLabel;

  String get formattedAge => age != null ? '$age yrs' : notProvidedLabel;

  String get formattedHeight {
    final value = height;
    if (value == null) return notProvidedLabel;
    final isWhole = value == value.roundToDouble();
    final valueText =
        isWhole ? value.toInt().toString() : value.toStringAsFixed(1);
    return '$valueText ${measurementUnit.shortLabel}';
  }

  String get formattedWeight {
    final value = weightKg;
    if (value == null) return notProvidedLabel;
    final isWhole = value == value.roundToDouble();
    final valueText =
        isWhole ? value.toInt().toString() : value.toStringAsFixed(1);
    return '$valueText kg';
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'age': age,
      'height': height,
      'weightKg': weightKg,
      'location': location,
      'preferredLanguage': preferredLanguage,
      'measurementUnit': measurementUnit.name,
      'measurements': measurements.toJson(),
      'stylePreferences': stylePreferences,
      'developmentGoals': developmentGoals,
      'memberSince': memberSince,
      'dayStreak': dayStreak,
      'completedLessons': completedLessons,
      'poiseScore': poiseScore,
      'savedLooksCount': savedLooksCount,
      'savedLessonsCount': savedLessonsCount,
      'showOptionalPhoto': showOptionalPhoto,
      'showPrivateMetricsOnSummary': showPrivateMetricsOnSummary,
    };
  }

  UserProfile copyWith({
    String? fullName,
    String? email,
    int? age,
    bool clearAge = false,
    double? height,
    bool clearHeight = false,
    double? weightKg,
    bool clearWeight = false,
    String? location,
    bool clearLocation = false,
    String? preferredLanguage,
    MeasurementUnit? measurementUnit,
    BodyMeasurements? measurements,
    List<String>? stylePreferences,
    List<String>? developmentGoals,
    String? memberSince,
    int? dayStreak,
    int? completedLessons,
    int? poiseScore,
    int? savedLooksCount,
    int? savedLessonsCount,
    bool? showOptionalPhoto,
    bool? showPrivateMetricsOnSummary,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      age: clearAge ? null : (age ?? this.age),
      height: clearHeight ? null : (height ?? this.height),
      weightKg: clearWeight ? null : (weightKg ?? this.weightKg),
      location: clearLocation ? null : (location ?? this.location),
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      measurementUnit: measurementUnit ?? this.measurementUnit,
      measurements: measurements ?? this.measurements,
      stylePreferences: stylePreferences ?? this.stylePreferences,
      developmentGoals: developmentGoals ?? this.developmentGoals,
      memberSince: memberSince ?? this.memberSince,
      dayStreak: dayStreak ?? this.dayStreak,
      completedLessons: completedLessons ?? this.completedLessons,
      poiseScore: poiseScore ?? this.poiseScore,
      savedLooksCount: savedLooksCount ?? this.savedLooksCount,
      savedLessonsCount: savedLessonsCount ?? this.savedLessonsCount,
      showOptionalPhoto: showOptionalPhoto ?? this.showOptionalPhoto,
      showPrivateMetricsOnSummary:
          showPrivateMetricsOnSummary ?? this.showPrivateMetricsOnSummary,
    );
  }
}
