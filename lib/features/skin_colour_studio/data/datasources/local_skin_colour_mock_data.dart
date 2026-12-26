import 'package:flutter/material.dart';

import '../../domain/entities/skin_colour_entities.dart';

/// Inclusive curated mock catalog for Skin & Colour Studio.
/// Separated cleanly from UI widgets and structured for future REST API feeds.
abstract final class LocalSkinColourMockData {
  static const List<StudioColourSwatch> colourCatalog = [
    // A. CLOTHING COLOUR TRY-ON
    StudioColourSwatch(
      id: 'cloth_black',
      category: TryOnCategory.clothing,
      name: 'Black',
      hexValue: 0xFF1F1D1C,
      note: 'Timeless architectural anchor with crisp presence.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
        SkinUndertone.warm,
      ],
      finish: 'Tailored Wool',
    ),
    StudioColourSwatch(
      id: 'cloth_white',
      category: TryOnCategory.clothing,
      name: 'White',
      hexValue: 0xFFFAF8F5,
      note: 'Clean ivory-white brings luminous light near the face.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.warm,
      ],
      finish: 'Crisp Poplin',
    ),
    StudioColourSwatch(
      id: 'cloth_navy',
      category: TryOnCategory.clothing,
      name: 'Navy',
      hexValue: 0xFF1E2D4A,
      note: 'Polished alternative to black for meetings and evenings.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
        SkinUndertone.warm,
      ],
      finish: 'Structured Crepe',
    ),
    StudioColourSwatch(
      id: 'cloth_burgundy',
      category: TryOnCategory.clothing,
      name: 'Burgundy',
      hexValue: 0xFF6B2737,
      note: 'Deep wine elegance that flatters every skin depth beautifully.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Silk Satin',
    ),
    StudioColourSwatch(
      id: 'cloth_emerald',
      category: TryOnCategory.clothing,
      name: 'Emerald Green',
      hexValue: 0xFF195E4A,
      note: 'Jewel-toned vibrancy that brings radiant warmth and poise.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.cool,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Fluid Silk',
    ),
    StudioColourSwatch(
      id: 'cloth_pastel_pink',
      category: TryOnCategory.clothing,
      name: 'Pastel Pink',
      hexValue: 0xFFE8C5CE,
      note: 'Soft petal blush for approachable daytime elegance.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
      ],
      finish: 'Soft Chiffon',
    ),
    StudioColourSwatch(
      id: 'cloth_beige',
      category: TryOnCategory.clothing,
      name: 'Beige',
      hexValue: 0xFFD9C7B2,
      note: 'Quiet luxury neutral ideal for monochrome layering.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Cashmere Knit',
    ),
    StudioColourSwatch(
      id: 'cloth_chocolate',
      category: TryOnCategory.clothing,
      name: 'Chocolate Brown',
      hexValue: 0xFF4D3327,
      note: 'Rich, grounded neutral with refined editorial depth.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Tailored Linen',
    ),
    StudioColourSwatch(
      id: 'cloth_dusty_rose',
      category: TryOnCategory.clothing,
      name: 'Dusty Rose',
      hexValue: 0xFFB57A84,
      note: 'Signature muted rose with understated warmth.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Matte Crepe',
    ),
    StudioColourSwatch(
      id: 'cloth_terracotta',
      category: TryOnCategory.clothing,
      name: 'Terracotta',
      hexValue: 0xFFB85D43,
      note: 'Sun-baked clay tone that pairs effortlessly with warm gold.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
      ],
      finish: 'Raw Silk',
    ),

    // B1. MAKEUP — LIPSTICK COLOURS
    StudioColourSwatch(
      id: 'lip_rosewood',
      category: TryOnCategory.lipstick,
      name: 'Rosewood Nude',
      hexValue: 0xFFA66064,
      note: 'Balanced everyday rose-brown for effortless office polish.',
      recommendedUndertones: [
        SkinUndertone.neutral,
        SkinUndertone.cool,
        SkinUndertone.olive,
      ],
      finish: 'Satin',
    ),
    StudioColourSwatch(
      id: 'lip_spiced_cinnamon',
      category: TryOnCategory.lipstick,
      name: 'Spiced Cinnamon',
      hexValue: 0xFF9E533E,
      note: 'Warm terracotta-brown nude with soft natural definition.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Velvet Matte',
    ),
    StudioColourSwatch(
      id: 'lip_berry_velvet',
      category: TryOnCategory.lipstick,
      name: 'Velvet Berry',
      hexValue: 0xFF7D2E4B,
      note: 'Rich plum-berry statement suited to cool and deep tones alike.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Creamy Satin',
    ),
    StudioColourSwatch(
      id: 'lip_crimson_classic',
      category: TryOnCategory.lipstick,
      name: 'Classic Crimson',
      hexValue: 0xFF9E212B,
      note: 'Timeless balanced red that lifts every complexion with poise.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.warm,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Soft Matte',
    ),
    StudioColourSwatch(
      id: 'lip_cocoa_plum',
      category: TryOnCategory.lipstick,
      name: 'Cocoa Plum',
      hexValue: 0xFF643235,
      note: 'Deep espresso-plum sheen that looks refined across medium-to-deep skin.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Luminous Balm',
    ),

    // B2. MAKEUP — BLUSH SHADES
    StudioColourSwatch(
      id: 'blush_warm_peach',
      category: TryOnCategory.blush,
      name: 'Soft Apricot',
      hexValue: 0xFFE29277,
      note: 'Sunlit peach flush for warm and golden undertones.',
      recommendedUndertones: [SkinUndertone.warm, SkinUndertone.neutral],
      finish: 'Cream Tint',
    ),
    StudioColourSwatch(
      id: 'blush_petal_rose',
      category: TryOnCategory.blush,
      name: 'Petal Rose',
      hexValue: 0xFFD9879A,
      note: 'Fresh cool-pink lift that mirrors a natural flush.',
      recommendedUndertones: [SkinUndertone.cool, SkinUndertone.neutral],
      finish: 'Silky Powder',
    ),
    StudioColourSwatch(
      id: 'blush_terracotta_glow',
      category: TryOnCategory.blush,
      name: 'Warm Terracotta',
      hexValue: 0xFFC56C55,
      note: 'Sculpting clay blush especially harmonious on olive & deeper skin.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
      ],
      finish: 'Cream Velvet',
    ),
    StudioColourSwatch(
      id: 'blush_mulberry',
      category: TryOnCategory.blush,
      name: 'Soft Mulberry',
      hexValue: 0xFF9F4763,
      note: 'Buildable plum-rose depth that stays vibrant without looking chalky.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Sheer Liquid',
    ),

    // B3. MAKEUP — EYESHADOW COLOURS
    StudioColourSwatch(
      id: 'eye_champagne',
      category: TryOnCategory.eyeshadow,
      name: 'Champagne Silk',
      hexValue: 0xFFDCC3A3,
      note: 'Subtle brightening lid wash for daytime clarity.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Fine Shimmer',
    ),
    StudioColourSwatch(
      id: 'eye_soft_taupe',
      category: TryOnCategory.eyeshadow,
      name: 'Cool Taupe',
      hexValue: 0xFF8E7E78,
      note: 'Understated crease contour for clean boardroom polish.',
      recommendedUndertones: [SkinUndertone.cool, SkinUndertone.neutral],
      finish: 'Matte',
    ),
    StudioColourSwatch(
      id: 'eye_bronze',
      category: TryOnCategory.eyeshadow,
      name: 'Burnished Bronze',
      hexValue: 0xFF8B5A3C,
      note: 'Warm metallic depth that enhances brown, hazel, and dark eyes.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Satin Metallic',
    ),
    StudioColourSwatch(
      id: 'eye_smoky_plum',
      category: TryOnCategory.eyeshadow,
      name: 'Smoky Plum',
      hexValue: 0xFF5D3A4E,
      note: 'Soft evening definition without the harshness of stark black.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Velvet Matte',
    ),

    // C. NAIL POLISH TRY-ON
    StudioColourSwatch(
      id: 'nail_nude',
      category: TryOnCategory.nailPolish,
      name: 'Nude',
      hexValue: 0xFFD4B59E,
      note: 'Clean sheer almond-nude for polished everyday hands.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Sheer Gloss',
    ),
    StudioColourSwatch(
      id: 'nail_pink',
      category: TryOnCategory.nailPolish,
      name: 'Pink',
      hexValue: 0xFFDF9EB0,
      note: 'Delicate ballet rose for soft, neat manicure elegance.',
      recommendedUndertones: [SkinUndertone.cool, SkinUndertone.neutral],
      finish: 'Creme Gloss',
    ),
    StudioColourSwatch(
      id: 'nail_red',
      category: TryOnCategory.nailPolish,
      name: 'Red',
      hexValue: 0xFFB0252C,
      note: 'Confident classic lacquer suited to celebrations and evenings.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'High Shine',
    ),
    StudioColourSwatch(
      id: 'nail_wine',
      category: TryOnCategory.nailPolish,
      name: 'Wine',
      hexValue: 0xFF6B2238,
      note: 'Deep cabernet lacquer that looks timeless on every skin shade.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.neutral,
        SkinUndertone.olive,
        SkinUndertone.warm,
      ],
      finish: 'Gel Gloss',
    ),
    StudioColourSwatch(
      id: 'nail_maroon',
      category: TryOnCategory.nailPolish,
      name: 'Maroon',
      hexValue: 0xFF5C1D24,
      note: 'Rich burgundy-maroon polish for formal and festive outfits.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Rich Creme',
    ),
    StudioColourSwatch(
      id: 'nail_chocolate',
      category: TryOnCategory.nailPolish,
      name: 'Chocolate',
      hexValue: 0xFF4F3226,
      note: 'Modern espresso-brown nail lacquer with understated warmth.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: 'Satin Creme',
    ),

    // D. JEWELLERY COLOUR TRY-ON
    StudioColourSwatch(
      id: 'jewel_gold',
      category: TryOnCategory.jewellery,
      name: 'Gold',
      hexValue: 0xFFC8A658,
      note: 'Warm luminous gold echoes golden, honey, and olive radiance.',
      recommendedUndertones: [
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.neutral,
      ],
      finish: '18K Muted Gold',
    ),
    StudioColourSwatch(
      id: 'jewel_silver',
      category: TryOnCategory.jewellery,
      name: 'Silver',
      hexValue: 0xFFC5C9CE,
      note: 'Crisp sterling silver adds cool, modern brilliance.',
      recommendedUndertones: [SkinUndertone.cool, SkinUndertone.neutral],
      finish: 'Polished Silver',
    ),
    StudioColourSwatch(
      id: 'jewel_rose_gold',
      category: TryOnCategory.jewellery,
      name: 'Rose Gold',
      hexValue: 0xFFD19A8B,
      note: 'Warm blushing copper-gold bridges warm, neutral, and olive tones.',
      recommendedUndertones: [
        SkinUndertone.neutral,
        SkinUndertone.warm,
        SkinUndertone.olive,
        SkinUndertone.cool,
      ],
      finish: 'Brushed Rose Gold',
    ),
    StudioColourSwatch(
      id: 'jewel_pearl',
      category: TryOnCategory.jewellery,
      name: 'Pearl Jewellery',
      hexValue: 0xFFF3ECE1,
      note: 'Soft creamy pearl luster illuminates every complexion effortlessly.',
      recommendedUndertones: [
        SkinUndertone.cool,
        SkinUndertone.warm,
        SkinUndertone.neutral,
        SkinUndertone.olive,
      ],
      finish: 'Freshwater Pearl',
    ),
  ];

  /// Feature 4: Five separate, safe, evidence-conscious skincare educational guides.
  static const List<SkincareEducationTopic> skincareTopics = [
    SkincareEducationTopic(
      id: 'topic_hand_care',
      title: 'Hand Care',
      subtitle: 'Sun protection, moisture barrier & everyday hand comfort',
      icon: Icons.back_hand_outlined,
      overview:
          'Hands receive frequent washing, friction, and daily UV exposure while driving or walking outdoors, so they naturally show dryness or deeper sun-exposed warmth faster than covered skin.',
      keyPoints: [
        'Sun exposure and tanning: Daily UVA rays pass through windows and car glass. Protecting hands with sunscreen helps maintain even, comfortable skin over time.',
        'Daily sunscreen use: Smooth a broad-spectrum SPF 30+ across the backs of your hands every morning and reapply after handwashing when outdoors.',
        'Moisturizing after handwashing: Pat hands gently damp and apply a ceramide, glycerin, or shea-butter cream to seal in hydration.',
        'Protection from harsh cleaning products: Wear lined household gloves when washing dishes or using detergents to prevent barrier irritation.',
      ],
      gentleHabits: [
        'Keep a fragrance-free hand cream beside your sink and desk.',
        'Massage a drop of nourishing cream or oil into cuticles before sleep.',
        'Use lukewarm water rather than very hot water when washing hands.',
      ],
      avoidList: [
        'Do not use skin bleaching creams, undiluted lemon juice, or abrasive salt/baking-soda scrubs on hands.',
        'Avoid washing dishes or handling strong cleaners with bare hands.',
      ],
      whenToConsultProfessional:
          'Consult a board-certified dermatologist if you notice persistent cracking, painful eczema patches, bleeding cuticles, or sudden changes in nail or skin spots.',
    ),
    SkincareEducationTopic(
      id: 'topic_dark_circles',
      title: 'Dark Circles',
      subtitle: 'Understanding contributing factors, rest & gentle under-eye care',
      icon: Icons.visibility_outlined,
      overview:
          'Under-eye shadowing is completely normal and extremely common across all skin tones. It is often shaped by genetics, facial bone contour, thin skin, allergies, or fatigue — never a flaw to be harshly treated.',
      keyPoints: [
        'Possible contributing factors: Natural hereditary pigment, visible blood vessels under delicate skin, nasal allergies/eye rubbing, dehydration, or hollowing shadows.',
        'Sleep and lifestyle education: Consistent 7–9 hour sleep routines, managing seasonal allergies, and staying comfortably hydrated reduce morning puffiness.',
        'Gentle skincare: Use a soft, fragrance-free moisturizer and daily broad-spectrum sunscreen around the orbital area; apply products with light ring-finger taps.',
      ],
      gentleHabits: [
        'Use a cool damp compress for 3–5 minutes on tired mornings to soothe puffiness.',
        'Wear UV-protective sunglasses outdoors to reduce squinting and sun exposure.',
        'Remove eye makeup gently with a mild cleanser instead of rubbing.',
      ],
      avoidList: [
        'Never apply lemon juice, toothpaste, baking soda, or harsh physical scrubs near the delicate eye contour.',
        'Avoid aggressive rubbing when eyes feel itchy or tired.',
      ],
      whenToConsultProfessional:
          'Speak with a dermatologist or physician if dark circles appear suddenly, are accompanied by persistent swelling or itching, or if you want medically guided options tailored to your skin.',
    ),
    SkincareEducationTopic(
      id: 'topic_mouth_darkness',
      title: 'Darkness Around the Mouth',
      subtitle: 'Understanding perioral pigmentation with gentle, safe care',
      icon: Icons.face_retouching_natural_outlined,
      overview:
          'Slightly deeper tone around the corners of the mouth is very common — especially in melanin-rich complexions — and can also be worsened by lip-licking, dry irritation, toothpaste residue, or UV exposure.',
      keyPoints: [
        'Possible causes of pigmentation: Natural melanin variation, post-inflammatory darkening after dryness or chafing, frequent lip-licking, sun exposure, or irritation from harsh cleansers.',
        'Gentle skincare: Wash with a mild, non-stripping cleanser, rinse toothpaste residue cleanly after brushing, and apply a barrier-supporting moisturizer.',
        'Sun protection: Daily broad-spectrum SPF 30+ (plus SPF lip balm outdoors) helps prevent existing pigmentation from deepening.',
      ],
      gentleHabits: [
        'Pat the area dry softly after washing instead of rubbing with a rough towel.',
        'Use a plain petroleum or ceramide balm around dry lip corners at night.',
        'Introduce any gentle cosmetic brightening ingredient slowly and stop if tingling occurs.',
      ],
      avoidList: [
        'Never use lemon juice, baking soda, vinegar, or harsh gritty scrubs around the mouth — irritation triggers even more post-inflammatory darkening.',
        'Never use unregulated skin-bleaching or steroid creams.',
      ],
      whenToConsultProfessional:
          'Seek professional dermatological evaluation if darkening spreads quickly, feels itchy, scaly, or inflamed, or if you want safe prescription or clinical care.',
    ),
    SkincareEducationTopic(
      id: 'topic_hydrated_skin',
      title: 'Hydrated Skin',
      subtitle: 'Gentle cleansing, barrier moisturizers & daily UV protection',
      icon: Icons.water_drop_outlined,
      overview:
          'Healthy, comfortable, supple skin relies on a calm, consistent barrier routine rather than complicated 10-step regimens.',
      keyPoints: [
        'Gentle cleansing: Cleanse once in the evening (and gently in the morning if needed) with a pH-balanced, sulfate-free cleanser so skin feels soft, never tight.',
        'Moisturizer selection: Look for humectants (glycerin, hyaluronic acid) paired with barrier lipids (ceramides, squalane) matched to your comfort — lightweight gels for oilier skin, richer creams for drier skin.',
        'Sunscreen: Broad-spectrum SPF 30+ every morning protects collagen and skin comfort across every skin tone (choose sheer or tinted mineral/chemical formulas that leave no white cast).',
        'Basic hydration education: Apply moisturizer onto slightly damp skin within a minute of cleansing and drink water steadily through the day.',
      ],
      gentleHabits: [
        'Patch-test any new skincare product on the inner forearm for 24–48 hours.',
        'Keep shower water lukewarm rather than steaming hot.',
        'Change pillowcases regularly and keep routines calm and consistent.',
      ],
      avoidList: [
        'Avoid over-exfoliating with harsh scrubs or layering multiple strong acids at once.',
        'Never apply household kitchen acids or baking soda to facial skin.',
      ],
      whenToConsultProfessional:
          'Consult a dermatologist for persistent burning, stinging, severe flaking, acne, or rashes that do not improve with basic gentle care.',
    ),
    SkincareEducationTopic(
      id: 'topic_screen_self_care',
      title: 'Screen-Related Self-Care',
      subtitle: 'Eye comfort, screen ergonomics & calm workday rituals',
      icon: Icons.laptop_mac_outlined,
      overview:
          'Long hours on laptops and phones can cause eye strain, squinting, jaw tension, and dry indoor air — all of which affect comfort and calm physical presence.',
      keyPoints: [
        'Regular screen breaks: Follow the 20-20-20 rhythm — every 20 minutes, look at something ~20 feet away for 20 seconds and blink slowly.',
        'Eye comfort: Position your monitor roughly an arm’s length away with the top slightly below eye level to reduce dryness and neck strain.',
        'Suitable screen brightness: Match screen brightness to your surrounding room light and enable warm night-shift tones in the evening.',
        'Healthy workday routines: Keep water and gentle hand cream at your desk, stand to stretch shoulders every hour, and step near natural light between meetings.',
      ],
      gentleHabits: [
        'Take three slow, conscious blinks whenever you notice yourself squinting.',
        'Soften your brow and unclench your jaw during back-to-back calls.',
        'Wind down screens 30–45 minutes before bed to support restful sleep.',
      ],
      avoidList: [
        'Avoid working in a completely dark room with maximum screen brightness.',
        'Avoid leaning forward toward the screen with rounded shoulders.',
      ],
      whenToConsultProfessional:
          'Consult an optometrist or eye-care specialist if you experience frequent headaches, blurred vision, or persistent dry-eye discomfort.',
    ),
  ];

  /// Feature 5: Default checklists for all 4 skincare & self-care routines.
  static const List<SkincareRoutineStep> defaultRoutineSteps = [
    // Morning skincare routine
    SkincareRoutineStep(
      id: 'rt_am_cleanse',
      routineType: SkincareRoutineType.morning,
      title: 'Gentle lukewarm rinse or mild cleanser',
      detail: 'Refresh skin without stripping natural moisture.',
    ),
    SkincareRoutineStep(
      id: 'rt_am_moisturize',
      routineType: SkincareRoutineType.morning,
      title: 'Barrier moisturizer on damp skin',
      detail: 'Press gently across face, neck, and orbital contour.',
    ),
    SkincareRoutineStep(
      id: 'rt_am_spf',
      routineType: SkincareRoutineType.morning,
      title: 'Broad-spectrum SPF 30+ (face, neck & lips)',
      detail: 'Choose a comfortable no-white-cast formula for daily UV protection.',
    ),

    // Evening skincare routine
    SkincareRoutineStep(
      id: 'rt_pm_cleanse',
      routineType: SkincareRoutineType.evening,
      title: 'Remove sunscreen & makeup gently',
      detail: 'Massage mild cleanser without tugging around the eyes or mouth.',
    ),
    SkincareRoutineStep(
      id: 'rt_pm_hydrate',
      routineType: SkincareRoutineType.evening,
      title: 'Nourishing evening moisturizer',
      detail: 'Support overnight hydration and skin barrier recovery.',
    ),
    SkincareRoutineStep(
      id: 'rt_pm_lip_balm',
      routineType: SkincareRoutineType.evening,
      title: 'Soothing lip & corner-of-mouth balm',
      detail: 'Lock in comfort overnight to prevent dry irritation.',
    ),

    // Hand-care routine
    SkincareRoutineStep(
      id: 'rt_hand_spf',
      routineType: SkincareRoutineType.handCare,
      title: 'Apply SPF to backs of hands each morning',
      detail: 'Protects sun-exposed hands during commutes and outdoor walks.',
    ),
    SkincareRoutineStep(
      id: 'rt_hand_cream',
      routineType: SkincareRoutineType.handCare,
      title: 'Moisturize right after handwashing',
      detail: 'Keep hands soft and prevent dry cuticles.',
    ),
    SkincareRoutineStep(
      id: 'rt_hand_gloves',
      routineType: SkincareRoutineType.handCare,
      title: 'Wear gloves for dishes or household cleaners',
      detail: 'Shields skin barrier from harsh surfactants.',
    ),

    // Weekly self-care routine
    SkincareRoutineStep(
      id: 'rt_wk_pillowcase',
      routineType: SkincareRoutineType.weekly,
      title: 'Fresh clean pillowcase & clean makeup brushes',
      detail: 'Simple hygiene habit for calm, happy skin.',
    ),
    SkincareRoutineStep(
      id: 'rt_wk_cuticles',
      routineType: SkincareRoutineType.weekly,
      title: 'Gentle nail filing & cuticle hydration',
      detail: 'Five minutes of tidy grooming and rich hand cream.',
    ),
    SkincareRoutineStep(
      id: 'rt_wk_screen_reset',
      routineType: SkincareRoutineType.weekly,
      title: 'Screen-free evening wind-down & warm compress',
      detail: 'Rest eyes, stretch shoulders, and reset sleep rhythm.',
    ),
  ];
}
