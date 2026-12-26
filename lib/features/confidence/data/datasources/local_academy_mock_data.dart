import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/academy_entities.dart';

/// Local mock catalog for Module 4:
/// - 7 Walking Academy lessons
/// - 6 Sitting Academy lessons (comfort, accessibility, and professional appropriateness first)
/// - 7 Body Language Academy lessons
/// - 6 Real-Life Practice interactive scenarios
/// - 4 Daily Practice routines
abstract final class LocalAcademyMockData {
  static const List<Map<String, dynamic>> lessonsJson = [
    // =========================================================================
    // 1. WALKING ACADEMY (7 Lessons)
    // =========================================================================
    {
      'id': 'walk_01_natural_confident',
      'track': 'walking',
      'lessonNumber': 1,
      'title': 'How to walk naturally and confidently',
      'description':
          'Build an unhurried, grounded heel-to-toe stride that feels natural and self-assured in any setting.',
      'imageAsset': AppAssets.onboardingPoise,
      'durationMinutes': 6,
      'cues': [
        'Look softly ahead toward eye level',
        'Land gently heel-to-toe without stomping',
        'Let arms swing freely from the shoulders',
        'Keep stride length natural to your height',
      ],
      'steps': [
        'Stand tall for two seconds and take one calm exhale before your first step.',
        'Lift your gaze toward the horizon rather than looking down at your feet.',
        'Roll smoothly from heel through midfoot to toes with a balanced, even tempo.',
        'Allow both arms to swing naturally opposite each leg to keep motion fluid.',
      ],
      'comfortNote':
          'Confidence comes from steady ease—never force an artificial runway gait.',
    },
    {
      'id': 'walk_02_upright_posture',
      'track': 'walking',
      'lessonNumber': 2,
      'title': 'How to maintain comfortable upright posture',
      'description':
          'Align head, ribcage, and pelvis gently so you look poised without stiffness or lower-back strain.',
      'imageAsset': AppAssets.welcomeEditorial,
      'durationMinutes': 5,
      'cues': [
        'Crown lengthened softly upward',
        'Chin level with the floor',
        'Ribs stacked over pelvis',
        'Core lightly engaged, never clenched',
      ],
      'steps': [
        'Imagine a soft silk ribbon gently lifting the crown of your head.',
        'Settle your ribs calmly over your hips instead of arching your lower back.',
        'Keep your knees unlocked and weight evenly distributed through both feet.',
        'Walk ten paces checking that your breath stays deep and unhurried.',
      ],
      'comfortNote':
          'Comfortable alignment should feel lighter, not rigid—adjust whenever you feel tension.',
    },
    {
      'id': 'walk_03_relaxed_shoulders',
      'track': 'walking',
      'lessonNumber': 3,
      'title': 'How to keep shoulders relaxed',
      'description':
          'Release neck and upper-shoulder tension so your upper body projects calm openness while moving.',
      'imageAsset': AppAssets.onboardingPoise,
      'durationMinutes': 5,
      'cues': [
        'Collarbone wide and open',
        'Shoulders resting away from ears',
        'Jaw and hands unclenched',
        'Smooth exhale before stepping forward',
      ],
      'steps': [
        'Inhale as you gently lift both shoulders toward your ears for two seconds.',
        'Roll them slowly back and let them drop naturally on a full exhale.',
        'Notice the extra space between your earlobes and shoulder tops.',
        'Keep your palms soft and thumbs facing slightly forward as you walk.',
      ],
      'comfortNote':
          'Avoid pinning shoulder blades aggressively together; aim for wide, relaxed collarbones.',
    },
    {
      'id': 'walk_04_without_rushing',
      'track': 'walking',
      'lessonNumber': 4,
      'title': 'How to walk without rushing',
      'description':
          'Master a measured walking cadence that communicates composure even on busy schedules.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 6,
      'cues': [
        'Slow tempo by 10–15 percent',
        'Even breathing matched to steps',
        'Smooth transitions around corners',
        'Pause briefly before opening doors',
      ],
      'steps': [
        'Notice your default hurried pace and intentionally dial it down slightly.',
        'Count a calm rhythm—inhale for three steps, exhale for three steps.',
        'Keep your torso upright rather than leaning forward head-first.',
        'Arrive at your destination with a gentle half-second stop before speaking.',
      ],
      'comfortNote':
          'Moving deliberately does not mean moving slowly; it simply removes frantic urgency.',
    },
    {
      'id': 'walk_05_enter_room',
      'track': 'walking',
      'lessonNumber': 5,
      'title': 'How to enter a room confidently',
      'description':
          'Practice a composed doorway pause, warm eye scan, and purposeful walk toward your seat or host.',
      'imageAsset': AppAssets.welcomeEditorial,
      'durationMinutes': 7,
      'cues': [
        'Brief calm breath at the doorway',
        'Warm eye scan across the room',
        'Purposeful path toward your seat',
        'Phone tucked away before entry',
      ],
      'steps': [
        'Tuck your phone away and adjust your bag before stepping through the threshold.',
        'Pause for one calm second inside the doorway to orient yourself gracefully.',
        'Offer a soft smile and brief eye contact to the host or nearest colleague.',
        'Walk smoothly and directly to your seat or conversation group.',
      ],
      'comfortNote':
          'Holding a notebook or structured bag comfortably in one hand frees your other hand for greetings.',
    },
    {
      'id': 'walk_06_formal_shoes',
      'track': 'walking',
      'lessonNumber': 6,
      'title': 'How to walk in formal shoes',
      'description':
          'Move steadily and comfortably in loafers, flats, kitten heels, or block heels on slick or carpeted floors.',
      'imageAsset': AppAssets.stylistCuratedLook,
      'durationMinutes': 7,
      'cues': [
        'Slightly shorter, controlled steps',
        'Weight centered over the arch',
        'Soft ankle and knee flex',
        'Footwear chosen for real comfort',
      ],
      'steps': [
        'Choose well-fitting formal footwear (cushioned loafers, flats, or stable low block heels).',
        'Shorten your stride slightly in heeled shoes so your weight stays centered.',
        'Place heel then forefoot smoothly on hard surfaces to avoid wobbling.',
        'Practice turning smoothly on the balls of your feet instead of twisting your knees.',
      ],
      'comfortNote':
          'Polished flat loafers or low block heels are just as executive as heels—always prioritize foot comfort and stability.',
    },
    {
      'id': 'walk_07_professional_situations',
      'track': 'walking',
      'lessonNumber': 7,
      'title': 'How to walk during professional situations',
      'description':
          'Navigate corridors, client escorts, conference stages, and coffee carry with calm professionalism.',
      'imageAsset': AppAssets.welcomeEditorial,
      'durationMinutes': 8,
      'cues': [
        'Carry items in the non-dominant hand',
        'Match pace smoothly when walking with others',
        'Keep posture open while holding folders',
        'Maintain eye contact during walking chats',
      ],
      'steps': [
        'Carry bags, folders, or coffee in your left hand so your right hand stays free for introductions.',
        'When walking beside a colleague or client, match their comfortable walking pace.',
        'When stepping up to a podium or boardroom table, pause briefly before beginning to speak.',
        'Keep transitions calm when leaving a room—turn smoothly rather than rushing out.',
      ],
      'comfortNote':
          'Adapt hand placement and pace to whatever is most accessible and comfortable for you.',
    },

    // =========================================================================
    // 2. SITTING ACADEMY (6 Lessons — Comfort, Accessibility & Professionalism)
    // =========================================================================
    {
      'id': 'sit_01_office_posture',
      'track': 'sitting',
      'lessonNumber': 1,
      'title': 'Comfortable office sitting posture',
      'description':
          'Support your spine comfortably at your desk so you stay energized, alert, and pain-free through the workday.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 6,
      'cues': [
        'Lower back supported by backrest',
        'Feet resting comfortably on floor or footrest',
        'Screen near eye level',
        'Shoulders relaxed while typing',
      ],
      'steps': [
        'Slide comfortably back so your chair supports your lower spine.',
        'Rest both feet flat on the floor or on a supportive footrest.',
        'Position your keyboard so your elbows rest loosely near your sides.',
        'Reset your posture gently every 45 minutes with a stretch or short stand.',
      ],
      'comfortNote':
          'Sustainable desk posture relies on ergonomic support and regular movement—never holding a stiff pose.',
    },
    {
      'id': 'sit_02_interviews',
      'track': 'sitting',
      'lessonNumber': 2,
      'title': 'Sitting during interviews',
      'description':
          'Project calm readiness and engagement while seated in an interview room or video call.',
      'imageAsset': AppAssets.welcomeEditorial,
      'durationMinutes': 6,
      'cues': [
        'Wait for a natural cue or seat invitation',
        'Balanced upright lean showing interest',
        'Hands resting lightly on table or lap',
        'Belongings placed neatly beside your chair',
      ],
      'steps': [
        'Place your bag neatly beside your chair rather than balancing it awkwardly on your lap.',
        'Sit tall with your back supported and shoulders soft.',
        'Lean slightly forward by a few degrees when listening to signal authentic engagement.',
        'Rest your hands comfortably on the table or folded loosely in your lap.',
      ],
      'comfortNote':
          'Choose whatever seated angle feels stable and lets you breathe evenly while answering questions.',
    },
    {
      'id': 'sit_03_meetings',
      'track': 'sitting',
      'lessonNumber': 3,
      'title': 'Sitting during meetings',
      'description':
          'Hold calm, attentive presence around a conference table without fidgeting or shrinking back.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 6,
      'cues': [
        'Forearms resting naturally near table edge',
        'Open torso facing the speaker',
        'Calm stillness between gestures',
        'Notebook or tablet placed squarely ahead',
      ],
      'steps': [
        'Place your notebook and pen neatly in front of you to anchor your space calmly.',
        'Keep your torso open toward the table rather than folding arms tightly.',
        'Pivot your chair or shoulders subtly toward whoever is speaking.',
        'Pause pen-clicking or chair-swiveling so your presence feels steady and grounded.',
      ],
      'comfortNote':
          'Shift positions naturally whenever needed—subtle, unhurried adjustments always look professional.',
    },
    {
      'id': 'sit_04_restaurant_etiquette',
      'track': 'sitting',
      'lessonNumber': 4,
      'title': 'Restaurant sitting etiquette',
      'description':
          'Enjoy business lunches and social dinners with comfortable seating distance, relaxed arms, and natural poise.',
      'imageAsset': AppAssets.avatarElena,
      'durationMinutes': 6,
      'cues': [
        'Comfortable hand-span space from table',
        'Napkin placed neatly on lap once seated',
        'Elbows relaxed off the table while eating',
        'Smooth posture when reaching or conversing',
      ],
      'steps': [
        'Pull your chair in to a comfortable distance where you can eat without hunching.',
        'Place your napkin neatly across your lap as everyone settles in.',
        'Keep your bag on a bag hook, empty chair, or neatly tucked beside your feet.',
        'Between courses, resting your wrists or forearms lightly near the table edge is completely natural.',
      ],
      'comfortNote':
          'Modern dining poise is about making yourself and others feel at ease, not following rigid historical rules.',
    },
    {
      'id': 'sit_05_leg_positioning',
      'track': 'sitting',
      'lessonNumber': 5,
      'title': 'Comfortable leg positioning',
      'description':
          'Choose stable, circulation-friendly leg positions that suit your outfit, chair height, and comfort.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 5,
      'cues': [
        'Feet grounded comfortably for stability',
        'Ankles softly crossed or parallel if preferred',
        'No circulation-pinching tension',
        'Easy alignment for any outfit length',
      ],
      'steps': [
        'Start with both feet flat and parallel on the floor—this is universally composed and supportive.',
        'If you prefer, rest ankles softly together or lightly crossed while keeping hips level.',
        'Avoid tucking feet tightly under the chair legs for long stretches.',
        'Change positions smoothly anytime your legs need a stretch or shift.',
      ],
      'comfortNote':
          'There is no single "correct" gendered leg pose—comfort, accessibility, and ease always come first.',
    },
    {
      'id': 'sit_06_getting_up_moving',
      'track': 'sitting',
      'lessonNumber': 6,
      'title': 'Getting up and moving naturally',
      'description':
          'Transition smoothly from sitting to standing without wobbling, lunging, or rushing.',
      'imageAsset': AppAssets.onboardingPoise,
      'durationMinutes': 5,
      'cues': [
        'Feet planted firmly before rising',
        'Shift slightly forward toward chair edge',
        'Rise smoothly using leg strength',
        'Pause one beat before stepping away',
      ],
      'steps': [
        'Gather your bag or notebook calmly before beginning to stand.',
        'Slide slightly forward on the seat and place one foot subtly closer to the chair for balance.',
        'Push smoothly through your legs—using armrests whenever helpful for stability.',
        'Stand tall for a brief moment, tuck your chair in if appropriate, and walk away smoothly.',
      ],
      'comfortNote':
          'Using chair armrests for balance is completely natural and supports steady, safe movement.',
    },

    // =========================================================================
    // 3. BODY LANGUAGE ACADEMY (7 Lessons)
    // =========================================================================
    {
      'id': 'body_01_eye_contact',
      'track': 'body_language',
      'lessonNumber': 1,
      'title': 'Natural eye contact',
      'description':
          'Offer warm, steady eye contact that conveys sincerity and attentiveness without feeling intense.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 6,
      'cues': [
        'Gentle eye contact for 3–5 seconds',
        'Natural soft glances away when thinking',
        'Include everyone in group conversations',
        'Soft, unstrained gaze',
      ],
      'steps': [
        'Hold soft eye contact when greeting someone and while listening to key points.',
        'Allow your eyes to glance away naturally when thinking—avoid staring fixedly.',
        'In small groups, share warm eye contact briefly with each listener.',
        'If direct eye contact feels tiring, softening focus near the bridge of the nose works seamlessly.',
      ],
      'comfortNote':
          'Eye contact norms vary across cultures and neurotypes—aim for warm attentiveness at your comfort level.',
    },
    {
      'id': 'body_02_facial_expressions',
      'track': 'body_language',
      'lessonNumber': 2,
      'title': 'Facial expressions',
      'description':
          'Cultivate an approachable, composed resting expression that matches the warmth of your words.',
      'imageAsset': AppAssets.avatarElena,
      'durationMinutes': 5,
      'cues': [
        'Unclenched jaw and relaxed brow',
        'Attentive subtle nods while listening',
        'Congruence between tone and expression',
        'Calm composure during surprises',
      ],
      'steps': [
        'Soften the space between your eyebrows and let your jaw drop slightly when resting.',
        'Let subtle, genuine micro-reactions (a gentle nod or raised brow) show you are engaged.',
        'Take a quiet breath when hearing challenging news so your expression stays grounded.',
        'Practice reading a neutral paragraph in a mirror to notice your natural resting expression.',
      ],
      'comfortNote':
          'Authenticity matters more than perfection—your face does not need to perform constant cheerfulness.',
    },
    {
      'id': 'body_03_natural_smiling',
      'track': 'body_language',
      'lessonNumber': 3,
      'title': 'Natural smiling',
      'description':
          'Share an unforced, genuine smile at key moments like greetings and transitions to build instant trust.',
      'imageAsset': AppAssets.welcomeEditorial,
      'durationMinutes': 5,
      'cues': [
        'Unhurried half-second warm smile',
        'Soft warmth around the eyes',
        'Used intentionally during greetings',
        'Never forced when setting boundaries',
      ],
      'steps': [
        'Think of a calming or genuinely pleasant moment right before greeting someone.',
        'Let the smile arrive slightly after making eye contact—this feels warmer and more authentic.',
        'Relax your expression naturally when discussing serious or analytical topics.',
        'Know that a calm, neutral expression is completely appropriate when holding firm boundaries.',
      ],
      'comfortNote':
          'You never owe a constant smile; use warmth selectively where it feels genuinely right.',
    },
    {
      'id': 'body_04_hand_gestures',
      'track': 'body_language',
      'lessonNumber': 4,
      'title': 'Hand gestures',
      'description':
          'Use open, purposeful hand movements at chest-to-waist height to reinforce clarity and calm leadership.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 6,
      'cues': [
        'Open palms angled gently upward or inward',
        'Gestures framed within torso width',
        'Unhurried motion matching speech rhythm',
        'Calm resting position between points',
      ],
      'steps': [
        'Keep your hands visible rather than hidden rigidly behind your back or clenched tightly.',
        'Use open-palm gestures to invite input and structured counts (one, two, three) to clarify points.',
        'Slow your hand movements slightly so they emphasize rather than distract from your message.',
        'Return hands smoothly to rest on the table or softly clasped when finished speaking.',
      ],
      'comfortNote':
          'Use natural gestures that match your speaking personality rather than rehearsed choreography.',
    },
    {
      'id': 'body_05_active_listening',
      'track': 'body_language',
      'lessonNumber': 5,
      'title': 'Active listening',
      'description':
          'Communicate deep respect and emotional intelligence through attentive posture, stillness, and reflection.',
      'imageAsset': AppAssets.onboardingVoice,
      'durationMinutes': 7,
      'cues': [
        'Body angled gently toward the speaker',
        'Phone face-down or out of sight',
        'Unhurried two-second pause before replying',
        'Brief verbal or non-verbal acknowledgment',
      ],
      'steps': [
        'Silence notifications and angle your shoulders slightly toward the person speaking.',
        'Listen for understanding rather than rehearsing your next sentence mid-thought.',
        'Offer a calm nod and wait a natural beat after they finish before responding.',
        'Reflect one phrase of what they shared to confirm genuine comprehension.',
      ],
      'comfortNote':
          'Grounded listening is one of the strongest markers of quiet authority in any room.',
    },
    {
      'id': 'body_06_personal_space',
      'track': 'body_language',
      'lessonNumber': 6,
      'title': 'Personal space',
      'description':
          'Read social and professional distance cues gracefully and adjust your own boundaries with poise.',
      'imageAsset': AppAssets.onboardingPoise,
      'durationMinutes': 5,
      'cues': [
        'Comfortable arm-length greeting distance',
        'Respect cultural and individual space cues',
        'Calm half-step back if crowded',
        'Open stance that claims your space calmly',
      ],
      'steps': [
        'In professional settings, roughly an arm length (about 1–1.2 meters) creates comfortable ease.',
        'Notice if someone leans back slightly and respect their need for extra room.',
        'If someone steps uncomfortably close, take a calm half-step back while keeping your voice warm.',
        'Claim your seat and table area neatly without shrinking your shoulders inward.',
      ],
      'comfortNote':
          'Protecting your own personal space gracefully is healthy and professionally respected.',
    },
    {
      'id': 'body_07_calm_confident_presence',
      'track': 'body_language',
      'lessonNumber': 7,
      'title': 'Calm and confident presence',
      'description':
          'Integrate grounded breathing, unhurried pacing, open alignment, and quiet self-assurance into daily life.',
      'imageAsset': AppAssets.welcomeEditorial,
      'durationMinutes': 8,
      'cues': [
        'Slow exhale before high-stakes moments',
        'Grounded contact through both feet',
        'Unhurried transitions between actions',
        'Quiet self-compassion over perfectionism',
      ],
      'steps': [
        'Before any presentation or gathering, feel both feet resting steadily on the floor.',
        'Take one slow 4-second inhale followed by a 6-second exhale to settle your nervous system.',
        'Combine relaxed shoulders, warm eye contact, and measured cadence.',
        'Remember: true presence feels calm for you and welcoming for everyone around you.',
      ],
      'comfortNote':
          'Presence is a daily practice, not a performance—small calm habits compound effortlessly.',
    },
  ];

