import '../../domain/entities/challenge_entities.dart';

/// Grounded, realistic local catalog for Module 7:
/// - Daily Motivational Message
/// - Structured 30-Day Confidence Programme (Days 1–30 across 12 themes)
/// - 7 Daily Confidence Tasks
/// - 18 Daily Affirmations across 6 categories
abstract final class LocalChallengesMockData {
  static const String dailyMotivationalMessage =
      'Quiet confidence grows through small, repeatable choices—one calm pause, one honest sentence, and one kind boundary at a time.';

  static const List<ConfidenceDayChallenge> thirtyDayProgramme = [
    // Week 1: Self-awareness, Personal strengths & Positive self-talk
    ConfidenceDayChallenge(
      dayNumber: 1,
      theme: 'Self-awareness',
      title: 'Notice Your Baseline Energy',
      explanation:
          'Confidence begins with honest observation rather than self-criticism. Recognizing when you feel calm or tense gives you clarity.',
      practicalActivity:
          'Check in twice today and jot down one situation where you felt at ease and one where your shoulders tensed.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 2,
      theme: 'Personal strengths',
      title: 'Name Three Everyday Strengths',
      explanation:
          'We often overlook our steadiness, empathy, or reliability because they feel ordinary to us.',
      practicalActivity:
          'Write down three strengths friends or colleagues rely on you for, plus one recent example of each.',
      durationMinutes: 6,
    ),
    ConfidenceDayChallenge(
      dayNumber: 3,
      theme: 'Positive self-talk',
      title: 'Replace Harsh Inner Critique',
      explanation:
          'Harsh self-talk drains composure; realistic, encouraging self-talk helps you learn steadily without spiraling.',
      practicalActivity:
          'Catch one self-critical thought today and reframe it the way you would speak to a respected friend.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 4,
      theme: 'Comfortable body language',
      title: 'The Morning Collarbone Reset',
      explanation:
          'Relaxing your jaw and shoulders sends an immediate calming signal to both your mind and the room.',
      practicalActivity:
          'Do three slow shoulder rolls and rest your hands comfortably uncrossed during one conversation today.',
      durationMinutes: 4,
    ),
    ConfidenceDayChallenge(
      dayNumber: 5,
      theme: 'Confident walking',
      title: 'Unhurried Entrance',
      explanation:
          'Pausing briefly at a doorway shifts your pace from rushed to composed before you even speak.',
      practicalActivity:
          'Pause at the doorway, breathe softly, and make warm eye contact before stepping into your next room.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 6,
      theme: 'Speaking practice',
      title: 'Crisp Sentence Endings',
      explanation:
          'Finishing sentences cleanly at steady volume helps listeners absorb your ideas effortlessly.',
      practicalActivity:
          'Read three sentences aloud in the morning, pausing half a second at every period.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 7,
      theme: 'Building self-respect',
      title: 'Keep One Small Promise to Yourself',
      explanation:
          'Self-trust grows steadily when you honor small personal commitments, like a five-minute walk or early rest.',
      practicalActivity:
          'Choose one realistic 10-minute commitment for yourself today and follow through calmly.',
      durationMinutes: 10,
    ),

    // Week 2: Walking, Body Language, Speaking & Social Ease
    ConfidenceDayChallenge(
      dayNumber: 8,
      theme: 'Self-awareness',
      title: 'Identify Your Comfort Triggers',
      explanation:
          'Knowing what helps you feel grounded—like arriving 5 minutes early or wearing breathable fabrics—removes avoidable stress.',
      practicalActivity:
          'List two small habits that make busy mornings feel calmer and apply one tomorrow.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 9,
      theme: 'Confident walking',
      title: 'Five-Minute Measured Stride',
      explanation:
          'Slowing your walking tempo by 10% steadies breathing and conveys relaxed self-assurance.',
      practicalActivity:
          'Walk for five minutes indoors or outdoors matching three even steps per breath.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 10,
      theme: 'Comfortable body language',
      title: 'Grounded Seated Poise',
      explanation:
          'Feeling both feet supported and your back resting comfortably keeps your voice steady during discussions.',
      practicalActivity:
          'Notice your seated posture during one work call or meal and adjust gently for comfort.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 11,
      theme: 'Speaking practice',
      title: 'The Two-Second Pause',
      explanation:
          'Pausing two seconds before answering shows thoughtful composure and reduces filler words naturally.',
      practicalActivity:
          'Practice taking one quiet breath before replying to two questions today.',
      durationMinutes: 4,
    ),
    ConfidenceDayChallenge(
      dayNumber: 12,
      theme: 'Social interaction',
      title: 'Warm Everyday Greeting',
      explanation:
          'Offering a relaxed hello and natural eye contact builds social comfort through low-pressure repetition.',
      practicalActivity:
          'Greet a barista, neighbour, or colleague warmly using their name if you know it.',
      durationMinutes: 3,
    ),
    ConfidenceDayChallenge(
      dayNumber: 13,
      theme: 'Personal strengths',
      title: 'Accept a Compliment Gracefully',
      explanation:
          'Receiving appreciation without shrinking honors both your effort and the person speaking.',
      practicalActivity:
          'Practice saying "Thank you—that is very kind of you to say" aloud, and use it whenever praised.',
      durationMinutes: 3,
    ),
    ConfidenceDayChallenge(
      dayNumber: 14,
      theme: 'Positive self-talk',
      title: 'Progress Over Perfection Review',
      explanation:
          'Sustainable personal growth happens through steady repetition, never overnight perfection.',
      practicalActivity:
          'Write two honest wins from the past week in your Personal Growth Journal.',
      durationMinutes: 6,
    ),

    // Week 3: Professional Communication, Boundaries & Criticism
    ConfidenceDayChallenge(
      dayNumber: 15,
      theme: 'Professional communication',
      title: 'Headline-First Update',
      explanation:
          'Starting work updates with your key conclusion makes your communication crisp and executive.',
      practicalActivity:
          'Draft or deliver one work message today starting with the main takeaway in sentence one.',
      durationMinutes: 6,
    ),
    ConfidenceDayChallenge(
      dayNumber: 16,
      theme: 'Professional communication',
      title: 'Speak Early in a Meeting',
      explanation:
          'Contributing a brief clarifying question or observation early makes participating much easier.',
      practicalActivity:
          'Prepare one thoughtful question before your next meeting or group discussion.',
      durationMinutes: 6,
    ),
    ConfidenceDayChallenge(
      dayNumber: 17,
      theme: 'Personal boundaries',
      title: 'Drop One Unnecessary Apology',
      explanation:
          'Swapping "Sorry for the delay" with "Thank you for your patience" keeps warmth high and self-respect intact.',
      practicalActivity:
          'Review two messages before sending today and replace any unnecessary "sorry" with appreciation.',
      durationMinutes: 4,
    ),
    ConfidenceDayChallenge(
      dayNumber: 18,
      theme: 'Personal boundaries',
      title: 'Decline Without Over-Explaining',
      explanation:
          'A polite, concise "no" respects both your bandwidth and the other person’s time.',
      practicalActivity:
          'Rehearse a calm 12-word decline phrase aloud so it feels natural when needed.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 19,
      theme: 'Handling criticism',
      title: 'Separate Work From Worth',
      explanation:
          'Constructive feedback points to an adjustable detail—not a judgment on who you are.',
      practicalActivity:
          'Recall one past piece of feedback and write one useful lesson you gained from it neutrally.',
      durationMinutes: 6,
    ),
    ConfidenceDayChallenge(
      dayNumber: 20,
      theme: 'Social interaction',
      title: 'Ask an Open-Ended Question',
      explanation:
          'Curious "What" and "How" questions ease social pressure and spark authentic conversation.',
      practicalActivity:
          'Ask one genuine open-ended question to a friend or teammate today and listen closely.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 21,
      theme: 'Building self-respect',
      title: 'Protect a Quiet Recharge Block',
      explanation:
          'Rested presence is calmer and clearer than exhausted hustle.',
      practicalActivity:
          'Set aside 15 phone-free minutes today purely to breathe, stretch, or enjoy tea.',
      durationMinutes: 15,
    ),

    // Week 4: Uncomfortable Situations, Integration & Self-Respect
    ConfidenceDayChallenge(
      dayNumber: 22,
      theme: 'Managing uncomfortable situations',
      title: 'Stay Calm During Silence',
      explanation:
          'A brief conversational lull is completely normal—staying relaxed puts everyone else at ease.',
      practicalActivity:
          'Let a three-second silence sit naturally in one conversation today without rushing to fill it.',
      durationMinutes: 4,
    ),
    ConfidenceDayChallenge(
      dayNumber: 23,
      theme: 'Managing uncomfortable situations',
      title: 'Prepare a Graceful Redirect',
      explanation:
          'Having one calm boundary phrase ready makes intrusive or unexpected questions much easier to handle.',
      practicalActivity:
          'Practice saying: "I prefer to keep that private, thanks for understanding—how has your week been?"',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 24,
      theme: 'Speaking practice',
      title: 'Two-Minute Clear Explanation',
      explanation:
          'Speaking steadily for two uninterrupted minutes builds vocal comfort and structured thinking.',
      practicalActivity:
          'Explain a topic you enjoy for two minutes aloud using clear signposts (First, Second, Finally).',
      durationMinutes: 4,
    ),
    ConfidenceDayChallenge(
      dayNumber: 25,
      theme: 'Handling criticism',
      title: 'Respond With Calm Curiosity',
      explanation:
          'Asking "Could you share one example?" transforms tense feedback into collaborative clarity.',
      practicalActivity:
          'Practice two calm feedback-response phrases aloud at a relaxed pace.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 26,
      theme: 'Professional communication',
      title: 'Voice a Respectful Perspective',
      explanation:
          'Sharing a thoughtful opinion—even when different—demonstrates integrity and quiet leadership.',
      practicalActivity:
          'Offer one constructive preference or suggestion in a team or family decision today.',
      durationMinutes: 6,
    ),
    ConfidenceDayChallenge(
      dayNumber: 27,
      theme: 'Comfortable body language',
      title: 'Open Gestures While Speaking',
      explanation:
          'Relaxed, visible hand movements reinforce sincerity and keep your shoulders loose.',
      practicalActivity:
          'Practice introducing yourself in front of a mirror using calm, unhurried hand gestures.',
      durationMinutes: 5,
    ),
    ConfidenceDayChallenge(
      dayNumber: 28,
      theme: 'Social interaction',
      title: 'Gracious Conversation Close',
      explanation:
          'Ending chats warmly helps you navigate events smoothly without feeling stuck or abrupt.',
      practicalActivity:
          'Close one phone call or conversation today with genuine warmth and a clear goodbye.',
      durationMinutes: 4,
    ),
    ConfidenceDayChallenge(
      dayNumber: 29,
      theme: 'Self-awareness',
      title: 'Notice What Changed This Month',
      explanation:
          'Real growth is subtle—notice how small pauses, posture resets, and boundaries feel easier now.',
      practicalActivity:
          'Write a brief reflection in your journal noting two habits you want to carry forward.',
      durationMinutes: 7,
    ),
    ConfidenceDayChallenge(
      dayNumber: 30,
      theme: 'Building self-respect',
      title: 'Craft Your Personal Presence Ritual',
      explanation:
          'Confidence is not a finish line—it is a gentle daily practice you can return to anytime.',
      practicalActivity:
          'Pick your favourite 5-minute combination of walking, breathing, and speaking habits as your ongoing ritual.',
      durationMinutes: 8,
    ),
  ];

