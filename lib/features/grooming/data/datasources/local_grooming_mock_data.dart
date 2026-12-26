import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/grooming_entities.dart';

/// Evidence-conscious, safe local mock catalog for Module 6:
/// - 7 Everyday Makeup Academy lessons
/// - 7 Hairstyle Studio guides
/// - 7 Skincare Coach educational sections (non-diagnostic)
/// - 5 Safe Homemade Face Mask education sections (no lemon/baking soda/harsh acids)
/// - 7 Personal Grooming lessons
/// - 4 Interactive Daily Grooming Checklists
/// - Curated savable beauty tips
abstract final class LocalGroomingMockData {
  static const String skincareEducationalDisclaimer =
      'Educational skincare guidance only — HerPresence does not diagnose or treat medical skin conditions. Consult a qualified dermatologist for persistent skin concerns.';

  static const String diyMaskSafetyDisclaimer =
      'Gentle cosmetic comfort only — homemade masks do not treat medical skin conditions. Always patch test first, and never apply lemon juice, baking soda, or harsh abrasives to facial skin.';

  static const List<BeautyTip> beautyTips = [
    BeautyTip(
      id: 'tip_daily_spf',
      categoryLabel: 'Daily Grooming Tip',
      title: 'Two-Finger Broad-Spectrum SPF',
      content:
          'Apply broad-spectrum SPF 30+ as the final step of your morning skincare routine—even on overcast days or near bright office windows.',
    ),
    BeautyTip(
      id: 'tip_blush_lift',
      categoryLabel: 'Everyday Makeup',
      title: 'Soft High-Cheekbone Blush',
      content:
          'Blend cream or satin blush gently upward from the mid-cheek toward the temple for a rested, natural flush.',
    ),
    BeautyTip(
      id: 'tip_fragrance_subtle',
      categoryLabel: 'Fragrance Etiquette',
      title: 'Arm-Length Scent Trail',
      content:
          'One or two light sprays on pulse points without rubbing wrists preserves top notes while remaining considerate in shared workspaces.',
    ),
    BeautyTip(
      id: 'tip_patch_test',
      categoryLabel: 'Safe Skincare',
      title: '24-Hour Inner-Forearm Patch Test',
      content:
          'Test any new moisturizer, serum, or gentle oatmeal mask on a small patch of your inner forearm 24 hours before applying to your face.',
    ),
  ];