  // ===========================================================================
  // 4. REAL-LIFE PRACTICE SCENARIOS (6 Interactive Scenarios)
  // ===========================================================================
  static const List<PracticeScenario> scenarios = [
    PracticeScenario(
      id: 'scenario_entering_office',
      title: 'Entering an office',
      contextTag: 'Workplace Arrival',
      situation:
          'You arrive for your first morning at a new office. The reception area is busy, and you have your bag and phone in hand.',
      options: [
        ScenarioOption(
          id: 'opt_a',
          label:
              'Tuck your phone away, pause briefly at the door, make warm eye contact with the receptionist, and introduce yourself calmly.',
          isRecommended: true,
          explanation:
              'Putting your phone away frees your attention and signals immediate poise. A one-second pause keeps your entrance grounded instead of rushed.',
        ),
        ScenarioOption(
          id: 'opt_b',
          label:
              'Walk quickly straight to the desk while still checking your calendar on your phone.',
          isRecommended: false,
          explanation:
              'Looking down at a screen makes an entrance feel hurried. A quick glance before stepping inside lets you enter with calm focus.',
        ),
        ScenarioOption(
          id: 'opt_c',
          label:
              'Stand silently off to the side waiting until someone notices you.',
          isRecommended: false,
          explanation:
              'While politeness is great, stepping forward calmly with a gentle greeting communicates comfortable professional confidence.',
        ),
      ],
    ),
    PracticeScenario(
      id: 'scenario_new_colleague',
      title: 'Meeting a new colleague',
      contextTag: 'First Impressions',
      situation:
          'A teammate introduces you to a new colleague in the hallway while you are holding a notebook.',
      options: [
        ScenarioOption(
          id: 'opt_a',
          label:
              'Shift the notebook to your non-dominant hand, offer natural eye contact, smile warmly, and repeat their name in your greeting.',
          isRecommended: true,
          explanation:
              'Freeing your greeting hand, maintaining relaxed shoulders, and using their name makes the introduction memorable and poised.',
        ),
        ScenarioOption(
          id: 'opt_b',
          label:
              'Give a quick wave without slowing down so you do not hold up the hallway.',
          isRecommended: false,
          explanation:
              'Pausing for just five unhurried seconds shows genuine respect and builds stronger rapport than a rushed passing wave.',
        ),
        ScenarioOption(
          id: 'opt_c',
          label:
              'Keep eyes on your notes and say "Nice to meet you" softly.',
          isRecommended: false,
          explanation:
              'Lifting your gaze briefly and speaking at a steady, clear volume helps new colleagues immediately feel welcomed.',
        ),
      ],
    ),
    PracticeScenario(
      id: 'scenario_interview',
      title: 'Attending an interview',
      contextTag: 'Career Presence',
      situation:
          'You are invited to sit across from two interviewers and they ask an unexpected question about a past challenge.',
      options: [
        ScenarioOption(
          id: 'opt_a',
          label:
              'Sit comfortably supported, take a calm two-second breath, maintain soft eye contact with both interviewers, and answer steadily.',
          isRecommended: true,
          explanation:
              'A two-second pause signals thoughtful composure rather than hesitation. Sharing eye contact with both interviewers keeps the whole room engaged.',
        ),
        ScenarioOption(
          id: 'opt_b',
          label:
              'Start talking immediately at a fast pace to fill the silence.',
          isRecommended: false,
          explanation:
              'Rushing to fill silence often raises vocal tension. A short breath lets you organize a clear, confident answer.',
        ),
        ScenarioOption(
          id: 'opt_c',
          label:
              'Cross your arms tightly and look only at the table while answering.',
          isRecommended: false,
          explanation:
              'Resting your hands gently on the table or lap keeps your posture open and helps your breathing stay relaxed.',
        ),
      ],
    ),
    PracticeScenario(
      id: 'scenario_meeting',
      title: 'Participating in a meeting',
      contextTag: 'Executive Poise',
      situation:
          'During a team meeting, you have an important insight to add, and the conversation is moving quickly.',
      options: [
        ScenarioOption(
          id: 'opt_a',
          label:
              'Lean slightly forward with an open hand gesture, make eye contact with the facilitator, and speak calmly at a clear volume.',
          isRecommended: true,
          explanation:
              'A subtle forward lean and calm visual cue smoothly signal your turn without needing to interrupt abruptly.',
        ),
        ScenarioOption(
          id: 'opt_b',
          label:
              'Stay leaned far back and wait silently until the meeting ends.',
          isRecommended: false,
          explanation:
              'Your perspective adds value. Using calm non-verbal cues helps you enter fast-moving discussions comfortably.',
        ),
        ScenarioOption(
          id: 'opt_c',
          label:
              'Apologize repeatedly ("Sorry to interrupt, this might be small...") before sharing your point.',
          isRecommended: false,
          explanation:
              'Replacing filler apologies with a warm phrase like "I would love to build on that point" preserves both kindness and authority.',
        ),
      ],
    ),
    PracticeScenario(
      id: 'scenario_social_gathering',
      title: 'Attending a social gathering',
      contextTag: 'Social Ease',
      situation:
          'You walk into an evening reception where most guests are already chatting in small groups.',
      options: [
        ScenarioOption(
          id: 'opt_a',
          label:
              'Walk calmly to the refreshment area or an open 2-person group, keep shoulders relaxed, and open with a light shared observation.',
          isRecommended: true,
          explanation:
              'Open-angled groups or refreshment stations are the easiest natural entry points, and relaxed posture invites warm conversation.',
        ),
        ScenarioOption(
          id: 'opt_b',
          label:
              'Scroll on your phone in a corner so you look busy.',
          isRecommended: false,
          explanation:
              'Looking down at a phone unintentionally signals "do not approach." Keeping an open stance makes it easy for others to say hello.',
        ),
        ScenarioOption(
          id: 'opt_c',
          label:
              'Pace quickly around the room trying to find someone you recognize.',
          isRecommended: false,
          explanation:
              'Slowing your pace and taking a relaxed breath helps you observe the room calmly and join a conversation effortlessly.',
        ),
      ],
    ),
    PracticeScenario(
      id: 'scenario_unfamiliar_people',
      title: 'Meeting unfamiliar people',
      contextTag: 'Warm Connection',
      situation:
          'You are seated at a dinner table next to two guests you have never met before.',
      options: [
        ScenarioOption(
          id: 'opt_a',
          label:
              'Angle your shoulders warmly toward them, introduce yourself with a relaxed smile, and ask an open-ended question about their evening.',
          isRecommended: true,
          explanation:
              'Warm body orientation plus genuine curiosity takes pressure off you and immediately puts unfamiliar guests at ease.',
        ),
        ScenarioOption(
          id: 'opt_b',
          label:
              'Wait in silence until they initiate the conversation first.',
          isRecommended: false,
          explanation:
              'Most people appreciate a gentle opener. Even a simple "Hello, I am Elena—how do you know the host?" creates instant warmth.',
        ),
        ScenarioOption(
          id: 'opt_c',
          label:
              'Talk continuously about your own schedule to avoid awkward pauses.',
          isRecommended: false,
          explanation:
              'Balanced back-and-forth listening with brief natural pauses creates much deeper comfort and connection.',
        ),
      ],
    ),
  ];