  // Feature 3: All 7 Required Daily Confidence Tasks
  static const List<DailyConfidenceTask> dailyTasks = [
    DailyConfidenceTask(
      id: 'task_mirror_practice',
      title: 'Mirror practice',
      category: 'Presence',
      description:
          'Relax your jaw and shoulders and practice warm, calm eye contact for 2 minutes.',
      durationMinutes: 3,
      points: 10,
    ),
    DailyConfidenceTask(
      id: 'task_self_introduction',
      title: 'Self-introduction',
      category: 'Voice',
      description:
          'Deliver a crisp, unhurried 30-second introduction stating your name and focus clearly.',
      durationMinutes: 3,
      points: 10,
    ),
    DailyConfidenceTask(
      id: 'task_speak_two_minutes',
      title: 'Speaking for two minutes',
      category: 'Fluency',
      description:
          'Speak steadily for two minutes on a familiar topic using natural pauses instead of fillers.',
      durationMinutes: 4,
      points: 15,
    ),
    DailyConfidenceTask(
      id: 'task_walking_practice',
      title: 'Walking practice',
      category: 'Posture',
      description:
          'Practice a calm, comfortable heel-to-toe stride with level gaze and soft arm swing.',
      durationMinutes: 5,
      points: 15,
    ),
    DailyConfidenceTask(
      id: 'task_positive_reflection',
      title: 'Positive self-reflection',
      category: 'Mindset',
      description:
          'Acknowledge one thoughtful choice you made today without minimizing your effort.',
      durationMinutes: 3,
      points: 10,
    ),
    DailyConfidenceTask(
      id: 'task_social_interaction',
      title: 'Social interaction practice',
      category: 'Connection',
      description:
          'Initiate one warm greeting or open-ended question with someone you meet today.',
      durationMinutes: 5,
      points: 15,
    ),
    DailyConfidenceTask(
      id: 'task_professional_communication',
      title: 'Professional communication practice',
      category: 'Career',
      description:
          'Share one concise, headline-first update or polite boundary in a work conversation.',
      durationMinutes: 5,
      points: 15,
    ),
  ];

