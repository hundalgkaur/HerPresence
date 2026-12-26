/// The 4 core curriculum tracks inside Module 5: Communication Coach.
enum CommunicationTrack {
  speakWithConfidence(
    'speak_with_confidence',
    'Confidence',
    'Speak with Confidence',
  ),
  professional(
    'professional',
    'Professional',
    'Professional Communication',
  ),
  social(
    'social',
    'Social',
    'Social Communication',
  ),
  speakAndListen(
    'speak_and_listen',
    'Speak & Listen',
    'When to Speak & When to Listen',
  );

  const CommunicationTrack(this.apiKey, this.shortLabel, this.fullLabel);

  final String apiKey;
  final String shortLabel;
  final String fullLabel;

  static CommunicationTrack fromApiKey(String key) {
    return CommunicationTrack.values.firstWhere(
      (t) => t.apiKey == key,
      orElse: () => CommunicationTrack.speakWithConfidence,
    );
  }
}

/// Daily communication tip shown on the Communication Dashboard.
class DailyCommunicationTip {
  const DailyCommunicationTip({
    required this.title,
    required this.promptQuote,
    required this.guidance,
    required this.scenarioLabel,
  });

  final String title;
  final String promptQuote;
  final String guidance;
  final String scenarioLabel;
}

/// Structured communication lesson entity (REST JSON-serializable).
class CommunicationLesson {
  const CommunicationLesson({
    required this.id,
    required this.track,
    required this.lessonNumber,
    required this.title,
    required this.summary,
    required this.durationMinutes,
    required this.keyPrinciples,
    required this.realWorldExample,
    required this.phraseTemplates,
    required this.practicePrompt,
    required this.authenticityNote,
  });

  factory CommunicationLesson.fromJson(Map<String, dynamic> json) {
    return CommunicationLesson(
      id: json['id'] as String,
      track: CommunicationTrack.fromApiKey(json['track'] as String),
      lessonNumber: json['lessonNumber'] as int,
      title: json['title'] as String,
      summary: json['summary'] as String,
      durationMinutes: json['durationMinutes'] as int,
      keyPrinciples: List<String>.from(json['keyPrinciples'] as List<dynamic>),
      realWorldExample: json['realWorldExample'] as String,
      phraseTemplates:
          List<String>.from(json['phraseTemplates'] as List<dynamic>),
      practicePrompt: json['practicePrompt'] as String,
      authenticityNote: json['authenticityNote'] as String,
    );
  }

  final String id;
  final CommunicationTrack track;
  final int lessonNumber;
  final String title;
  final String summary;
  final int durationMinutes;
  final List<String> keyPrinciples;
  final String realWorldExample;
  final List<String> phraseTemplates;
  final String practicePrompt;
  final String authenticityNote;

  String get formattedNumber => lessonNumber.toString().padLeft(2, '0');
  String get durationLabel => '$durationMinutes min';

  Map<String, dynamic> toJson() => {
        'id': id,
        'track': track.apiKey,
        'lessonNumber': lessonNumber,
        'title': title,
        'summary': summary,
        'durationMinutes': durationMinutes,
        'keyPrinciples': keyPrinciples,
        'realWorldExample': realWorldExample,
        'phraseTemplates': phraseTemplates,
        'practicePrompt': practicePrompt,
        'authenticityNote': authenticityNote,
      };
}

/// Selectable response inside the interactive Conversation Simulator.
class ConversationResponseOption {
  const ConversationResponseOption({
    required this.id,
    required this.responseText,
    required this.communicationStyle,
    required this.isRecommended,
    required this.explanation,
  });

  final String id;
  final String responseText;
  final String communicationStyle;
  final bool isRecommended;
  final String explanation;
}

/// Feature 6: Interactive scenario-based conversation practice.
class ConversationScenario {
  const ConversationScenario({
    required this.id,
    required this.title,
    required this.categoryTag,
    required this.context,
    required this.speakerLine,
    required this.options,
  });

  final String id;
  final String title;
  final String categoryTag;
  final String context;
  final String speakerLine;
  final List<ConversationResponseOption> options;
}

/// Feature 7: Daily speaking challenge activity.
class SpeakingChallenge {
  const SpeakingChallenge({
    required this.id,
    required this.title,
    required this.prompt,
    required this.suggestedSeconds,
    required this.deliveryTips,
    required this.sampleOpening,
  });

  final String id;
  final String title;
  final String prompt;
  final int suggestedSeconds;
  final List<String> deliveryTips;
  final String sampleOpening;

  String get durationLabel {
    final mins = (suggestedSeconds / 60).ceil();
    return '$mins min';
  }
}