  // ===========================================================================
  // 5. DAILY PRACTICE (4 Daily Guided Routines)
  // ===========================================================================
  static const List<DailyPracticeItem> dailyPractices = [
    DailyPracticeItem(
      id: 'daily_five_min_walk',
      title: 'Five-minute walking practice',
      subtitle: 'Unhurried heel-to-toe cadence & relaxed arm swing',
      durationMinutes: 5,
      guidedSteps: [
        'Walk across a hallway or room for 2 minutes focusing on soft, level gaze.',
        'Slow your natural pace by 10% and match breath to three calm steps.',
        'Practice two composed doorway pauses and smooth turns.',
      ],
      icon: Icons.directions_walk_outlined,
    ),
    DailyPracticeItem(
      id: 'daily_five_min_posture',
      title: 'Five-minute posture practice',
      subtitle: 'Gentle shoulder release & seated spine alignment',
      durationMinutes: 5,
      guidedSteps: [
        'Do 3 slow shoulder rolls upward on inhale and softly down on exhale.',
        'Sit supported with feet grounded and collarbone wide for 2 minutes.',
        'Practice rising smoothly from your chair three times without rushing.',
      ],
      icon: Icons.self_improvement_outlined,
    ),
    DailyPracticeItem(
      id: 'daily_mirror_practice',
      title: 'Mirror practice',
      subtitle: 'Warm eye contact, natural smile & calm hand gestures',
      durationMinutes: 5,
      guidedSteps: [
        'Relax your jaw and eyebrows and observe your calm resting expression.',
        'Practice saying a warm 10-second introduction with natural open-palm gestures.',
        'Notice how a two-second breath softens your shoulders before speaking.',
      ],
      icon: Icons.face_retouching_natural_outlined,
    ),
    DailyPracticeItem(
      id: 'daily_confidence_challenge',
      title: 'Daily confidence challenge',
      subtitle: 'Apply one poised micro-habit in a real conversation today',
      durationMinutes: 3,
      guidedSteps: [
        'Choose one interaction today: a greeting, meeting point, or room entrance.',
        'Hold a calm two-second pause before stepping in or replying.',
        'Reflect on how unhurried pacing shifted your comfort in the room.',
      ],
      icon: Icons.wb_twilight_outlined,
    ),
  ];
}