  // Feature 5: 18 Daily Affirmations across all 6 Required Categories
  static const List<AffirmationItem> affirmations = [
    // Self-respect
    AffirmationItem(
      id: 'aff_sr_1',
      category: AffirmationCategory.selfRespect,
      text:
          'I treat myself with the same patience, dignity, and respect I offer others.',
    ),
    AffirmationItem(
      id: 'aff_sr_2',
      category: AffirmationCategory.selfRespect,
      text: 'My time, energy, and peace are worthy of thoughtful care.',
    ),
    AffirmationItem(
      id: 'aff_sr_3',
      category: AffirmationCategory.selfRespect,
      text: 'Keeping small promises to myself strengthens my quiet self-trust.',
    ),

    // Personal confidence
    AffirmationItem(
      id: 'aff_pc_1',
      category: AffirmationCategory.personalConfidence,
      text: 'I do not need to rush or perform to hold calm space in any room.',
    ),
    AffirmationItem(
      id: 'aff_pc_2',
      category: AffirmationCategory.personalConfidence,
      text: 'Every small, steady step I take builds grounded confidence.',
    ),
    AffirmationItem(
      id: 'aff_pc_3',
      category: AffirmationCategory.personalConfidence,
      text: 'I am allowed to learn in public without expecting perfection.',
    ),

    // Communication
    AffirmationItem(
      id: 'aff_cm_1',
      category: AffirmationCategory.communication,
      text: 'My voice deserves a calm pace and clear sentence endings.',
    ),
    AffirmationItem(
      id: 'aff_cm_2',
      category: AffirmationCategory.communication,
      text: 'I can listen with genuine warmth and express my own views honestly.',
    ),
    AffirmationItem(
      id: 'aff_cm_3',
      category: AffirmationCategory.communication,
      text: 'A two-second pause gives my words clarity and poise.',
    ),

    // Self-acceptance
    AffirmationItem(
      id: 'aff_sa_1',
      category: AffirmationCategory.selfAcceptance,
      text: 'I honour my comfort, natural presence, and personal rhythm today.',
    ),
    AffirmationItem(
      id: 'aff_sa_2',
      category: AffirmationCategory.selfAcceptance,
      text: 'Growth is about feeling more like myself, not becoming someone else.',
    ),
    AffirmationItem(
      id: 'aff_sa_3',
      category: AffirmationCategory.selfAcceptance,
      text: 'I release unrealistic comparisons and appreciate how far I have come.',
    ),

    // Professional growth
    AffirmationItem(
      id: 'aff_pg_1',
      category: AffirmationCategory.professionalGrowth,
      text: 'My perspective brings thoughtful clarity and value to my team.',
    ),
    AffirmationItem(
      id: 'aff_pg_2',
      category: AffirmationCategory.professionalGrowth,
      text: 'Constructive feedback is useful information, never a verdict on my worth.',
    ),
    AffirmationItem(
      id: 'aff_pg_3',
      category: AffirmationCategory.professionalGrowth,
      text: 'I communicate priorities clearly and lead through calm reliability.',
    ),

    // Personal boundaries
    AffirmationItem(
      id: 'aff_pb_1',
      category: AffirmationCategory.personalBoundaries,
      text: 'I can say no with warmth and clarity without over-explaining.',
    ),
    AffirmationItem(
      id: 'aff_pb_2',
      category: AffirmationCategory.personalBoundaries,
      text: 'Protecting my privacy and bandwidth is healthy and respectful.',
    ),
    AffirmationItem(
      id: 'aff_pb_3',
      category: AffirmationCategory.personalBoundaries,
      text: 'Clear, kind boundaries create stronger and more honest relationships.',
    ),
  ];
}
