import '../../../../core/constants/app_assets.dart';

/// REST-shaped local mock JSON payloads matching a future Node.js/Express.js API.
/// Uses bundled local Stitch editorial image assets so imagery loads reliably offline.
abstract final class LocalFashionMockData {
  static const List<Map<String, dynamic>> outfitsJson = [
    // 1. Formal office wear (Matches Stitch 10 · Fashion Stylist hero look)
    {
      'id': 'outfit_formal_ivory_camel',
      'title': 'Tailored Ivory & Camel',
      'category': 'formal_office',
      'occasion': 'Boardroom & Executive Meetings',
      'imageAsset': AppAssets.stylistCuratedLook,
      'pieces': [
        {'name': 'Ivory Silk Draped Blouse', 'role': 'Base'},
        {'name': 'Camel Linen Structured Blazer', 'role': 'Layer'},
        {'name': 'Charcoal Pleated Wool Trousers', 'role': 'Bottom'},
        {'name': 'Muted Gold Buckle Belt & Rose Clutch', 'role': 'Accent'},
      ],
      'suggestedColours': [
        {'name': 'Ivory', 'hex': '#FDF9F3'},
        {'name': 'Warm Camel', 'hex': '#D2B48C'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'Pairing a fluid ivory silk blouse under a structured camel blazer projects quiet authority while softening sharp tailoring with warm dusty-rose accents.',
      'accessoriesAndFootwear': [
        'Nude leather pointed slingback block heels',
        'Brushed muted-gold sculptural studs',
        'Dusty-rose grained leather portfolio clutch',
      ],
      'comfortNote':
          'Breathable silk-linen layering keeps movement effortless across full office days.',
      'styleTags': ['Formal', 'Western', 'Smart casual'],
    },
    {
      'id': 'outfit_formal_sand_suit',
      'title': 'Monochrome Sand Tailoring',
      'category': 'formal_office',
      'occasion': 'Client Presentations & Conferences',
      'imageAsset': AppAssets.welcomeEditorial,
      'pieces': [
        {'name': 'Champagne Satin Camisole', 'role': 'Base'},
        {'name': 'Single-Breasted Sand Suit Blazer', 'role': 'Layer'},
        {'name': 'High-Rise Matching Tailored Trousers', 'role': 'Bottom'},
      ],
      'suggestedColours': [
        {'name': 'Sand Beige', 'hex': '#E6D8C7'},
        {'name': 'Ivory Cream', 'hex': '#FDF9F3'},
        {'name': 'Warm Bronze', 'hex': '#755A30'},
      ],
      'stylingExplanation':
          'A tonal sand monochrome suit elongates the silhouette effortlessly and communicates poised calm without visual clutter.',
      'accessoriesAndFootwear': [
        'Taupe suede low kitten heels',
        'Delicate gold chain necklace & slim watch',
        'Structured ivory leather tote bag',
      ],
      'comfortNote':
          'Softly lined suiting moves smoothly when walking and sitting in long sessions.',
      'styleTags': ['Formal', 'Western'],
    },

    // 2. Western wear
    {
      'id': 'outfit_western_cashmere_edit',
      'title': 'Ivory Cashmere & Rose Silk',
      'category': 'western_wear',
      'occasion': 'Weekend Brunch & Gallery Visits',
      'imageAsset': AppAssets.onboardingStyle,
      'pieces': [
        {'name': 'Fine-Knit Ivory Cashmere Sweater', 'role': 'Base'},
        {'name': 'Tailored Stone Linen Blazer', 'role': 'Layer'},
        {'name': 'High-Rise Ecru Straight Jeans', 'role': 'Bottom'},
        {'name': 'Dusty Rose Mulberry Silk Scarf', 'role': 'Accent'},
      ],
      'suggestedColours': [
        {'name': 'Soft Ivory', 'hex': '#FAF5EE'},
        {'name': 'Stone Beige', 'hex': '#DDD4C7'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'Mixing tactile cashmere with crisp linen and a knotted dusty-rose silk scarf brings relaxed European elegance to classic denim.',
      'accessoriesAndFootwear': [
        'Cream leather loafers with gold hardware',
        'Small sculptural muted-gold hoop earrings',
        'Beige crossbody saddle bag',
      ],
      'comfortNote':
          'Soft stretch-cotton denim and weightless knitwear allow complete all-day ease.',
      'styleTags': ['Western', 'Casual', 'Smart casual'],
    },
    {
      'id': 'outfit_western_pleated_midi',
      'title': 'Sunlit Ivory Pleated Midi',
      'category': 'western_wear',
      'occasion': 'Daytime Events & Travel',
      'imageAsset': AppAssets.onboardingPoise,
      'pieces': [
        {'name': 'Ivory Accordion-Pleated Midi Dress', 'role': 'Base'},
        {'name': 'Lightweight Beige Cashmere Wrap', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Warm Ivory', 'hex': '#FDF9F3'},
        {'name': 'Champagne', 'hex': '#FFEEDB'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'Fine vertical pleats create graceful motion with every step, highlighting poised posture and unhurried elegance.',
      'accessoriesAndFootwear': [
        'Champagne strappy flat sandals or espadrille wedges',
        'Pearl-and-gold drop earrings',
        'Woven neutral raffia & leather clutch',
      ],
      'comfortNote':
          'Airy pleated fabric drapes freely and stays wrinkle-resistant while travelling.',
      'styleTags': ['Western', 'Casual'],
    },

    // 3. Smart casual
    {
      'id': 'outfit_smart_casual_rose_knit',
      'title': 'Dusty Rose Salon Knit',
      'category': 'smart_casual',
      'occasion': 'Coffee Meetings & Creative Workdays',
      'imageAsset': AppAssets.onboardingVoice,
      'pieces': [
        {'name': 'Dusty Rose Ribbed Merino Knit Top', 'role': 'Base'},
        {'name': 'Warm Taupe Wide-Leg Crepe Trousers', 'role': 'Bottom'},
        {'name': 'Slim Champagne Leather Belt', 'role': 'Accent'},
      ],
      'suggestedColours': [
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Warm Taupe', 'hex': '#B8A89A'},
        {'name': 'Ivory', 'hex': '#FDF9F3'},
      ],
      'stylingExplanation':
          'A flattering dusty-rose fine knit paired with high-waist fluid trousers balances approachability with unmistakable refinement.',
      'accessoriesAndFootwear': [
        'Beige leather almond-toe ballet flats or loafers',
        'Minimal gold bangle & pendant',
        'Soft taupe structured shoulder bag',
      ],
      'comfortNote':
          'Fine breathable merino and drape-fluid trousers feel as gentle as loungewear.',
      'styleTags': ['Smart casual', 'Casual', 'Western'],
    },
    {
      'id': 'outfit_smart_casual_linen_shirt',
      'title': 'Crisp Linen & Tailored Denim',
      'category': 'smart_casual',
      'occasion': 'Casual Fridays & Afternoon Errands',
      'imageAsset': AppAssets.avatarElena,
      'pieces': [
        {'name': 'Relaxed Ivory Button-Down Linen Shirt', 'role': 'Base'},
        {'name': 'Mid-Rise Indigo Straight Jeans', 'role': 'Bottom'},
        {'name': 'Muted Gold Minimalist Belt', 'role': 'Accent'},
      ],
      'suggestedColours': [
        {'name': 'Ivory', 'hex': '#FDF9F3'},
        {'name': 'Deep Indigo', 'hex': '#35435A'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'Half-tucking a crisp ivory linen shirt with rolled cuffs into tailored indigo denim gives a clean, composed smart-casual proportion.',
      'accessoriesAndFootwear': [
        'Tan leather low block-heel mules',
        'Gold huggie hoops & leather-strap watch',
        'Camel structured carryall tote',
      ],
      'comfortNote':
          'Natural linen stays cool and relaxed while holding a crisp collar line.',
      'styleTags': ['Smart casual', 'Casual', 'Western'],
    },

    // 4. Traditional Indian wear
    {
      'id': 'outfit_indian_ivory_chanderi',
      'title': 'Ivory Chanderi & Rose Organza',
      'category': 'traditional_indian',
      'occasion': 'Festive Gatherings & Family Luncheons',
      'imageAsset': AppAssets.onboardingStyle,
      'pieces': [
        {'name': 'Ivory Zari-Bordered Chanderi Straight Kurti', 'role': 'Base'},
        {'name': 'Tailored Raw-Silk Cigarette Trousers', 'role': 'Bottom'},
        {'name': 'Hand-Painted Dusty Rose Organza Dupatta', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Ivory Silk', 'hex': '#FDF9F3'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Antique Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'Luminous ivory Chanderi paired with a sheer dusty-rose organza dupatta blends heritage craftsmanship with serene modern grace.',
      'accessoriesAndFootwear': [
        'Embroidered champagne leather juttis or low kolhapuri wedges',
        'Delicate kundan-and-pearl chandbalis',
        'Ivory silk potli with antique gold tassel',
      ],
      'comfortNote':
          'Featherlight mulmul lining and sheer organza keep the ensemble breathable for hours.',
      'styleTags': ['Traditional Indian', 'Formal'],
    },
    {
      'id': 'outfit_indian_rose_anarkali',
      'title': 'Muted Rose Tissue Suit Set',
      'category': 'traditional_indian',
      'occasion': 'Puja Ceremonies & Cultural Evenings',
      'imageAsset': AppAssets.onboardingVoice,
      'pieces': [
        {'name': 'Dusty Rose A-Line Tissue Silk Kurta', 'role': 'Base'},
        {'name': 'Flared Ivory Silk Palazzo Trousers', 'role': 'Bottom'},
        {'name': 'Scalloped Gold-Edged Chiffon Dupatta', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Rosewood', 'hex': '#6B3841'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Champagne Gold', 'hex': '#E5C18F'},
      ],
      'stylingExplanation':
          'An A-line kurta with wide ivory palazzos allows effortless movement and frames traditional jewelry against soft rosewood hues.',
      'accessoriesAndFootwear': [
        'Muted-gold cushioned block-heel sandals',
        'Fine gold jhumkas & single glass-and-gold bangle stack',
        'Embroidered beige silk envelope clutch',
      ],
      'comfortNote':
          'Relaxed palazzo silhouette ensures effortless sitting and graceful walking.',
      'styleTags': ['Traditional Indian', 'Party wear'],
    },

    // 5. Party wear
    {
      'id': 'outfit_party_rosewood_slip',
      'title': 'Rosewood Satin Evening Edit',
      'category': 'party_wear',
      'occasion': 'Cocktail Evenings & Formal Dinners',
      'imageAsset': AppAssets.welcomeEditorial,
      'pieces': [
        {'name': 'Deep Dusty Rose Bias-Cut Satin Midi Dress', 'role': 'Base'},
        {'name': 'Ivory Cropped Tailored Evening Blazer', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Deep Rosewood', 'hex': '#6B3841'},
        {'name': 'Warm Ivory', 'hex': '#FDF9F3'},
        {'name': 'Champagne Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'A liquid bias-cut satin dress in deep rosewood draped with an ivory blazer creates an understated, luminous evening presence.',
      'accessoriesAndFootwear': [
        'Metallic muted-gold strappy block heels',
        'Sculpted gold teardrop earrings',
        'Ivory satin minaudière clutch',
      ],
      'comfortNote':
          'Bias-cut drape glides softly without clinging, allowing comfortable dining and mingling.',
      'styleTags': ['Party wear', 'Western'],
    },
    {
      'id': 'outfit_party_champagne_co_ord',
      'title': 'Champagne Silk Co-Ord Set',
      'category': 'party_wear',
      'occasion': 'Rooftop Soirées & Celebrations',
      'imageAsset': AppAssets.stylistCuratedLook,
      'pieces': [
        {'name': 'Champagne Draped Halter Silk Top', 'role': 'Base'},
        {'name': 'Fluid High-Waist Satin Wide-Leg Trousers', 'role': 'Bottom'},
        {'name': 'Dusty Rose Velvet Evening Wrap', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Champagne', 'hex': '#FFEEDB'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
      ],
      'stylingExplanation':
          'Tone-on-tone champagne silk catches warm evening lighting gracefully while offering the comfort and confidence of tailored trousers.',
      'accessoriesAndFootwear': [
        'Nude satin slingback heels',
        'Layered delicate gold chains & statement cuff',
        'Compact gold-clasp evening clutch',
      ],
      'comfortNote':
          'High-waist fluid silk trousers feel weightless and polished all evening.',
      'styleTags': ['Party wear', 'Smart casual', 'Western'],
    },

    // 6. Wedding outfits
    {
      'id': 'outfit_wedding_champagne_lehenga',
      'title': 'Ivory & Muted Gold Heritage Lehenga',
      'category': 'wedding_outfits',
      'occasion': 'Wedding Receptions & Sangeet Nights',
      'imageAsset': AppAssets.onboardingPoise,
      'pieces': [
        {'name': 'Ivory Raw-Silk Embroidered Blouse', 'role': 'Base'},
        {'name': 'Flared Champagne Zardozi Lehenga Skirt', 'role': 'Bottom'},
        {'name': 'Dusty Rose Sheer Net Dupatta with Gold Edging', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Ivory', 'hex': '#FDF9F3'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
      ],
      'stylingExplanation':
          'Soft ivory and muted gold embroidery offers regal serenity at weddings, accented by a romantic dusty-rose veil drape.',
      'accessoriesAndFootwear': [
        'Cushioned gold block-heel wedding sandals',
        'Polki choker & matching pearl-drop earrings',
        'Embroidered champagne silk potli bag',
      ],
      'comfortNote':
          'Balanced skirt weight and cushioned block heels keep posture tall throughout celebrations.',
      'styleTags': ['Traditional Indian', 'Party wear'],
    },
    {
      'id': 'outfit_wedding_rose_saree',
      'title': 'Dusty Rose Organza Silk Saree',
      'category': 'wedding_outfits',
      'occasion': 'Daytime Weddings & Engagement Ceremonies',
      'imageAsset': AppAssets.avatarElena,
      'pieces': [
        {'name': 'Dusty Rose Handwoven Organza Silk Saree', 'role': 'Base'},
        {'name': 'Ivory Elbow-Sleeve Silk Blouse', 'role': 'Layer'},
      ],
      'suggestedColours': [
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Deep Rosewood', 'hex': '#6B3841'},
        {'name': 'Antique Gold', 'hex': '#C8A676'},
      ],
      'stylingExplanation':
          'An airy organza saree in dusty rose paired with a clean ivory blouse creates refined, timeless wedding elegance that photographs beautifully.',
      'accessoriesAndFootwear': [
        'Soft rose-gold kitten heels or embroidered juttis',
        'Classic pearl strand & gold stud earrings',
        'Structured gold-rimmed ivory clutch',
      ],
      'comfortNote':
          'Pre-pleated lightweight organza drapes securely without shoulder fatigue.',
      'styleTags': ['Traditional Indian', 'Formal'],
    },
  ];

  static const List<Map<String, dynamic>> colourGuidesJson = [
    // Colour combinations
    {
      'id': 'col_combo_ivory_rose',
      'title': 'Ivory, Camel & Dusty Rose',
      'type': 'combinations',
      'occasion': 'Day-to-Evening Polish',
      'swatches': [
        {'name': 'Ivory', 'hex': '#FDF9F3'},
        {'name': 'Camel', 'hex': '#C8A676'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Rosewood', 'hex': '#6B3841'},
      ],
      'matchingTip':
          'Use ivory for 60% of the look, warm camel for outerwear or trousers (30%), and dusty rose or rosewood for your focal accent (10%).',
      'outfitPairing': 'Ivory silk top + camel trousers + dusty-rose clutch.',
    },
    {
      'id': 'col_combo_sage_champagne',
      'title': 'Champagne, Warm Taupe & Sage',
      'type': 'combinations',
      'occasion': 'Calm Creative & Daytime Events',
      'swatches': [
        {'name': 'Champagne', 'hex': '#FFEEDB'},
        {'name': 'Warm Taupe', 'hex': '#B8A89A'},
        {'name': 'Soft Sage', 'hex': '#9BA896'},
        {'name': 'Bronze', 'hex': '#755A30'},
      ],
      'matchingTip':
          'Muted earth-softened greens pair effortlessly with champagne silks and warm bronze hardware without feeling loud.',
      'outfitPairing': 'Champagne blouse + sage pleated midi + bronze belt.',
    },

    // Neutral colour palettes
    {
      'id': 'col_neutral_capsule',
      'title': 'The Quiet Luxury Ivory Capsule',
      'type': 'neutrals',
      'occasion': 'Everyday Capsule Wardrobe',
      'swatches': [
        {'name': 'Ivory', 'hex': '#FDF9F3'},
        {'name': 'Soft Beige', 'hex': '#F1EDE7'},
        {'name': 'Warm Sand', 'hex': '#DDD4C7'},
        {'name': 'Espresso', 'hex': '#3E332C'},
      ],
      'matchingTip':
          'Layering 2–3 shades from the same warm neutral family adds instant richness—vary textures like silk, cashmere, and wool.',
      'outfitPairing': 'Beige cashmere knit + ivory trousers + espresso loafers.',
    },
    {
      'id': 'col_neutral_charcoal_ecru',
      'title': 'Ecru, Greige & Soft Charcoal',
      'type': 'neutrals',
      'occasion': 'Modern Professional Wardrobe',
      'swatches': [
        {'name': 'Ecru', 'hex': '#F7F3ED'},
        {'name': 'Greige', 'hex': '#C9C0B5'},
        {'name': 'Charcoal', 'hex': '#3A3935'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
      ],
      'matchingTip':
          'Soft charcoal offers all the authority of black while harmonizing far more gently with ivory and muted gold.',
      'outfitPairing': 'Ecru shirt + charcoal tailored trousers + gold studs.',
    },

    // Outfit matching
    {
      'id': 'col_match_rule_of_three',
      'title': 'The Three-Tone Harmony Rule',
      'type': 'outfit_matching',
      'occasion': 'Effortless Daily Dressing',
      'swatches': [
        {'name': 'Base Neutral', 'hex': '#FDF9F3'},
        {'name': 'Anchor Tone', 'hex': '#B8A89A'},
        {'name': 'Signature Accent', 'hex': '#6B3841'},
      ],
      'matchingTip':
          'Keep every outfit to at most three tones: one light base near your face, one grounding bottom/layer, and one repeated accent across bag or shoes.',
      'outfitPairing': 'Repeat your bag tone in a silk scarf or lip shade.',
    },
    {
      'id': 'col_match_metals',
      'title': 'Warm Gold & Pearl Harmonizing',
      'type': 'outfit_matching',
      'occasion': 'Accessories & Footwear Matching',
      'swatches': [
        {'name': 'Pearl White', 'hex': '#FAF7F2'},
        {'name': 'Muted Gold', 'hex': '#C8A676'},
        {'name': 'Rose Blush', 'hex': '#DFB5BA'},
      ],
      'matchingTip':
          'Match belt buckles, watch bezels, and earrings in brushed muted gold so accessories read as one intentional signature.',
      'outfitPairing': 'Nude heels + muted-gold belt buckle + pearl studs.',
    },

    // Occasion-based colours
    {
      'id': 'col_occasion_boardroom',
      'title': 'Boardroom Authority Palette',
      'type': 'occasion_based',
      'occasion': 'Formal Office & Interviews',
      'swatches': [
        {'name': 'Ivory', 'hex': '#FDF9F3'},
        {'name': 'Warm Camel', 'hex': '#C8A676'},
        {'name': 'Deep Rosewood', 'hex': '#6B3841'},
        {'name': 'Slate Navy', 'hex': '#2E3B4E'},
      ],
      'matchingTip':
          'Low-contrast warm neutrals paired with deep rosewood or slate navy signal focus, credibility, and calm leadership.',
      'outfitPairing': 'Slate navy blazer + ivory blouse + rosewood tote.',
    },
    {
      'id': 'col_occasion_wedding',
      'title': 'Festive & Wedding Luminosity',
      'type': 'occasion_based',
      'occasion': 'Weddings & Festive Celebrations',
      'swatches': [
        {'name': 'Champagne', 'hex': '#FFEEDB'},
        {'name': 'Dusty Rose', 'hex': '#C7979E'},
        {'name': 'Antique Gold', 'hex': '#C8A676'},
        {'name': 'Deep Wine', 'hex': '#6B3841'},
      ],
      'matchingTip':
          'Choose champagne and dusty rose for daytime ceremonies, transitioning to deeper rosewood and antique gold for evening receptions.',
      'outfitPairing': 'Ivory-gold lehenga + dusty-rose organza dupatta.',
    },
  ];
}
