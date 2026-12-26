import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/presence_entities.dart';

/// Temporary local curriculum dataset for Presence Academy.
/// Kept completely separate from UI widgets so future Node.js / Express + MongoDB
/// endpoints can replace this source seamlessly.
abstract final class LocalPresenceMockData {
  static const List<PresenceLesson> lessons = [
    // =========================================================================
    // CATEGORY 1: SITTING STYLE COACH (Western, Traditional Indian, Pro, Everyday)
    // =========================================================================
    PresenceLesson(
      id: 'pa_sit_jeans',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Western Clothing',
      title: 'Sitting in Jeans & Trousers',
      shortDescription:
          'Stay relaxed and balanced in denim or tailored trousers without tugging waistbands.',
      durationLabel: '3 min',
      imageAsset: AppAssets.onboardingPoise,
      hasVerifiedVideo: true,
      steps: [
        'Approach the chair smoothly and sense its front edge behind your calves before lowering.',
        'Lower your weight gently with knees aligned naturally and feet flat or softly angled.',
        'Rest your sit-bones evenly and let your spine lengthen upward without stiffening your lower back.',
        'Settle hands comfortably on your thighs or table edge without repeatedly adjusting the waistband.',
      ],
      recommendedPosture:
          'Balanced upright torso with relaxed ribs and chin level — comfortable enough to breathe deeply.',
      handAndLegPositioning:
          'Feet planted flat or ankles softly crossed; hands resting lightly on thighs or loosely clasped.',
      commonMistakesToAvoid: [
        'Dropping suddenly onto the chair and immediately yanking the waistband.',
        'Slumping deeply into the tailbone so shoulders round forward.',
      ],
      practiceExerciseTitle: '2-Minute Smooth Seat Check',
      practiceExerciseInstruction:
          'Sit and stand three times slowly in jeans or trousers while keeping shoulders soft and hands calm after sitting.',
      occasions: [
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.casualOuting,
        PresenceOccasion.restaurant,
      ],
      clothingTypes: [PresenceClothing.westernCasual],
      contextOrder: 3,
    ),
    PresenceLesson(
      id: 'pa_sit_formal_blazer',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Western Clothing',
      title: 'Sitting in Formal Pants & Blazers',
      shortDescription:
          'Keep tailored blazers neat and shoulders poised in interviews and boardrooms.',
      durationLabel: '4 min',
      imageAsset: AppAssets.stylistCuratedLook,
      hasVerifiedVideo: true,
      steps: [
        'Unbutton a single-breasted blazer gracefully as you sit so fabric falls smoothly without pulling across the waist.',
        'Glide back until the chair supports your mid-back without leaning rigidly forward or slouching back.',
        'Place your ankles neatly parallel or softly angled to one side.',
        'Rest forearms lightly on the table or hands relaxed in your lap, ready for natural gestures.',
      ],
      recommendedPosture:
          'Open collarbones, soft jaw, and gentle forward engagement that signals attentive professionalism.',
      handAndLegPositioning:
          'Feet anchored comfortably on the floor; hands visible on the table or resting effortlessly in your lap.',
      commonMistakesToAvoid: [
        'Leaving a fitted blazer buttoned while seated so lapels buckle upward.',
        'Gripping chair armrests tightly or tucking hands nervously under thighs.',
      ],
      practiceExerciseTitle: 'Unbutton & Settle Drill',
      practiceExerciseInstruction:
          'Practice unbuttoning a blazer smoothly in one unhurried motion as you take a seat, then take one calm breath.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.publicPresentation,
      ],
      clothingTypes: [PresenceClothing.westernFormal],
      contextOrder: 3,
    ),
    PresenceLesson(
      id: 'pa_sit_skirts_dresses',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Western Clothing',
      title: 'Sitting in Skirts & Dresses',
      shortDescription:
          'Smooth hems effortlessly and sit with ease without constant fabric adjustments.',
      durationLabel: '4 min',
      imageAsset: AppAssets.welcomeEditorial,
      hasVerifiedVideo: true,
      steps: [
        'As you bend your knees to sit, gently smooth the back of your skirt or dress once with your palms.',
        'Keep knees comfortably close together and angle both calves softly in the same direction for ease.',
        'Avoid tugging the hem repeatedly once seated — a single calm smoothing motion is all you need.',
        'Place a small clutch or notebook neatly beside you or on your lap if preferred.',
      ],
      recommendedPosture:
          'Tall, easy torso with relaxed shoulders so the neckline and silhouette drape naturally.',
      handAndLegPositioning:
          'Knees softly aligned with ankles crossed or angled gently to one side; hands resting lightly without fidgeting.',
      commonMistakesToAvoid: [
        'Pulling at the hem repeatedly during conversation, which draws unnecessary attention.',
        'Forcing tight, uncomfortable ankle twists that strain knees or hips.',
      ],
      practiceExerciseTitle: 'Single-Smooth Seat Practice',
      practiceExerciseInstruction:
          'Sit on a dining chair wearing a skirt or dress, smooth the fabric once, and hold a relaxed conversation posture for 60 seconds.',
      occasions: [
        PresenceOccasion.restaurant,
        PresenceOccasion.casualOuting,
        PresenceOccasion.wedding,
        PresenceOccasion.officeMeeting,
      ],
      clothingTypes: [PresenceClothing.dress],
      contextOrder: 3,
    ),
    PresenceLesson(
      id: 'pa_sit_saree',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Traditional Indian Clothing',
      title: 'Sitting Comfortably in a Saree & Managing Pleats',
      shortDescription:
          'Gather lower pleats cleanly and keep your pallu settled without constant pinning checks.',
      durationLabel: '5 min',
      imageAsset: AppAssets.onboardingStyle,
      hasVerifiedVideo: true,
      steps: [
        'Before sitting, sweep your right hand lightly down the front pleats so they fall evenly between your ankles.',
        'Lower yourself calmly while keeping your knees close and letting the lower pleats rest naturally over your calves.',
        'Allow an unpinned pallu to drape comfortably over your left forearm or lap instead of clutching it tightly.',
        'Keep shoulders level and breathing relaxed — you never need to stiffen your spine to look graceful in a saree.',
      ],
      recommendedPosture:
          'Graceful, comfortable alignment with soft shoulders so your pallu stays naturally anchored.',
      handAndLegPositioning:
          'Feet resting comfortably together or slightly angled; left hand relaxed near the pallu edge if unpinned, right hand free for natural gestures.',
      commonMistakesToAvoid: [
        'Stepping on inner pleats when shifting forward in your seat.',
        'Checking shoulder pins or tugging pleats repeatedly during family conversations.',
      ],
      practiceExerciseTitle: 'Saree Pleat & Pallu Settle',
      practiceExerciseInstruction:
          'Practice sweeping pleats smoothly once before sitting, then rest both hands comfortably for 90 seconds without re-adjusting.',
      occasions: [
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
        PresenceOccasion.restaurant,
        PresenceOccasion.officeDailyRoutine,
      ],
      clothingTypes: [
        PresenceClothing.saree,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 3,
    ),
    PresenceLesson(
      id: 'pa_sit_salwar_dupatta',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Traditional Indian Clothing',
      title: 'Sitting in Salwar Kameez, Long Kurta & Managing Dupatta',
      shortDescription:
          'Keep side slits, long kurtas, and flowing dupattas effortless at work and family gatherings.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingStyle,
      hasVerifiedVideo: true,
      steps: [
        'Smooth the back panel of a long kurta gently downward as you sit so side slits drape cleanly.',
        'Gather a flowing dupatta softly across one shoulder or folded lightly across your lap so ends stay clear of chair wheels or food.',
        'Plant feet comfortably in salwar, churidar, or straight trousers with knees relaxed.',
        'Keep your torso open toward the people you are speaking with.',
      ],
      recommendedPosture:
          'Easy, open chest and relaxed lower back so breathable Indian textiles sit naturally.',
      handAndLegPositioning:
          'Legs positioned comfortably without tangling loose salwar fabric; hands relaxed on lap or table edge.',
      commonMistakesToAvoid: [
        'Letting long dupatta ends trail on the floor or dip near dining plates.',
        'Sitting on bunched kurta side slits that pull at the shoulders.',
      ],
      practiceExerciseTitle: 'Dupatta & Kurta Ease Check',
      practiceExerciseInstruction:
          'Drape your dupatta naturally across one shoulder, take a seat at a table, and practice reaching for a glass smoothly.',
      occasions: [
        PresenceOccasion.familyGathering,
        PresenceOccasion.wedding,
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.casualOuting,
        PresenceOccasion.restaurant,
      ],
      clothingTypes: [
        PresenceClothing.salwarKameez,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 3,
    ),
    PresenceLesson(
      id: 'pa_sit_interview_meeting',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Professional Situations',
      title: 'Sitting in Job Interviews, Meetings & Presentations',
      shortDescription:
          'Project calm focus and approachable authority across professional conversations.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingPoise,
      hasVerifiedVideo: true,
      steps: [
        'Wait for a natural invitation to sit, then pull the chair smoothly without scraping it loudly.',
        'Sit with your hips comfortably back in the chair so your spine stays supported throughout a long conversation.',
        'Angle your torso slightly toward the interviewer or primary speaker with an unhurried, attentive tilt.',
        'Keep notes or portfolio neatly in front of you and rest hands visibly so gestures stay open and clear.',
      ],
      recommendedPosture:
          'Supported upright alignment — engaged yet comfortable, never stiff or military.',
      handAndLegPositioning:
          'Feet grounded for stability (prevents bouncing knees); forearms resting lightly at table edge or hands loosely folded.',
      commonMistakesToAvoid: [
        'Perching anxiously on the front two inches of the chair.',
        'Swiveling back and forth in an office chair while answering questions.',
      ],
      practiceExerciseTitle: 'Grounded 60-Second Interview Seat',
      practiceExerciseInstruction:
          'Sit at a desk, feel both feet resting calmly on the floor, rest hands gently in view, and answer one interview prompt without swiveling.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.officeDailyRoutine,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 3,
    ),
    PresenceLesson(
      id: 'pa_sit_restaurant_social',
      category: PresenceCategory.sittingStyle,
      subgroup: 'Everyday Situations',
      title: 'Sitting in Restaurants, with Friends & Family Gatherings',
      shortDescription:
          'Feel effortlessly comfortable at dining tables, cafes, and warm social circles.',
      durationLabel: '3 min',
      imageAsset: AppAssets.welcomeEditorial,
      hasVerifiedVideo: true,
      steps: [
        'Tuck your handbag neatly beside your chair leg or on a dedicated hook rather than crowding the table.',
        'Leave a palm-width of breathing room between your torso and the table edge so dining feels effortless.',
        'In living-room or family gatherings, choose a comfortable depth on the sofa that still supports your back.',
        'Keep elbows off the table while eating, and lean in gently when listening to friends or relatives.',
      ],
      recommendedPosture:
          'Warm, relaxed openness — inviting conversation without slouching over your plate or phone.',
      handAndLegPositioning:
          'Comfortable leg spacing that suits your outfit; phone tucked away so hands stay relaxed and present.',
      commonMistakesToAvoid: [
        'Hunching forward over a dining plate or scrolling on your phone between bites.',
        'Sinking so low into a deep sofa that standing back up feels awkward.',
      ],
      practiceExerciseTitle: 'Unhurried Table Presence',
      practiceExerciseInstruction:
          'At your next meal, pause for one calm breath after sitting down, place your phone out of sight, and notice your shoulder comfort.',
      occasions: [
        PresenceOccasion.restaurant,
        PresenceOccasion.casualOuting,
        PresenceOccasion.familyGathering,
        PresenceOccasion.wedding,
      ],
      clothingTypes: [
        PresenceClothing.westernCasual,
        PresenceClothing.dress,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 3,
    ),

    // =========================================================================
    // CATEGORY 2: WALKING STYLE COACH (Western, Traditional, Footwear, Situations)
    // =========================================================================
    PresenceLesson(
      id: 'pa_walk_western_everyday',
      category: PresenceCategory.walkingStyle,
      subgroup: 'Western Clothing',
      title: 'Walking in Jeans, Trousers, Blazers & Dresses',
      shortDescription:
          'Build an unhurried, natural stride with relaxed shoulders and fluid arm swing.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingPoise,
      hasVerifiedVideo: true,
      steps: [
        'Look toward the horizon roughly 10–15 feet ahead rather than down at your shoes.',
        'Let your shoulders drop down and away from your ears so your blazer or top sits smoothly.',
        'Step comfortably from heel through midfoot to toe at a steady, unrushed rhythm.',
        'Allow your arms to swing naturally beside your hips — holding a bag lightly without hunching one shoulder.',
      ],
      recommendedPosture:
          'Lengthened neck, soft knees, and balanced hip rhythm without exaggerated sway.',
      handAndLegPositioning:
          'Natural stride length proportional to your skirt/trouser cut; hands relaxed rather than clenched into fists.',
      commonMistakesToAvoid: [
        'Rushing with tiny hurried steps that signal stress.',
        'Walking stiffly with locked arms or staring continuously at the floor.',
      ],
      practiceExerciseTitle: '2-Minute Hallway Rhythm Walk',
      practiceExerciseInstruction:
          'Walk slowly across a room and back 5 times at 80% of your usual speed, feeling your shoulders relax on every exhale.',
      occasions: [
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.casualOuting,
        PresenceOccasion.restaurant,
        PresenceOccasion.officeMeeting,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.dress,
      ],
      contextOrder: 2,
    ),
    PresenceLesson(
      id: 'pa_walk_traditional_saree',
      category: PresenceCategory.walkingStyle,
      subgroup: 'Traditional Clothing',
      title: 'Walking Gracefully in Saree, Salwar Kameez & Long Kurta',
      shortDescription:
          'Move freely through weddings, offices, and gatherings without tripping on pleats or hems.',
      durationLabel: '5 min',
      imageAsset: AppAssets.onboardingStyle,
      hasVerifiedVideo: true,
      steps: [
        'Use a medium, comfortable stride so the inner saree pleats open smoothly with each forward step.',
        'Keep your gaze lifted ahead rather than watching your toes — gently lift the front hem slightly only on stairs.',
        'In salwar kameez or long kurtas, let your dupatta rest securely at the shoulder or forearm so both hands stay relaxed.',
        'Move at a calm, composed pace that lets rich fabrics flow naturally behind you.',
      ],
      recommendedPosture:
          'Tall, unhurried carriage with chin parallel to the floor and relaxed collarbones.',
      handAndLegPositioning:
          'Smooth heel-to-toe steps slightly narrower than wide trouser strides; light fingertip lift on stairs if needed.',
      commonMistakesToAvoid: [
        'Taking overly long strides in a saree that pull the pleats tight.',
        'Clutching your saree or dupatta nervously with both hands across your chest.',
      ],
      practiceExerciseTitle: 'Unhurried Pleat Flow Walk',
      practiceExerciseInstruction:
          'Walk 20 slow steps in a saree or long kurta keeping your eyes level ahead and arms moving effortlessly.',
      occasions: [
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
        PresenceOccasion.restaurant,
        PresenceOccasion.officeDailyRoutine,
      ],
      clothingTypes: [
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 2,
    ),
    PresenceLesson(
      id: 'pa_walk_footwear',
      category: PresenceCategory.walkingStyle,
      subgroup: 'Footwear Awareness',
      title: 'Walking Comfortably in Heels, Flats, Sneakers & Formal Shoes',
      shortDescription:
          'Adapt your weight transfer and pace smoothly across every shoe style with zero strain.',
      durationLabel: '4 min',
      imageAsset: AppAssets.stylistCuratedLook,
      hasVerifiedVideo: true,
      steps: [
        'In heels or formal block shoes, take slightly shorter steps and roll smoothly from heel to toe rather than landing flat-footed.',
        'In flats and loafers, keep light ankle engagement so your stride stays crisp instead of shuffling.',
        'In sneakers, maintain the same calm upright shoulders and head alignment as formal wear.',
        'Prioritize well-fitting, supportive footwear — genuine confidence always begins with physical comfort.',
      ],
      recommendedPosture:
          'Centered weight over midfoot with soft knees and relaxed ankles.',
      handAndLegPositioning:
          'Natural arm counterbalance; avoid staring down at heels while turning corners.',
      commonMistakesToAvoid: [
        'Wearing painful, unstable heels that force bent knees and hurried steps.',
        'Dragging soles or shuffling when wearing flat sandals or mules.',
      ],
      practiceExerciseTitle: 'Heel-to-Toe Comfort Check',
      practiceExerciseInstruction:
          'Put on the footwear you plan to wear today and walk 15 steady steps noting smooth heel-to-toe roll and relaxed jaw.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.wedding,
        PresenceOccasion.casualOuting,
        PresenceOccasion.publicPresentation,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 2,
    ),
    PresenceLesson(
      id: 'pa_walk_entering_room',
      category: PresenceCategory.walkingStyle,
      subgroup: 'Situations',
      title: 'Entering an Interview Room, Office, Stage or Social Event',
      shortDescription:
          'Own the first five seconds of entering any room with calm presence and steady pace.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingPoise,
      hasVerifiedVideo: true,
      steps: [
        'Before crossing the threshold, pause for one quiet exhale and drop your shoulders.',
        'Enter at a measured pace — neither rushing to hide nor stopping abruptly in the doorway.',
        'Make brief, warm eye contact with the interviewer, host, or audience before walking to your spot.',
        'For a stage or presentation, reach your mark calmly, plant both feet, and take one full breath before speaking.',
      ],
      recommendedPosture:
          'Open chest, lifted gaze, and unhurried tempo that immediately communicates calm readiness.',
      handAndLegPositioning:
          'Carry bag or folder in your left hand so your right hand stays free for a greeting or door handle.',
      commonMistakesToAvoid: [
        'Starting to apologize or speak before you have fully entered and settled.',
        'Rushing straight to a chair without acknowledging the people in the room.',
      ],
      practiceExerciseTitle: 'The 5-Second Doorway Entrance',
      practiceExerciseInstruction:
          'Practice stepping through a doorway, pausing one beat with relaxed shoulders, smiling warmly, and walking calmly to a chair.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
        PresenceOccasion.restaurant,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 1,
    ),

    // =========================================================================
    // CATEGORY 3: SMILE & FACIAL EXPRESSIONS
    // =========================================================================
    PresenceLesson(
      id: 'pa_smile_natural',
      category: PresenceCategory.smileExpressions,
      subgroup: 'Natural Warmth',
      title: 'Natural Smiling & Avoiding Forced Tension',
      shortDescription:
          'Cultivate an authentic, comfortable smile without straining your jaw or cheeks.',
      durationLabel: '3 min',
      imageAsset: AppAssets.welcomeEditorial,
      hasVerifiedVideo: true,
      steps: [
        'Unclench your back teeth and let your tongue rest softly away from the roof of your mouth.',
        'Think of a genuine moment or person that makes you feel calm rather than forcing your lips wide.',
        'Let a soft, relaxed smile lift the corners of your mouth and reach your eyes gently.',
        'Remember: a calm neutral expression between moments is completely natural — you never owe anyone a constant grin.',
      ],
      recommendedPosture:
          'Soft brow, relaxed temples, and level chin — no tension held around the lips.',
      handAndLegPositioning:
          'Keep hands relaxed away from your face so your expressions stay open and clear.',
      commonMistakesToAvoid: [
        'Freezing into a tight, breathless smile during greetings or photos.',
        'Holding a furrowed brow simply from deep concentration.',
      ],
      practiceExerciseTitle: '2-Minute Mirror Ease Practice',
      practiceExerciseInstruction:
          'Look gently in a mirror, exhale to relax your jaw, and alternate between a soft neutral expression and a warm natural greeting smile.',
      mirrorPracticeCue:
          'Notice how softening your eyes and exhaling once turns a stiff smile into genuine warmth.',
      exampleSituations: [
        'Greeting an interviewer when the door opens',
        'Welcoming relatives at a family gathering',
        'Making eye contact when passing a colleague in the hallway',
      ],
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.familyGathering,
        PresenceOccasion.wedding,
        PresenceOccasion.casualOuting,
        PresenceOccasion.restaurant,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 4,
    ),
    PresenceLesson(
      id: 'pa_smile_professional_listening',
      category: PresenceCategory.smileExpressions,
      subgroup: 'Professional & Listening Expressions',
      title: 'Professional Expressions, Listening & Natural Eye Contact',
      shortDescription:
          'Look engaged, thoughtful, and composed during interviews, meetings, and conversations.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingVoice,
      hasVerifiedVideo: true,
      steps: [
        'Hold soft, friendly eye contact for 3–5 seconds at a time, then glance naturally away when thinking so it never feels like staring.',
        'While listening, offer occasional gentle nods and a relaxed, attentive brow.',
        'In professional settings, blend a calm composed gaze with a brief warm smile at greetings and transitions.',
        'When presenting to a group, connect warmly with one friendly face per thought before moving naturally across the room.',
      ],
      recommendedPosture:
          'Level head with slight attentive tilt while listening; relaxed throat and jaw.',
      handAndLegPositioning:
          'Keep chin off your hand so your expression stays alert and open.',
      commonMistakesToAvoid: [
        'Staring intensely without blinking, or avoiding eye contact completely.',
        'Looking at your phone or watch while someone is speaking to you.',
      ],
      practiceExerciseTitle: '3-Second Warm Eye Contact Drill',
      practiceExerciseInstruction:
          'Practice greeting yourself in the mirror with a relaxed gaze for 3 seconds, pausing calmly, and delivering one clear sentence.',
      mirrorPracticeCue:
          'Let your eyes smile slightly when greeting, then settle into calm attentive focus.',
      exampleSituations: [
        'Listening to a multi-part interview question',
        'Following a colleague’s update in a boardroom',
        'Speaking on stage or during a team presentation',
      ],
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.familyGathering,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 4,
    ),

    // =========================================================================
    // CATEGORY 4: COMMUNICATION & SPEAKING COACH (Basic, Pro, Social, Voice)
    // =========================================================================
    PresenceLesson(
      id: 'pa_comm_intro_basic',
      category: PresenceCategory.communicationCoach,
      subgroup: 'Basic Communication',
      title: 'Introducing Yourself, Clear Pace & Meaningful Questions',
      shortDescription:
          'Introduce yourself smoothly, speak at a calm pace, and listen without interrupting.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingVoice,
      hasVerifiedVideo: true,
      steps: [
        'Pause for one calm breath before saying your name clearly — never rush through your own name.',
        'Share one concise line about what you do or what brings you there.',
        'End with a genuine open question to invite easy two-way conversation.',
        'Listen fully until the other person finishes their thought before replying.',
      ],
      recommendedPosture:
          'Open chest so your voice carries warmly without needing to speak loudly.',
      handAndLegPositioning:
          'Use calm, open-palm gestures around waist-to-chest height rather than fidgeting.',
      commonMistakesToAvoid: [
        'Mumbling your name quickly or apologizing before introducing yourself.',
        'Jumping in mid-sentence before the other person finishes speaking.',
      ],
      practiceExerciseTitle: '30-Second Clear Introduction',
      practiceExerciseInstruction:
          'Say your name, your role or interest, and one warm question aloud at a slow, crisp pace.',
      speakingPrompts: [
        SpeakingPracticePrompt(
          question: 'How can I introduce myself naturally to someone new?',
          sampleAnswer:
              '“Hello, I’m [Your Name]. It’s lovely to meet you—how do you know the host today?”',
          coachingNote:
              'Slowing down slightly on your name communicates quiet self-assurance.',
        ),
        SpeakingPracticePrompt(
          question: 'How do I keep a new conversation flowing comfortably?',
          sampleAnswer:
              '“That sounds fascinating—what part of that project did you enjoy working on most?”',
          coachingNote:
              'Specific, open-ended questions shift focus effortlessly and relieve social pressure.',
        ),
      ],
      occasions: [
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.casualOuting,
        PresenceOccasion.restaurant,
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 5,
    ),
    PresenceLesson(
      id: 'pa_comm_interview_pro',
      category: PresenceCategory.communicationCoach,
      subgroup: 'Professional Communication',
      title: 'Job Interviews, Meetings & Explaining Your Work Clearly',
      shortDescription:
          'Answer interview questions calmly, introduce yourself in meetings, and present clearly.',
      durationLabel: '5 min',
      imageAsset: AppAssets.onboardingVoice,
      hasVerifiedVideo: true,
      steps: [
        'Use the Present → Past → Future rhythm for “Tell me about yourself” in under 60 seconds.',
        'Pause for two seconds after a tough question — calm thinking sounds far stronger than instant rambling.',
        'Structure work explanations simply: Goal → What I did → Impact.',
        'Finish sentences with steady, grounded intonation instead of trailing off with nervous upward inflection.',
      ],
      recommendedPosture:
          'Balanced upright seat with steady diaphragmatic breathing to anchor vocal clarity.',
      handAndLegPositioning:
          'Rest hands comfortably on the table and use measured gestures to emphasize key points.',
      commonMistakesToAvoid: [
        'Over-explaining or minimizing your own achievements with “I just helped a little.”',
        'Speeding up when you feel nervous during an interview answer.',
      ],
      practiceExerciseTitle: '1-Minute Work Explanation Drill',
      practiceExerciseInstruction:
          'Explain your current role or a proud achievement in 3 clear sentences using Goal → Action → Outcome.',
      speakingPrompts: [
        SpeakingPracticePrompt(
          question: 'Interviewer: “Tell me a little about yourself.”',
          sampleAnswer:
              '“I currently focus on [your role/field], where I enjoy solving [key focus]. Recently I led [one achievement], and I’m excited about this role because it aligns closely with where I want to contribute next.”',
          coachingNote:
              'Keep it crisp (45–60 seconds) and leave room for follow-up dialogue.',
        ),
        SpeakingPracticePrompt(
          question: 'Colleague in a meeting: “Can you walk us through your update?”',
          sampleAnswer:
              '“Certainly. We completed the first milestone on schedule, we’re finalizing review this afternoon, and the only decision we need today is sign-off on the launch date.”',
          coachingNote:
              'Lead with the headline first so busy teams immediately follow your clarity.',
        ),
      ],
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.publicPresentation,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
      ],
      contextOrder: 5,
    ),
    PresenceLesson(
      id: 'pa_comm_social_boundaries',
      category: PresenceCategory.communicationCoach,
      subgroup: 'Social Communication',
      title: 'Social Gatherings, Group Conversations & Polite Boundaries',
      shortDescription:
          'Join groups comfortably, shine at family gatherings, and handle intrusive questions gracefully.',
      durationLabel: '4 min',
      imageAsset: AppAssets.welcomeEditorial,
      hasVerifiedVideo: true,
      steps: [
        'Join a group smoothly by listening for a beat, smiling, and adding one thoughtful observation rather than forcing attention.',
        'At family gatherings, greet elders and hosts warmly with unhurried eye contact and a calm tone.',
        'When asked an uncomfortable personal question, smile calmly, offer a brief neutral line, and gently redirect the topic.',
        'You are always allowed to keep personal boundaries warmly and without guilt.',
      ],
      recommendedPosture:
          'Warm, grounded stance with relaxed shoulders that communicates quiet self-respect.',
      handAndLegPositioning:
          'Keep your posture open to the circle; avoid crossing arms tightly when setting a polite boundary.',
      commonMistakesToAvoid: [
        'Feeling pressured to over-explain personal life choices to satisfy intrusive questions.',
        'Withdrawing silently to your phone because joining a group feels daunting.',
      ],
      practiceExerciseTitle: 'Polite Redirect Practice',
      practiceExerciseInstruction:
          'Practice saying one warm boundary-plus-redirect sentence aloud with a calm smile until it feels effortless.',
      speakingPrompts: [
        SpeakingPracticePrompt(
          question: 'Relative at a gathering asks an uncomfortable personal question.',
          sampleAnswer:
              '“That’s kind of you to check in—things are going well, and I’m really focused on enjoying this season. How has your family been doing lately?”',
          coachingNote:
              'Warm tone + brief closure + question redirect keeps the room gracious while protecting your privacy.',
        ),
        SpeakingPracticePrompt(
          question: 'Joining an already active group conversation at an event.',
          sampleAnswer:
              '“Hello everyone—I couldn’t help hearing you mention travel plans. Are you heading somewhere soon?”',
          coachingNote:
              'Entering with curiosity makes groups immediately welcome you.',
        ),
      ],
      occasions: [
        PresenceOccasion.familyGathering,
        PresenceOccasion.wedding,
        PresenceOccasion.casualOuting,
        PresenceOccasion.restaurant,
      ],
      clothingTypes: [
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.westernCasual,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 5,
    ),
    PresenceLesson(
      id: 'pa_comm_voice_practice',
      category: PresenceCategory.communicationCoach,
      subgroup: 'Voice Practice',
      title: 'Voice Clarity, Pronunciation, Pace & Reducing Filler Words',
      shortDescription:
          'Replace rushed “um/like” fillers with calm, poised pauses and crisp articulation.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingVoice,
      hasVerifiedVideo: true,
      steps: [
        'Take a gentle belly breath before speaking so your voice stays steady to the very end of each sentence.',
        'Articulate word endings clearly — clear consonants matter more than speaking fast or loud.',
        'Whenever you sense an “um” or “actually” coming, close your lips softly for a one-second silent pause instead.',
        'Practice speaking 15% slower than your internal adrenaline wants during presentations or interviews.',
      ],
      recommendedPosture:
          'Uncompressed ribcage and relaxed throat so vocal tone sounds resonant and natural.',
      handAndLegPositioning:
          'Place one hand lightly over your abdomen during warm-up exercises to feel steady breath support.',
      commonMistakesToAvoid: [
        'Rushing through sentences on a single shallow breath.',
        'Judging yourself harshly for occasional filler words — gentle awareness reduces them naturally.',
      ],
      practiceExerciseTitle: '1-Minute Pause-Instead-of-Filler Drill',
      practiceExerciseInstruction:
          'Speak for one minute about your favorite book or recent workday, consciously pausing silently between thoughts.',
      speakingPrompts: [
        SpeakingPracticePrompt(
          question: 'How do I slow down when I catch myself rushing in a presentation?',
          sampleAnswer:
              'Finish your current sentence, pause for two full seconds, look calmly at one listener, and begin the next point with a fresh breath.',
          coachingNote:
              'A two-second pause feels long to the speaker but reads as confident authority to listeners.',
        ),
      ],
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.officeDailyRoutine,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 5,
    ),

    // =========================================================================
    // CATEGORY 5: BODY LANGUAGE & PERSONAL PRESENCE
    // =========================================================================
    PresenceLesson(
      id: 'pa_body_standing_presence',
      category: PresenceCategory.bodyLanguage,
      subgroup: 'Posture & Gestures',
      title: 'Standing Confidently, Relaxed Shoulders & Natural Gestures',
      shortDescription:
          'Stand evenly grounded with open shoulders, calm gestures, and respectful personal space.',
      durationLabel: '4 min',
      imageAsset: AppAssets.onboardingPoise,
      hasVerifiedVideo: true,
      steps: [
        'Distribute your weight comfortably across both feet roughly hip-width apart with soft, unlocked knees.',
        'Roll shoulders gently up, back, and down once to release workday tension.',
        'Let your hands rest lightly at your sides or clasped loosely at waist height when not gesturing.',
        'Respect comfortable personal space (roughly an arm’s length in professional settings) while keeping your torso warmly angled.',
      ],
      recommendedPosture:
          'Effortless vertical balance — ears softly above shoulders, chin parallel to the floor.',
      handAndLegPositioning:
          'Open, unhurried hand gestures matching your words; balanced stance without shifting anxiously from foot to foot.',
      commonMistakesToAvoid: [
        'Forcing an exaggerated stiff chest-out stance that tires your back.',
        'Hiding hands tightly behind your back or fidgeting with jewelry.',
      ],
      practiceExerciseTitle: '60-Second Grounded Stance Reset',
      practiceExerciseInstruction:
          'Stand near a window, soften your knees, drop your shoulders on an exhale, and hold a calm balanced stance for one minute.',
      occasions: [
        PresenceOccasion.publicPresentation,
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.casualOuting,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 2,
    ),
    PresenceLesson(
      id: 'pa_body_greeting_listening',
      category: PresenceCategory.bodyLanguage,
      subgroup: 'Greetings & Listening',
      title: 'Greeting People & Active Listening Body Language',
      shortDescription:
          'Make every handshake, namaste, and conversation feel warm, poised, and genuinely attentive.',
      durationLabel: '4 min',
      imageAsset: AppAssets.welcomeEditorial,
      hasVerifiedVideo: true,
      steps: [
        'Face the person you are greeting squarely, make warm eye contact, and offer a comfortable handshake or graceful namaste suited to the setting.',
        'Say a clear greeting (“Good morning, lovely to meet you”) at an unhurried tempo.',
        'While listening, keep your phone tucked away and turn your shoulders gently toward the speaker.',
        'Use calm head nods and uncrossed posture to show sincere engagement.',
      ],
      recommendedPosture:
          'Open, receptive stance or seat angled gently toward the speaker.',
      handAndLegPositioning:
          'Warm, comfortable grip for professional handshakes (never limp or crushing); palms neatly joined at heart level for a graceful namaste.',
      commonMistakesToAvoid: [
        'Glancing over someone’s shoulder while greeting them.',
        'Checking phone notifications mid-conversation.',
      ],
      practiceExerciseTitle: 'Warm Greeting Rehearsal',
      practiceExerciseInstruction:
          'Practice both a poised professional handshake greeting and a warm traditional namaste greeting with calm eye contact.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
        PresenceOccasion.restaurant,
        PresenceOccasion.officeDailyRoutine,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
      contextOrder: 1,
    ),
  ];

  /// Category 5 Companion Section: "Things to Avoid" — non-shaming, constructive alternatives.
  static const List<HabitToAvoidItem> habitsToAvoid = [
    HabitToAvoidItem(
      id: 'avoid_floor_gaze',
      habitTitle: 'Constantly looking at the floor',
      whyUnhelpful:
          'Keeping your gaze down is a very common nervous reflex, yet it can make you feel smaller and make others unsure whether you feel comfortable connecting.',
      kindAlternative:
          'Lift your gaze toward the horizon while walking, and rest your eyes softly near the speaker’s eyes or bridge of the nose during conversation.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
    ),
    HabitToAvoidItem(
      id: 'avoid_rushing_speech',
      habitTitle: 'Rushing while speaking',
      whyUnhelpful:
          'Adrenaline naturally speeds up speech, which can blur key points and leave you feeling breathless.',
      kindAlternative:
          'Take one quiet breath before answering and add a calm one-second pause between key ideas.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.officeDailyRoutine,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
    ),
    HabitToAvoidItem(
      id: 'avoid_interrupting',
      habitTitle: 'Interrupting others mid-thought',
      whyUnhelpful:
          'Jumping in often comes from enthusiasm or worry about forgetting a point, but it can disrupt conversational ease.',
      kindAlternative:
          'Jot down a quick keyword or hold a calm breath until the speaker finishes, then respond clearly.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.familyGathering,
        PresenceOccasion.restaurant,
        PresenceOccasion.casualOuting,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
    ),
    HabitToAvoidItem(
      id: 'avoid_adjusting_clothes',
      habitTitle: 'Repeatedly adjusting clothes out of nervousness',
      whyUnhelpful:
          'Tugging hems, straps, blazers, or saree pleats repeatedly can distract you from enjoying the moment.',
      kindAlternative:
          'Do one quick comfort check before entering the room, smooth fabric once when sitting, and let your hands rest calmly afterward.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.wedding,
        PresenceOccasion.familyGathering,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.restaurant,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
    ),
    HabitToAvoidItem(
      id: 'avoid_phone_checking',
      habitTitle: 'Excessive phone checking during conversations',
      whyUnhelpful:
          'Reaching for a phone is an understandable comfort habit in social spaces, yet it unintentionally signals distraction.',
      kindAlternative:
          'Keep your phone tucked inside your bag or face-down on silent during meals, interviews, and gatherings.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.restaurant,
        PresenceOccasion.familyGathering,
        PresenceOccasion.casualOuting,
        PresenceOccasion.wedding,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
    ),
    HabitToAvoidItem(
      id: 'avoid_forced_posture',
      habitTitle: 'Uncomfortable forced posture',
      whyUnhelpful:
          'Locking your back or pulling shoulders painfully far back quickly causes fatigue and makes movement look stiff.',
      kindAlternative:
          'Aim for easy, supported alignment where you can breathe deeply and move naturally.',
      occasions: [
        PresenceOccasion.jobInterview,
        PresenceOccasion.officeMeeting,
        PresenceOccasion.officeDailyRoutine,
        PresenceOccasion.publicPresentation,
        PresenceOccasion.wedding,
      ],
      clothingTypes: [
        PresenceClothing.westernFormal,
        PresenceClothing.westernCasual,
        PresenceClothing.saree,
        PresenceClothing.salwarKameez,
        PresenceClothing.dress,
        PresenceClothing.otherTraditional,
      ],
    ),
  ];

  /// Category 6: Structured 7-day Daily Confidence Challenges (guilt-free).
  static const List<PresenceDailyChallenge> dailyChallenges = [
    PresenceDailyChallenge(
      dayNumber: 1,
      title: 'Practise natural smiling for two minutes',
      focusArea: 'Smile & Expressions',
      durationLabel: '2 min',
      instructions: [
        'Stand comfortably in front of a mirror in soft natural light.',
        'Exhale once to unclench your jaw and soften your shoulders.',
        'Alternate gently between a calm neutral expression and a warm, effortless greeting smile.',
      ],
      encouragingMessage:
          'Warmth comes from ease, never perfection. Wonderful start!',
    ),
    PresenceDailyChallenge(
      dayNumber: 2,
      title: 'Practise walking with relaxed shoulders',
      focusArea: 'Walking Style',
      durationLabel: '3 min',
      instructions: [
        'Roll your shoulders gently up, back, and down once.',
        'Walk at a calm, unhurried pace across your room or hallway looking forward rather than down.',
        'Notice how steady breathing keeps your stride light and composed.',
      ],
      encouragingMessage:
          'Every calm step trains your body to feel at home in any room.',
    ),
    PresenceDailyChallenge(
      dayNumber: 3,
      title: 'Practise introducing yourself',
      focusArea: 'Communication Coach',
      durationLabel: '2 min',
      instructions: [
        'Pause for one calm breath before speaking.',
        'Say your full name clearly, share one sentence about what you do or enjoy, and end with a friendly question.',
        'Repeat twice at a relaxed, steady pace.',
      ],
      encouragingMessage:
          'Saying your own name clearly is a quiet act of self-respect.',
    ),
    PresenceDailyChallenge(
      dayNumber: 4,
      title: 'Practise sitting comfortably and confidently',
      focusArea: 'Sitting Style',
      durationLabel: '3 min',
      instructions: [
        'Approach a chair smoothly, smooth your outfit once if needed, and sit without rushing.',
        'Feel both feet supported comfortably and let your shoulders relax.',
        'Rest your hands calmly for 60 seconds without checking your phone or adjusting clothes.',
      ],
      encouragingMessage:
          'Comfort and poise always belong together — beautifully done.',
    ),
    PresenceDailyChallenge(
      dayNumber: 5,
      title: 'Practise speaking for one minute',
      focusArea: 'Voice Practice',
      durationLabel: '2 min',
      instructions: [
        'Pick any everyday topic you enjoy (a film, a recipe, or your work).',
        'Speak aloud for one full minute at a calm pace.',
        'Use silent one-second pauses whenever you want to gather your next thought.',
      ],
      encouragingMessage:
          'Your voice deserves unhurried space. Well done today!',
    ),
    PresenceDailyChallenge(
      dayNumber: 6,
      title: 'Practise natural eye contact during a conversation',
      focusArea: 'Body Language',
      durationLabel: '3 min',
      instructions: [
        'During one real conversation today, hold soft eye contact for 3–5 seconds while listening.',
        'Keep your phone tucked away so your attention feels calm and genuine.',
        'Offer a relaxed nod or brief warm smile as the other person speaks.',
      ],
      encouragingMessage:
          'Calm, genuine attention is one of the rarest forms of confidence.',
    ),
    PresenceDailyChallenge(
      dayNumber: 7,
      title: 'Complete a combined confidence ritual',
      focusArea: 'Full Personal Presence',
      durationLabel: '5 min',
      instructions: [
        'Step into a room with relaxed shoulders and a calm gaze.',
        'Greet warmly with a natural smile and say your 30-second introduction aloud.',
        'Take a seat comfortably, pause one breath, and share one clear thought at an unhurried pace.',
      ],
      encouragingMessage:
          'You brought movement, posture, expression, and voice together seamlessly — revisit any day whenever you like!',
    ),
  ];
}
