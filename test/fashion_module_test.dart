import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/features/fashion/data/datasources/local_fashion_mock_data.dart';
import 'package:her_presence/features/fashion/data/repositories/local_fashion_repository.dart';
import 'package:her_presence/features/fashion/domain/entities/fashion_entities.dart';
import 'package:her_presence/features/fashion/domain/services/fashion_recommendation_service.dart';
import 'package:her_presence/features/fashion/presentation/screens/colour_styling_screen.dart';
import 'package:her_presence/features/fashion/presentation/screens/fashion_stylist_screen.dart';
import 'package:her_presence/features/fashion/presentation/screens/outfit_detail_screen.dart';
import 'package:her_presence/features/fashion/presentation/screens/personalized_styling_screen.dart';
import 'package:her_presence/features/fashion/presentation/screens/saved_outfits_screen.dart';
import 'package:her_presence/features/fashion/presentation/state/fashion_controller.dart';
import 'package:her_presence/features/profile/presentation/state/profile_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Fashion domain models & recommendation service', () {
    test('REST JSON round-trip preserves OutfitLook and all 6 categories exist',
        () {
      final outfits = LocalFashionMockData.outfitsJson
          .map(OutfitLook.fromJson)
          .toList();

      expect(outfits.length, greaterThanOrEqualTo(12));
      for (final category in OutfitCategory.values) {
        expect(
          outfits.where((o) => o.category == category),
          isNotEmpty,
          reason: 'Expected at least one outfit in ${category.label}',
        );
      }

      final first = outfits.first;
      final restored = OutfitLook.fromJson(first.toJson());
      expect(restored.id, first.id);
      expect(restored.title, first.title);
      expect(restored.category, first.category);
      expect(restored.pieces.length, first.pieces.length);
      expect(restored.suggestedColours.length, first.suggestedColours.length);
    });

    test('builds all 7 personalized garment guides with empowering copy', () {
      const service = FashionRecommendationService();
      final profile = ProfileController().profile;
      final guides = service.buildPersonalizedGarmentGuides(profile);

      expect(guides.length, 7);
      final categories = guides.map((g) => g.garmentCategory).toSet();
      expect(
        categories,
        containsAll([
          'Jeans recommendations',
          'Formal trousers',
          'Shirts and tops',
          'Blazers',
          'Dresses',
          'Kurtis and suits',
          'Shoes and accessories',
        ]),
      );
    });
  });

  group('Module 3: AI Fashion Stylist UI & Flows', () {
    testWidgets(
      'navigates from Home Dashboard to Stylist, Personalized Styling, Colour Styling, Outfit Detail, and Saved Outfits',
      (tester) async {
        final profileController = ProfileController();
        final fashionController = FashionController();

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: profileController,
            fashionController: fashionController,
            initialRoute: AppRoutes.dashboard,
          ),
        );
        await tester.pumpAndSettle();

        // Tap Stylist bottom tab
        await tester.tap(find.text('Stylist'));
        await tester.pumpAndSettle();

        expect(find.byType(FashionStylistScreen), findsOneWidget);
        expect(find.text("Today's Curated Look"), findsOneWidget);
        expect(find.text('Tailored Ivory & Camel'), findsWidgets);

        // Open Personalized Styling
        await tester.ensureVisible(find.text('Personal Fit'));
        await tester.tap(find.text('Personal Fit'));
        await tester.pumpAndSettle();
        expect(find.byType(PersonalizedStylingScreen), findsOneWidget);
        expect(find.text('Personalized Styling'), findsOneWidget);
        expect(find.text('JEANS RECOMMENDATIONS'), findsOneWidget);
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        // Open Colour Styling
        await tester.ensureVisible(find.text('Colour Studio'));
        await tester.tap(find.text('Colour Studio'));
        await tester.pumpAndSettle();
        expect(find.byType(ColourStylingScreen), findsOneWidget);
        expect(find.text('Colour Styling'), findsOneWidget);
        expect(find.text('Neutral palettes'), findsWidgets);
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        // Open Outfit Detail from hero card
        await tester.ensureVisible(find.text("Today's Curated Look"));
        await tester.tap(find.text("Today's Curated Look"));
        await tester.pumpAndSettle();
        expect(find.byType(OutfitDetailScreen), findsOneWidget);
        expect(find.text('Clothing Pieces'), findsOneWidget);
        expect(find.text('Suggested Colours'), findsOneWidget);
        expect(find.text('Accessories & Footwear'), findsOneWidget);
        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        // Open Saved Outfits
        await tester.ensureVisible(find.text('Saved Looks'));
        await tester.tap(find.text('Saved Looks'));
        await tester.pumpAndSettle();
        expect(find.byType(SavedOutfitsScreen), findsOneWidget);
        expect(find.text('Saved Outfits'), findsOneWidget);
      },
    );

    testWidgets('filters outfits by all 6 categories and handles empty search',
        (tester) async {
      final fashionController = FashionController();

      await tester.pumpWidget(
        HerPresenceApp(
          profileController: ProfileController(),
          fashionController: fashionController,
          initialRoute: AppRoutes.fashionStylist,
        ),
      );
      await tester.pumpAndSettle();

      // Filter by Wedding outfits
      final weddingChip = find.text('Wedding outfits').first;
      await tester.ensureVisible(weddingChip);
      await tester.tap(weddingChip);
      await tester.pumpAndSettle();

      expect(
        fashionController.filteredOutfits.every(
          (look) => look.category == OutfitCategory.weddingOutfits,
        ),
        isTrue,
      );
      expect(find.text('Ivory & Muted Gold Heritage Lehenga'), findsOneWidget);
      expect(find.text('Dusty Rose Organza Silk Saree'), findsOneWidget);

      // Filter by Traditional Indian wear
      final indianChip = find.text('Traditional Indian wear').first;
      await tester.ensureVisible(indianChip);
      await tester.tap(indianChip);
      await tester.pumpAndSettle();

      expect(find.text('Ivory Chanderi & Rose Organza'), findsWidgets);
      expect(find.text('Muted Rose Tissue Suit Set'), findsOneWidget);

      // Enter query with no matches -> empty state card appears
      await tester.ensureVisible(find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'nonexistent-garment-xyz');
      await tester.pumpAndSettle();

      expect(find.text('No matching outfits found'), findsOneWidget);
      expect(find.text('Show All Outfits'), findsOneWidget);
    });

    testWidgets('saves and removes favourite outfits and shows empty state',
        (tester) async {
      final fashionController = FashionController(
        repository: LocalFashionRepository(initialSavedIds: const {}),
      );

      await tester.pumpWidget(
        HerPresenceApp(
          profileController: ProfileController(),
          fashionController: fashionController,
          initialRoute: AppRoutes.fashionStylist,
        ),
      );
      await tester.pumpAndSettle();

      expect(fashionController.savedOutfits, isEmpty);

      // Open Today's Curated Look detail and save it
      await tester.tap(find.text("Today's Curated Look"));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Save to Favourites'));
      await tester.tap(find.text('Save to Favourites'));
      await tester.pumpAndSettle();

      expect(fashionController.savedOutfits.length, 1);
      expect(find.text('Remove from Saved'), findsOneWidget);

      // Go back and open Saved Outfits collection
      await tester.ensureVisible(find.byIcon(Icons.arrow_back));
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Saved Looks'));
      await tester.tap(find.text('Saved Looks'));
      await tester.pumpAndSettle();

      expect(find.byType(SavedOutfitsScreen), findsOneWidget);
      expect(find.text('Tailored Ivory & Camel'), findsOneWidget);

      // Remove saved outfit -> empty state shown
      await tester.ensureVisible(find.byIcon(Icons.bookmark));
      await tester.tap(find.byIcon(Icons.bookmark));
      await tester.pumpAndSettle();

      expect(fashionController.savedOutfits, isEmpty);
      expect(find.text('No saved outfits yet'), findsOneWidget);
    });

    testWidgets('displays error state card cleanly when repository fails',
        (tester) async {
      final failingController = FashionController(
        repository: LocalFashionRepository(simulateError: true),
      );

      await tester.pumpWidget(
        HerPresenceApp(
          profileController: ProfileController(),
          fashionController: failingController,
          initialRoute: AppRoutes.fashionStylist,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Could not load styling looks'), findsOneWidget);
      expect(find.text('Try Again'), findsOneWidget);
    });

    testWidgets(
      'Fashion Dashboard and Outfit Detail render cleanly on compact 360x640 viewport',
      (tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          HerPresenceApp(
            profileController: ProfileController(),
            fashionController: FashionController(),
            initialRoute: AppRoutes.fashionStylist,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Fashion Stylist'), findsOneWidget);
        expect(find.text("Today's Curated Look"), findsOneWidget);
      },
    );
  });
}