  static const List<Map<String, dynamic>> lessonsJson = [
    // =========================================================================
    // FEATURE 2: EVERYDAY MAKEUP ACADEMY (7 Lessons)
    // =========================================================================
    {
      'id': 'makeup_01_five_min_natural',
      'category': 'makeup',
      'lessonNumber': 1,
      'title': 'Five-minute natural makeup',
      'subtitle':
          'Fresh, breathable polish in five effortless steps for busy mornings.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Tinted moisturizer or light skin tint with SPF',
        'Cream concealer matching your skin tone',
        'Neutral brow gel & curling mascara',
        'Sheer rose cream blush & tinted lip balm',
      ],
      'steps': [
        'Start on moisturized, sunscreen-protected skin and tap a pea-sized amount of skin tint across the center of the face.',
        'Spot-conceal only where needed under eyes or around redness with gentle patting motions.',
        'Brush brows upward with clear or softly tinted brow gel to frame the face.',
        'Tap cream blush across the upper cheeks and finish with one coat of mascara and sheer rose balm.',
      ],
      'safetyNote':
          'Clean brushes and sponges weekly with gentle soap to keep skin comfortable.',
      'keyTip':
          'Thin, well-blended layers always look fresher and wear better through the day than heavy coverage.',
      'tag': '5-Min Routine',
    },
    {
      'id': 'makeup_02_simple_office',
      'category': 'makeup',
      'lessonNumber': 2,
      'title': 'Simple office makeup',
      'subtitle':
          'Long-wearing, composed polish suited for boardrooms and video calls.',
      'imageAsset': AppAssets.welcomeEditorial,
      'estimatedMinutes': 8,
      'requiredProducts': [
        'Satin-finish foundation or BB cream',
        'Translucent setting powder (T-zone only)',
        'Soft taupe matte eyeshadow & brown/black mascara',
        'Dusty rose or muted terracotta satin lipstick',
      ],
      'steps': [
        'Prep skin with lightweight moisturizer and let sunscreen settle for 2–3 minutes.',
        'Even out complexion lightly and set only the T-zone with a small brush so cheeks stay softly luminous.',
        'Sweep a neutral taupe matte shadow across the lid and curl lashes before applying mascara.',
        'Apply a comfortable dusty-rose satin lipstick and blot once with tissue for lasting wear.',
      ],
      'safetyNote':
          'Check expiration dates on mascara every 3–4 months to protect eye comfort.',
      'keyTip':
          'Soft satin textures photograph cleanly under office LEDs and laptop cameras without looking chalky.',
      'tag': 'Workplace',
    },
    {
      'id': 'makeup_03_party_makeup',
      'category': 'makeup',
      'lessonNumber': 3,
      'title': 'Party makeup',
      'subtitle':
          'Luminous evening refinement balancing one focal feature—either softly defined eyes or a statement lip.',
      'imageAsset': AppAssets.onboardingVoice,
      'estimatedMinutes': 12,
      'requiredProducts': [
        'Hydrating primer & buildable satin foundation',
        'Champagne shimmer + warm bronze eyeshadows',
        'Soft kohl liner & lengthening mascara',
        'Fine pearl highlighter & rosewood or berry lip colour',
      ],
      'steps': [
        'Choose your focal point first: warm bronze shimmer eyes with a rose-nude lip, OR clean winged liner with a deep rosewood lip.',
        'Build complexion coverage smoothly in thin layers and add subtle warmth along the cheekbones.',
        'Press champagne shimmer gently onto the center of the eyelid with a fingertip for soft evening light.',
        'Finish with a touch of fine highlighter on the high cheekbones and a light mist of setting spray.',
      ],
      'safetyNote':
          'Always remove evening makeup thoroughly with a gentle cleanser before sleep.',
      'keyTip':
          'Balancing one bold feature with one soft feature keeps evening looks timeless and effortless.',
      'tag': 'Evening',
    },
    {
      'id': 'makeup_04_lipstick_selection',
      'category': 'makeup',
      'lessonNumber': 4,
      'title': 'Lipstick colour selection',
      'subtitle':
          'Find everyday nudes, dusty roses, and festive reds that harmonize naturally with your undertone.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Hydrating lip balm',
        'Lip liner close to your natural lip shade',
        '2–3 lip shades (everyday rose, warm nude, evening berry/red)',
      ],
      'steps': [
        'Start by comparing shades against your natural lip tone—your best everyday shade is usually 1–2 tones deeper than your bare lips.',
        'Warm undertones shine in peach-rose, warm terracotta, and brick reds; cool undertones glow in dusty mauve, rosewood, and blue-based reds.',
        'Neutral undertones can wear both warm rosy nudes and soft berry shades effortlessly.',
        'Exfoliate gently with a damp cloth, apply balm, blot excess, and swipe colour smoothly from the center outward.',
      ],
      'safetyNote':
          'Avoid sharing lip products and skip formulas with strong fragrances if lips feel chapped.',
      'keyTip':
          'Testing a lipstick next to your face in natural daylight gives a far truer read than swatching on the back of your hand.',
      'tag': 'Colour Guide',
    },
    {
      'id': 'makeup_05_blush_application',
      'category': 'makeup',
      'lessonNumber': 5,
      'title': 'Blush application',
      'subtitle':
          'Create a natural, lifted warmth tailored to your comfort and facial harmony.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Cream, liquid, or soft powder blush',
        'Fluffy angled brush or clean fingertips',
        'Clean blending sponge',
      ],
      'steps': [
        'Smile softly to locate the apples of your cheeks, then start application slightly higher toward the outer cheekbone.',
        'Tap off excess powder (or warm a tiny dot of cream blush on the back of your hand first).',
        'Blend gently upward toward the temple using light tapping strokes rather than dragging.',
        'Soften edges with a clean brush or sponge so there are no harsh lines.',
      ],
      'safetyNote':
          'Choose fragrance-free, non-comedogenic formulas if your cheeks flush or irritate easily.',
      'keyTip':
          'Less is more—building two sheer layers gives the most lifelike finish.',
      'tag': 'Technique',
    },
    {
      'id': 'makeup_06_basic_eye_makeup',
      'category': 'makeup',
      'lessonNumber': 6,
      'title': 'Basic eye makeup',
      'subtitle':
          'Simple two-shade eyeshadow blending, soft tightlining, and clean mascara definition.',
      'imageAsset': AppAssets.welcomeEditorial,
      'estimatedMinutes': 7,
      'requiredProducts': [
        'Neutral matte transition shade (taupe or warm beige)',
        'Slightly deeper brown shade for lash line definition',
        'Fluffy blending brush, lash curler & mascara',
      ],
      'steps': [
        'Sweep a matte shade slightly deeper than your skin tone smoothly across the lid and crease using windshield-wiper motions.',
        'Press a soft brown shadow or pencil gently right along the upper lash roots instead of drawing a thick line.',
        'Curl lashes gently at the base for 5 seconds, then wiggle mascara upward from root to tip.',
        'Comb through with a clean spoolie if lashes clump for an airy, refined finish.',
      ],
      'safetyNote':
          'Never apply liner on the inner wet waterline if your eyes are sensitive or you wear contact lenses.',
      'keyTip':
          'A deep espresso brown liner looks softer and more refined for daytime than stark jet black.',
      'tag': 'Eyes',
    },
    {
      'id': 'makeup_07_skin_undertone',
      'category': 'makeup',
      'lessonNumber': 7,
      'title': 'Makeup according to skin undertone',
      'subtitle':
          'Understand warm, cool, neutral, and olive undertones to choose flattering bases, blushes, and metals.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Natural window daylight mirror',
        'Foundation samples to swatch along the jawline',
      ],
      'steps': [
        'Observe your skin in natural daylight: warm undertones lean golden/peach, cool lean rosy/pink, neutral blends both, and olive carries subtle muted green-gold.',
        'Swatch base shades along your jawline and blend—the right match disappears seamlessly into your neck.',
        'Warm & olive tones harmonize with peach, warm rose, and bronze; cool tones shine in dusty rose, plum, and soft taupe.',
        'Remember undertone is independent of skin depth—every shade from fair to deep can be warm, cool, neutral, or olive.',
      ],
      'safetyNote':
          'All skin depths and undertones are equally luminous—makeup is simply about harmony and comfort.',
      'keyTip':
          'Always check your foundation shade in natural window light before buying a full bottle.',
      'tag': 'Undertones',
    },

    // =========================================================================
    // FEATURE 3: HAIRSTYLE STUDIO (7 Guides)
    // =========================================================================
    {
      'id': 'hair_01_office',
      'category': 'hairstyles',
      'lessonNumber': 1,
      'title': 'Office hairstyles',
      'subtitle':
          'Composed low chignons, sleek half-up styles, and softly pinned waves that stay tidy all workday.',
      'imageAsset': AppAssets.welcomeEditorial,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Wide-tooth comb or boar-bristle brush',
        'Snag-free silk scrunchie or matte claw clip',
        'Lightweight smoothing serum',
      ],
      'steps': [
        'Brush hair smoothly with a drop of lightweight serum focused only on mid-lengths and ends.',
        'Create a clean center or soft side part and gather hair gently at the nape.',
        'Twist into a relaxed low chignon or secure with a minimalist ivory or tortoiseshell claw clip.',
        'Release two soft face-framing strands if desired so the look stays approachable and comfortable.',
      ],
      'safetyNote':
          'Keep buns and ponytails comfortable—avoid tight tension at the hairline to prevent headaches and traction stress.',
      'keyTip':
          'A low nape chignon pairs effortlessly with tailored blazers and stays comfortable against office chair headrests.',
      'tag': 'Office',
    },
    {
      'id': 'hair_02_casual',
      'category': 'hairstyles',
      'lessonNumber': 2,
      'title': 'Casual hairstyles',
      'subtitle':
          'Effortless soft waves, loose side braids, and relaxed claw-clip twists for weekends and travel.',
      'imageAsset': AppAssets.onboardingVoice,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Leave-in conditioning mist',
        'Neutral claw clip or silk ribbon',
        'Wide-tooth detangling comb',
      ],
      'steps': [
        'Mist mid-lengths lightly with leave-in conditioner to refresh natural texture.',
        'Gather the top third of your hair softly back and secure with a muted-gold barrette or mini clip.',
        'Or sweep hair into a loose low braid tied with a dusty-rose silk ribbon.',
        'Gently loosen the crown with fingertips for airy, unhurried movement.',
      ],
      'safetyNote':
          'Use silk or satin scrunchies instead of bare rubber elastics to minimize breakage.',
      'keyTip':
          'Working with your natural wave, curl, or straight texture creates the most effortless casual elegance.',
      'tag': 'Casual',
    },
    {
      'id': 'hair_03_short_hair',
      'category': 'hairstyles',
      'lessonNumber': 3,
      'title': 'Hairstyles for short hair',
      'subtitle':
          'Chic tucked bobs, textured side parts, and minimalist pearl pins for pixies and chin-length cuts.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Lightweight texturizing cream or mousse',
        'Minimalist muted-gold hairpins',
        'Round brush (optional)',
      ],
      'steps': [
        'Warm a pea-sized touch of light styling cream between palms and finger-comb through ends for definition.',
        'Tuck one side neatly behind your ear and anchor with two parallel muted-gold pins.',
        'Flip your part slightly off-center for instant natural crown volume.',
        'Keep neckline and sideburns neat between trims for a tailored silhouette.',
      ],
      'safetyNote':
          'Use a heat protectant spray whenever blow-drying or flat-ironing short layers.',
      'keyTip':
          'One tucked side with delicate earrings highlights the collarbone and frames your face beautifully.',
      'tag': 'Short Hair',
    },
    {
      'id': 'hair_04_medium_hair',
      'category': 'hairstyles',
      'lessonNumber': 4,
      'title': 'Hairstyles for medium hair',
      'subtitle':
          'Polished French twists, half-up knots, and airy blowout bends tailored for shoulder-length hair.',
      'imageAsset': AppAssets.welcomeEditorial,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Heat protectant & lightweight smoothing mist',
        'Medium claw clip & bobby pins',
      ],
      'steps': [
        'For a quick French twist, gather hair at the nape, twist upward once, and secure cleanly with a medium claw clip.',
        'For a soft half-up style, take two front sections above the ears and knot or pin neatly at the back.',
        'Use a soft brush to curve the ends gently inward or outward depending on your mood.',
      ],
      'safetyNote':
          'Avoid sleeping with wet hair tightly tied to reduce mid-shaft snapping.',
      'keyTip':
          'Shoulder-length cuts hold half-up styles with balanced fullness without feeling heavy.',
      'tag': 'Medium Hair',
    },
    {
      'id': 'hair_05_long_hair',
      'category': 'hairstyles',
      'lessonNumber': 5,
      'title': 'Hairstyles for long hair',
      'subtitle':
          'Weight-balanced low braids, sleek wrapped ponytails, and airy silk-scarf updos.',
      'imageAsset': AppAssets.onboardingPoise,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Detangling brush & snag-free hair tie',
        'Dusty-rose or ivory silk hair scarf',
        'Nourishing light hair oil (1–2 drops)',
      ],
      'steps': [
        'Detangle gently starting from the ends and working upward toward the roots.',
        'Gather hair at the lower back of the head to distribute weight comfortably.',
        'Wrap a small strand of hair around the elastic (or tie a silk scarf around the base) for instant editorial polish.',
        'Smooth 1 drop of lightweight oil over the very ends to tame frizz.',
      ],
      'safetyNote':
          'Distribute weight low at the nape or in braids to avoid scalp soreness from heavy high ponytails.',
      'keyTip':
          'A low wrapped ponytail keeps long hair sleek and distraction-free during presentations and dinners.',
      'tag': 'Long Hair',
    },
    {
      'id': 'hair_06_quick_morning',
      'category': 'hairstyles',
      'lessonNumber': 6,
      'title': 'Quick morning hairstyles',
      'subtitle':
          'Two-minute polished styles for mornings when time is short.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 2,
      'requiredProducts': [
        'Wide-tooth comb',
        'Matte neutral claw clip or silk headband',
      ],
      'steps': [
        'Option 1 (60 sec): Comb hair back softly and clip into a sleek vertical claw-clip twist.',
        'Option 2 (90 sec): Slide on a soft beige or dusty-rose padded headband to frame hair neatly off your face.',
        'Option 3 (2 min): Gather a low side-parted ponytail and smooth flyaways gently with a drop of hand cream or serum.',
      ],
      'safetyNote':
          'Choose smooth-edged headbands that do not pinch behind the ears.',
      'keyTip':
          'Keeping a neutral claw clip and silk scrunchie in your daily bag rescues any windy commute in seconds.',
      'tag': '2-Min Quick',
    },
    {
      'id': 'hair_07_hair_care_education',
      'category': 'hairstyles',
      'lessonNumber': 7,
      'title': 'Basic hair-care education',
      'subtitle':
          'Gentle scalp cleansing, conditioning mid-lengths, heat protection, and mindful brushing.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Gentle shampoo suited to your scalp type',
        'Hydrating conditioner & microfiber towel',
        'Wide-tooth comb & heat protectant',
      ],
      'steps': [
        'Focus shampoo gently on your scalp with fingertips (not nails) and rinse with lukewarm water.',
        'Apply conditioner from mid-lengths to ends, letting it sit 2–3 minutes before rinsing.',
        'Pat—never rub vigorously—with a soft cotton T-shirt or microfiber towel.',
        'Always apply heat protectant before hot styling and schedule light end trims every 8–12 weeks.',
      ],
      'safetyNote':
          'Persistent scalp irritation or sudden hair shedding should be evaluated by a healthcare professional or dermatologist.',
      'keyTip':
          'Healthy shine starts with gentle detangling from the ends upward and sleeping on a smooth pillowcase.',
      'tag': 'Hair Care',
    },

    // =========================================================================
    // FEATURE 4: SKINCARE COACH (7 Non-Diagnostic Educational Sections)
    // =========================================================================
    {
      'id': 'skin_01_skin_types',
      'category': 'skincare',
      'lessonNumber': 1,
      'title': 'Understanding skin types',
      'subtitle':
          'Learn how normal, dry, oily, combination, and sensitive skin typically feel so you can pick gentle products.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Gentle pH-balanced cleanser',
        'Clean soft towel',
      ],
      'steps': [
        'Wash your face gently, pat dry, and observe how your skin feels 30–60 minutes later without products.',
        'Tight or flaky feelings often point to dry skin; overall shine suggests oily skin; shine mainly in the T-zone indicates combination skin.',
        'Skin that stings or flushes easily with new products benefits from minimalist, fragrance-free formulas.',
        'Remember skin needs can shift with seasons, humidity, travel, and stress.',
      ],
      'safetyNote':
          'This is general cosmetic education, not a medical skin diagnosis—see a dermatologist for persistent redness, breakouts, or discomfort.',
      'keyTip':
          'Choosing textures by comfort (light gel for oilier days, richer cream for drier days) keeps routines simple.',
      'tag': 'Foundations',
    },
    {
      'id': 'skin_02_morning_routine',
      'category': 'skincare',
      'lessonNumber': 2,
      'title': 'Morning skincare routine',
      'subtitle':
          'A calm three-step morning foundation: gentle cleanse, moisturize, and broad-spectrum sunscreen.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Mild facial cleanser (or lukewarm water rinse if very dry)',
        'Lightweight daily moisturizer',
        'Broad-spectrum SPF 30+ sunscreen',
      ],
      'steps': [
        'Cleanse softly with lukewarm water (and a gentle cleanser if needed) and pat damp.',
        'Apply moisturizer while skin is slightly damp to help lock in surface hydration.',
        'Finish with generous broad-spectrum SPF 30+ across face, ears, and neck.',
        'Allow 2–3 minutes to settle before applying makeup.',
      ],
      'safetyNote':
          'Introduce only one new product at a time so you can tell what your skin genuinely enjoys.',
      'keyTip':
          'Consistency with three gentle steps outperforms a complicated ten-step routine.',
      'tag': 'Morning',
    },
    {
      'id': 'skin_03_evening_routine',
      'category': 'skincare',
      'lessonNumber': 3,
      'title': 'Evening skincare routine',
      'subtitle':
          'Unwind and cleanse away daily sunscreen, makeup, and city dust, then replenish moisture overnight.',
      'imageAsset': AppAssets.onboardingVoice,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Gentle makeup remover or cleansing balm (when wearing makeup/SPF)',
        'Mild water-based cleanser',
        'Comforting barrier-supporting moisturizer & lip balm',
      ],
      'steps': [
        'Dissolve sunscreen and eye makeup gently with micellar water or a mild cleansing balm.',
        'Follow with a soft lukewarm cleanse for 30–60 seconds, then pat dry with a clean towel.',
        'Smooth on a replenishing moisturizer across face and neck, plus a swipe of nourishing lip balm.',
      ],
      'safetyNote':
          'Avoid hot water and harsh scrubbing brushes—they can disrupt the skin barrier.',
      'keyTip':
          'Treating evening cleansing as a quiet 3-minute wind-down helps both skin comfort and sleep.',
      'tag': 'Evening',
    },
    {
      'id': 'skin_04_moisturizer_education',
      'category': 'skincare',
      'lessonNumber': 4,
      'title': 'Moisturizer education',
      'subtitle':
          'Understand humectants, emollients, and occlusives to support a comfortable, supple skin barrier.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Fragrance-free gel, lotion, or cream moisturizer suited to climate',
      ],
      'steps': [
        'Humectants (like glycerin or hyaluronic acid) draw water into the outer layer of skin.',
        'Emollients (like ceramides or squalane) soften and smooth skin texture.',
        'Apply moisturizer onto slightly damp skin right after cleansing for best hydration retention.',
        'Do not forget your neck and the backs of your hands.',
      ],
      'safetyNote':
          'Even oilier skin benefits from lightweight, non-comedogenic hydration.',
      'keyTip':
          'Look for simple barrier-friendly ingredients like glycerin, panthenol, and ceramides.',
      'tag': 'Barrier Care',
    },
    {
      'id': 'skin_05_sunscreen_education',
      'category': 'skincare',
      'lessonNumber': 5,
      'title': 'Sunscreen education',
      'subtitle':
          'Daily broad-spectrum UV protection for long-term skin comfort and even tone.',
      'imageAsset': AppAssets.onboardingPoise,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Broad-spectrum SPF 30 or higher sunscreen (mineral or chemical)',
      ],
      'steps': [
        'Choose broad-spectrum SPF 30+ (protecting against both UVA and UVB rays) with a finish you enjoy wearing daily.',
        'Use roughly two finger-lengths of product for full face and neck coverage.',
        'Reapply every 2 hours when outdoors in direct sunlight, or pair with shade, sunglasses, and a hat.',
        'Apply daily even on cloudy mornings, as UVA rays pass through clouds and glass.',
      ],
      'safetyNote':
          'Sunscreen is preventive care—always consult a doctor for any changing or unusual spots on the skin.',
      'keyTip':
          'The best sunscreen is simply the comfortable, no-white-cast formula you will happily apply every morning.',
      'tag': 'UV Protection',
    },
    {
      'id': 'skin_06_hydration_guidance',
      'category': 'skincare',
      'lessonNumber': 6,
      'title': 'Basic hydration guidance',
      'subtitle':
          'Support comfortable skin from outside and inside through humidity awareness, gentle cleansing, and steady water intake.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Reusable water bottle',
        'Gentle hydrating moisturizer & lip balm',
      ],
      'steps': [
        'Sip water steadily through the day and include water-rich fruits and vegetables in meals.',
        'Avoid overly hot showers and overly dry air-conditioned drafts when possible.',
        'Seal moisture in with lotion right after bathing while skin is still slightly damp.',
      ],
      'safetyNote':
          'Topical moisturizers and gentle cleansing are essential alongside drinking water—hydration alone does not replace barrier care.',
      'keyTip':
          'Keeping a small unscented hand cream and lip balm on your desk prevents midday dryness.',
      'tag': 'Hydration',
    },
    {
      'id': 'skin_07_sensitive_skin',
      'category': 'skincare',
      'lessonNumber': 7,
      'title': 'Sensitive skin precautions',
      'subtitle':
          'Keep reactive skin calm with short ingredient lists, patch testing, and avoiding harsh friction.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Fragrance-free gentle cleanser',
        'Minimalist barrier cream',
      ],
      'steps': [
        'Choose fragrance-free, dye-free formulas with short, simple ingredient lists.',
        'Avoid layering multiple strong exfoliating acids or scrubs simultaneously.',
        'Patch test every new skincare product on your inner arm before full facial application.',
        'If stinging, burning, or swelling occurs, rinse immediately with cool water and pause use.',
      ],
      'safetyNote':
          'This is educational precaution only—please consult a dermatologist for rashes, eczema, rosacea, or allergic reactions.',
      'keyTip':
          'When skin feels stressed, step back to just lukewarm water, bland moisturizer, and gentle sunscreen.',
      'tag': 'Sensitive Care',
    },

    // =========================================================================
    // FEATURE 5: HOMEMADE FACE MASK EDUCATION (5 Safe, Evidence-Conscious Guides)
    // =========================================================================
    {
      'id': 'mask_01_oatmeal_based',
      'category': 'homemade_masks',
      'lessonNumber': 1,
      'title': 'Oatmeal-based masks',
      'subtitle':
          'Learn how finely ground plain oats make a gentle, soothing comfort mask for occasional pampering.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 10,
      'requiredProducts': [
        '2 tablespoons finely ground plain colloidal or rolled oats',
        '2–3 tablespoons clean lukewarm water (or plain aloe gel if tolerated)',
        'Clean small ceramic bowl & soft damp washcloth',
      ],
      'steps': [
        'Grind plain unflavored oats into a fine, silky powder so there are no sharp edges.',
        'Mix with clean lukewarm water until it forms a soft, spreadable paste.',
        'After passing a 24-hour patch test, smooth a thin layer onto clean skin, avoiding eyes and lips.',
        'Rest calmly for 8–10 minutes (never let it crack dry), then rinse gently with lukewarm water and apply moisturizer.',
      ],
      'safetyNote':
          'DIY masks are for gentle cosmetic comfort only and do not treat medical skin conditions. Avoid if you have an oat sensitivity.',
      'keyTip':
          'Rinsing while the oatmeal paste is still soft prevents unnecessary friction on delicate skin.',
      'tag': 'Gentle DIY',
    },
    {
      'id': 'mask_02_gentle_ingredients',
      'category': 'homemade_masks',
      'lessonNumber': 2,
      'title': 'Gentle skincare ingredients',
      'subtitle':
          'Know which mild kitchen ingredients are generally gentler—and which harsh items to keep off your face.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Plain finely milled oats or pure unscented aloe gel',
        'Clean water & gentle everyday moisturizer',
      ],
      'steps': [
        'Gentler cosmetic comfort options (if you have no allergies): finely ground oats, pure soothing aloe vera gel, or cool cucumber slices over closed eyelids.',
        'NEVER apply lemon juice (highly acidic and causes phototoxic irritation), baking soda (harsh alkaline pH that disrupts the skin barrier), or toothpaste to your face.',
        'Avoid coarse sugar, salt, or walnut shell scrubs on facial skin—they create micro-irritation.',
        'Remember professionally formulated skincare undergoes stability and pH testing that kitchen mixes cannot replicate.',
      ],
      'safetyNote':
          'Never use lemon juice, baking soda, vinegar, or undiluted essential oils on facial skin.',
      'keyTip':
          'When in doubt, a fragrance-free pharmacy moisturizer is safer and more effective than an untested DIY mix.',
      'tag': 'Ingredient Safety',
    },
    {
      'id': 'mask_03_safe_preparation',
      'category': 'homemade_masks',
      'lessonNumber': 3,
      'title': 'Safe preparation and usage',
      'subtitle':
          'Hygiene essentials for preparing single-use homemade comfort masks safely.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Freshly washed hands, clean bowl & clean spoon',
        'Filtered or clean lukewarm water',
      ],
      'steps': [
        'Wash your hands and utensils thoroughly with warm soapy water before mixing.',
        'Prepare only a single-use portion—never store homemade masks in the fridge for later, as they contain no preservatives.',
        'Keep contact time short (5–10 minutes) and rinse completely with lukewarm water.',
        'Follow immediately with your usual gentle moisturizer.',
      ],
      'safetyNote':
          'Discard any leftover homemade mixture immediately after use to avoid bacterial contamination.',
      'keyTip':
          'Treat DIY masks as an occasional once-a-week relaxation ritual rather than a daily step.',
      'tag': 'Safe Usage',
    },
    {
      'id': 'mask_04_patch_testing',
      'category': 'homemade_masks',
      'lessonNumber': 4,
      'title': 'Patch testing',
      'subtitle':
          'A simple 24-hour check to verify your skin tolerates any new product or gentle mask comfortably.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 3,
      'requiredProducts': [
        'Small amount of the new product or mask',
        'Clean inner forearm area',
      ],
      'steps': [
        'Apply a coin-sized dab of the mixture or new skincare product to clean skin on your inner forearm.',
        'Leave for the intended usage duration (or overnight for leave-on creams), then rinse.',
        'Observe the area over the next 24 hours for any redness, itching, bumps, or warmth.',
        'Only apply to your face if the test patch stays completely calm and comfortable.',
      ],
      'safetyNote':
          'If any irritation develops during patch testing, wash off immediately and do not use the ingredient on your face.',
      'keyTip':
          'Patch testing takes 10 seconds and prevents days of unnecessary facial irritation.',
      'tag': 'Safety First',
    },
    {
      'id': 'mask_05_allergy_precautions',
      'category': 'homemade_masks',
      'lessonNumber': 5,
      'title': 'Allergy precautions',
      'subtitle':
          'Stay mindful of food sensitivities, botanical allergies, and broken skin before trying any topical mask.',
      'imageAsset': AppAssets.onboardingVoice,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Awareness of your known food or botanical allergies',
      ],
      'steps': [
        'Never apply ingredients you are allergic to eating (such as dairy, honey/pollen, nuts, or specific plants).',
        'Avoid using DIY masks on sunburned, cracked, actively irritated, or broken skin.',
        'Rinse immediately with cool water if you notice tingling, stinging, or tightness—"tingling" is a sign of irritation, not effectiveness.',
        'Consult a doctor or dermatologist for medical skin concerns rather than relying on home remedies.',
      ],
      'safetyNote':
          'Homemade masks do not diagnose, cure, or treat acne, hyperpigmentation, or dermatological conditions.',
      'keyTip':
          'Calm skin feels comfortable and quiet—never stingy or tight.',
      'tag': 'Precautions',
    },

    // =========================================================================
    // FEATURE 6: PERSONAL GROOMING (7 Lessons)
    // =========================================================================
    {
      'id': 'groom_01_nail_care',
      'category': 'personal_grooming',
      'lessonNumber': 1,
      'title': 'Nail care',
      'subtitle':
          'Keep nails clean, smoothly shaped, and hydrated—whether bare, buffed, or softly polished.',
      'imageAsset': AppAssets.onboardingStyle,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Fine glass nail file',
        'Cuticle oil or gentle hand cream',
        'Optional sheer neutral polish',
      ],
      'steps': [
        'Trim nails evenly to a comfortable practical length and smooth edges in one direction with a fine file.',
        'Massage a drop of cuticle oil or hand cream into nail beds instead of aggressively cutting cuticles.',
        'Clean gently under nails with a soft nail brush during handwashing.',
        'Bare, clean nails or sheer ivory/dusty-rose polish always look effortlessly refined.',
      ],
      'safetyNote':
          'Avoid cutting living cuticles deeply, as they protect the nail bed from infection.',
      'keyTip':
          'Removing chipped polish promptly keeps hands looking polished in under two minutes.',
      'tag': 'Hands',
    },
    {
      'id': 'groom_02_hand_foot_care',
      'category': 'personal_grooming',
      'lessonNumber': 2,
      'title': 'Hand and foot care',
      'subtitle':
          'Simple moisture and comfort habits for soft hands and rested feet in every season.',
      'imageAsset': AppAssets.onboardingPoise,
      'estimatedMinutes': 6,
      'requiredProducts': [
        'Unscented or softly scented hand cream',
        'Rich foot lotion & breathable cotton socks',
      ],
      'steps': [
        'Apply hand cream after washing hands and dab a touch of sunscreen onto the backs of hands in the morning.',
        'Wash and thoroughly dry feet daily, especially between toes.',
        'Smooth rich foot cream over heels before bed and slip on soft cotton socks twice a week.',
        'Rotate shoes so pairs air out completely between wears.',
      ],
      'safetyNote':
          'Avoid aggressive metal heel scrapers—gentle moisturizing keeps skin healthy and intact.',
      'keyTip':
          'Well-cared-for hands naturally enhance confident gestures during introductions and meetings.',
      'tag': 'Self-Care',
    },
    {
      'id': 'groom_03_personal_hygiene',
      'category': 'personal_grooming',
      'lessonNumber': 3,
      'title': 'Personal hygiene',
      'subtitle':
          'Consistent everyday freshness habits that anchor quiet physical comfort and self-assurance.',
      'imageAsset': AppAssets.avatarElena,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Mild body wash & comfortable deodorant',
        'Toothbrush, floss & tongue cleaner',
        'Clean cotton towels',
      ],
      'steps': [
        'Shower regularly with lukewarm water and mild soap, paying gentle attention to underarms and feet.',
        'Maintain daily oral freshness: brush twice daily, floss gently, and hydrate regularly.',
        'Apply gentle deodorant onto clean, completely dry skin.',
        'Swap face and bath towels regularly so fabrics stay fresh and soft.',
      ],
      'safetyNote':
          'Use gentle, fragrance-free cleansers for sensitive areas and avoid harsh scented wipes.',
      'keyTip':
          'Feeling physically fresh and comfortable quietly lifts your confidence in every room.',
      'tag': 'Daily Basics',
    },
    {
      'id': 'groom_04_hair_maintenance',
      'category': 'personal_grooming',
      'lessonNumber': 4,
      'title': 'Hair maintenance',
      'subtitle':
          'Weekly wash rhythm, clean brushes, and simple overnight habits for tidy, luminous hair.',
      'imageAsset': AppAssets.welcomeEditorial,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Clean hairbrush & wide-tooth comb',
        'Satin pillowcase or loose braid before sleep',
      ],
      'steps': [
        'Clean hairbrushes every 1–2 weeks in warm soapy water to remove product buildup and dust.',
        'Follow a wash schedule that keeps your scalp feeling clean without over-stripping.',
        'Before bed, gently detangle and loosely braid or use a smooth pillowcase to minimize morning frizz.',
      ],
      'safetyNote':
          'Keep combs and brushes personal and let them air-dry fully bristles-down.',
      'keyTip':
          'Clean styling tools instantly make hair look fresher and shinier between washes.',
      'tag': 'Maintenance',
    },
    {
      'id': 'groom_05_fragrance_etiquette',
      'category': 'personal_grooming',
      'lessonNumber': 5,
      'title': 'Fragrance etiquette',
      'subtitle':
          'Wear signature scent softly and considerately in offices, transit, and dining spaces.',
      'imageAsset': AppAssets.stylistCuratedLook,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Light eau de toilette, perfume, or unscented body lotion',
      ],
      'steps': [
        'Apply fragrance onto moisturized pulse points (wrists or collarbone) from 15 cm away.',
        'Let scent dry naturally—avoid rubbing wrists together, which dulls delicate top notes.',
        'Stick to 1–2 light spritzes for enclosed workplaces and dining rooms; skip heavy scent in fragrance-free spaces.',
      ],
      'safetyNote':
          'Avoid spraying alcohol-based perfume directly onto irritated skin or delicate silk jewelry.',
      'keyTip':
          'A refined fragrance should be discovered only when someone leans in to say hello—never announced across the room.',
      'tag': 'Etiquette',
    },
    {
      'id': 'groom_06_clothing_cleanliness',
      'category': 'personal_grooming',
      'lessonNumber': 6,
      'title': 'Clothing cleanliness',
      'subtitle':
          'Simple steaming, lint-rolling, shoe wiping, and fabric care that make any wardrobe look elevated.',
      'imageAsset': AppAssets.stylistCuratedLook,
      'estimatedMinutes': 5,
      'requiredProducts': [
        'Handheld garment steamer or iron',
        'Lint roller & soft shoe cloth',
      ],
      'steps': [
        'Check outfits the evening before for loose threads, missing buttons, or faint collar marks.',
        'Steam creases out of blouses, kurtis, and blazers so fabrics drape cleanly.',
        'Run a lint roller over dark trousers and jackets and wipe shoes cleanly with a damp cloth.',
        'Air structured blazers on wide wooden hangers after wear before returning them to your closet.',
      ],
      'safetyNote':
          'Check garment care labels before steaming delicate silks or embellished fabrics.',
      'keyTip':
          'Crisp, lint-free, well-pressed basics always look more luxurious than wrinkled designer pieces.',
      'tag': 'Wardrobe Care',
    },
    {
      'id': 'groom_07_professional_grooming',
      'category': 'personal_grooming',
      'lessonNumber': 7,
      'title': 'Professional grooming',
      'subtitle':
          'A quick 60-second mirror check before meetings, interviews, and presentations.',
      'imageAsset': AppAssets.welcomeEditorial,
      'estimatedMinutes': 4,
      'requiredProducts': [
        'Pocket mirror or phone check',
        'Compact blotting paper, lip balm & travel comb',
      ],
      'steps': [
        'Check collar alignment, blazer lapels, and strap placement in a quick mirror glance.',
        'Verify hair stays comfortably out of your eyes so you are not tugging at it while speaking.',
        'Keep a small desk or handbag pouch with lip balm, tissues, hair clip, and hand cream.',
        'Check teeth and breath quietly after coffee or lunch before entering a meeting.',
      ],
      'safetyNote':
          'Professional grooming celebrates neatness, cleanliness, and personal authenticity—never conforming to one rigid beauty standard.',
      'keyTip':
          'Preparing your bag and outfit the night before turns rushed mornings into calm rituals.',
      'tag': 'Executive Polish',
    },
  ];

  // =========================================================================
  // FEATURE 7: DAILY GROOMING CHECKLISTS (4 Interactive Checklists)
  // =========================================================================
  static const List<GroomingRoutine> checklists = [
    GroomingRoutine(
      id: 'routine_morning_grooming',
      title: 'Morning grooming',
      cadenceLabel: 'MORNING ROUTINE',
      subtitle: 'Start the day feeling refreshed, hydrated, and comfortable.',
      items: [
        GroomingChecklistItem(
          id: 'mg_1',
          label: 'Gentle facial cleanse & pat dry',
          detail: 'Lukewarm water and mild cleanser',
        ),
        GroomingChecklistItem(
          id: 'mg_2',
          label: 'Moisturizer & broad-spectrum SPF 30+',
          detail: 'Face, ears, and neck coverage',
        ),
        GroomingChecklistItem(
          id: 'mg_3',
          label: 'Oral care & hydration glass',
          detail: 'Fresh breath and morning water',
        ),
        GroomingChecklistItem(
          id: 'mg_4',
          label: 'Tidy hair & optional light lip balm',
          detail: 'Comfortable everyday styling',
        ),
      ],
    ),
    GroomingRoutine(
      id: 'routine_before_office',
      title: 'Before office',
      cadenceLabel: 'WORKDAY POLISH',
      subtitle: 'A calm two-minute composure check before stepping out.',
      items: [
        GroomingChecklistItem(
          id: 'bo_1',
          label: 'Outfit pressed, lint-free & comfortable',
          detail: 'Collars, hems, and buttons checked',
        ),
        GroomingChecklistItem(
          id: 'bo_2',
          label: 'Clean footwear wiped & ready',
          detail: 'Supportive shoes for confident walking',
        ),
        GroomingChecklistItem(
          id: 'bo_3',
          label: 'Subtle fragrance (1–2 light spritzes)',
          detail: 'Considerate arm-length scent',
        ),
        GroomingChecklistItem(
          id: 'bo_4',
          label: 'Bag essentials packed',
          detail: 'Lip balm, hand cream, tissues, spare clip',
        ),
      ],
    ),
    GroomingRoutine(
      id: 'routine_evening_skincare',
      title: 'Evening skincare',
      cadenceLabel: 'EVENING ROUTINE',
      subtitle: 'Gently remove the day and support overnight skin comfort.',
      items: [
        GroomingChecklistItem(
          id: 'es_1',
          label: 'Remove makeup & sunscreen gently',
          detail: 'Micellar water or mild balm cleanse',
        ),
        GroomingChecklistItem(
          id: 'es_2',
          label: 'Mild lukewarm facial cleanse',
          detail: 'Pat dry softly with clean towel',
        ),
        GroomingChecklistItem(
          id: 'es_3',
          label: 'Evening moisturizer & lip balm',
          detail: 'Include neck and backs of hands',
        ),
        GroomingChecklistItem(
          id: 'es_4',
          label: 'Loose hair detangle for sleep',
          detail: 'Gentle brush from ends upward',
        ),
      ],
    ),
    GroomingRoutine(
      id: 'routine_weekly_self_care',
      title: 'Weekly self-care',
      cadenceLabel: 'WEEKLY RITUAL',
      subtitle: 'Unhurried maintenance that keeps everyday routines effortless.',
      items: [
        GroomingChecklistItem(
          id: 'ws_1',
          label: 'Wash makeup brushes & hairbrushes',
          detail: 'Mild soap and air-dry flat',
        ),
        GroomingChecklistItem(
          id: 'ws_2',
          label: 'Shape nails & massage cuticle oil',
          detail: 'Clean, hydrated hands and feet',
        ),
        GroomingChecklistItem(
          id: 'ws_3',
          label: 'Fresh pillowcase & clean face towels',
          detail: 'Supports calm skin and smooth hair',
        ),
        GroomingChecklistItem(
          id: 'ws_4',
          label: 'Optional gentle oatmeal comfort mask',
          detail: 'Patch-tested, 8–10 min, followed by cream',
        ),
      ],
    ),
  ];
}
