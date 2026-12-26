/// The 5 core educational categories inside Module 6: Grooming & Beauty Coach.
enum GroomingCategory {
  makeup('makeup', 'Makeup', 'Everyday Makeup Academy'),
  hairstyles('hairstyles', 'Hairstyles', 'Hairstyle Studio'),
  skincare('skincare', 'Skincare', 'Skincare Coach'),
  homemadeMasks('homemade_masks', 'Gentle Masks', 'Homemade Face Mask Education'),
  personalGrooming('personal_grooming', 'Grooming', 'Personal Grooming');

  const GroomingCategory(this.apiKey, this.shortLabel, this.fullLabel);

  final String apiKey;
  final String shortLabel;
  final String fullLabel;

  static GroomingCategory fromApiKey(String key) {
    return GroomingCategory.values.firstWhere(
      (c) => c.apiKey == key,
      orElse: () => GroomingCategory.makeup,
    );
  }
}

/// Reusable grooming/beauty lesson entity (REST JSON-serializable).
class GroomingLesson {
  const GroomingLesson({
    required this.id,
    required this.category,
    required this.lessonNumber,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.estimatedMinutes,
    required this.requiredProducts,
    required this.steps,
    required this.safetyNote,
    required this.keyTip,
    this.tag,
  });

  factory GroomingLesson.fromJson(Map<String, dynamic> json) {
    return GroomingLesson(
      id: json['id'] as String,
      category: GroomingCategory.fromApiKey(json['category'] as String),
      lessonNumber: json['lessonNumber'] as int,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      imageAsset: json['imageAsset'] as String,
      estimatedMinutes: json['estimatedMinutes'] as int,
      requiredProducts:
          List<String>.from(json['requiredProducts'] as List<dynamic>),
      steps: List<String>.from(json['steps'] as List<dynamic>),
      safetyNote: json['safetyNote'] as String,
      keyTip: json['keyTip'] as String,
      tag: json['tag'] as String?,
    );
  }

  final String id;
  final GroomingCategory category;
  final int lessonNumber;
  final String title;
  final String subtitle;
  final String imageAsset;
  final int estimatedMinutes;
  final List<String> requiredProducts;
  final List<String> steps;
  final String safetyNote;
  final String keyTip;
  final String? tag;

  String get formattedNumber => lessonNumber.toString().padLeft(2, '0');
  String get durationLabel => '$estimatedMinutes min';

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category.apiKey,
        'lessonNumber': lessonNumber,
        'title': title,
        'subtitle': subtitle,
        'imageAsset': imageAsset,
        'estimatedMinutes': estimatedMinutes,
        'requiredProducts': requiredProducts,
        'steps': steps,
        'safetyNote': safetyNote,
        'keyTip': keyTip,
        'tag': tag,
      };
}

/// Savable beauty or grooming tip entity.
class BeautyTip {
  const BeautyTip({
    required this.id,
    required this.categoryLabel,
    required this.title,
    required this.content,
  });

  final String id;
  final String categoryLabel;
  final String title;
  final String content;
}

/// Interactive checklist item for Daily Grooming Checklists (Feature 7).
class GroomingChecklistItem {
  const GroomingChecklistItem({
    required this.id,
    required this.label,
    required this.detail,
  });

  final String id;
  final String label;
  final String detail;
}

/// Routine group for Daily Grooming Checklists.
class GroomingRoutine {
  const GroomingRoutine({
    required this.id,
    required this.title,
    required this.cadenceLabel,
    required this.subtitle,
    required this.items,
  });

  final String id;
  final String title;
  final String cadenceLabel;
  final String subtitle;
  final List<GroomingChecklistItem> items;
}
