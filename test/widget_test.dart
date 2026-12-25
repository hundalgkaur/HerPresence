import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:her_presence/app/app.dart';
import 'package:her_presence/app/routes/app_routes.dart';
import 'package:her_presence/app/theme/app_theme.dart';
import 'package:her_presence/features/authentication/presentation/screens/login_screen.dart';
import 'package:her_presence/features/authentication/presentation/screens/registration_screen.dart';
import 'package:her_presence/features/dashboard/presentation/screens/home_dashboard_screen.dart';
import 'package:her_presence/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:her_presence/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:her_presence/features/onboarding/presentation/screens/welcome_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Splash auto-navigates cleanly to Welcome screen', (
    tester,
  ) async {
    await tester.pumpWidget(const HerPresenceApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('HerPresence'), findsOneWidget);
    expect(find.text('VOL. I'), findsOneWidget);
    expect(find.text('PERSONAL PRESENCE STUDIO'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(
      find.text('Step into your quietest,\nmost magnetic presence'),
      findsOneWidget,
    );
    expect(find.text('Get Started'), findsOneWidget);
  });

  testWidgets('Onboarding advances through all 3 steps and opens Registration',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const OnboardingScreen(),
        routes: {
          AppRoutes.register: (_) => const RegistrationScreen(),
          AppRoutes.login: (_) => const LoginScreen(),
        },
      ),
    );

    expect(find.text('1 OF 3'), findsOneWidget);
    expect(find.text('Dress with effortless intention'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('2 OF 3'), findsOneWidget);
    expect(find.text('Move through every room with grace'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('3 OF 3'), findsOneWidget);
    expect(find.text('READY'), findsOneWidget);
    expect(find.text('Speak with calm clarity and warmth'), findsOneWidget);
    expect(find.text('Begin Your Journey'), findsOneWidget);

    await tester.tap(find.text('Begin Your Journey'));
    await tester.pumpAndSettle();

    expect(find.byType(RegistrationScreen), findsOneWidget);
  });

  testWidgets('Onboarding Skip jumps directly to Login screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const OnboardingScreen(),
        routes: {
          AppRoutes.login: (_) => const LoginScreen(),
        },
      ),
    );

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('Login validates fields and navigates to Home Dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const LoginScreen(),
        routes: {
          AppRoutes.dashboard: (_) => const HomeDashboardScreen(),
          AppRoutes.register: (_) => const RegistrationScreen(),
        },
      ),
    );

    // Submit empty form -> validation errors appear
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);

    // Enter valid credentials
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'elena@herpresence.app',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'presence123',
    );

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeDashboardScreen), findsOneWidget);
    expect(find.text('Good morning, Elena'), findsOneWidget);
    expect(find.text('84'), findsOneWidget);
    expect(find.text('12-day streak'), findsOneWidget);
    expect(find.text('The Two-Second Pause'), findsOneWidget);
    expect(find.text('Fashion Stylist'), findsOneWidget);
    expect(find.text('Confidence Academy'), findsOneWidget);
    expect(find.text('Walking & Sitting'), findsOneWidget);
    expect(find.text('Communication Coach'), findsOneWidget);
  });

  testWidgets('Registration validates fields, chips, and navigates to Home', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const RegistrationScreen(),
        routes: {
          AppRoutes.dashboard: (_) => const HomeDashboardScreen(),
          AppRoutes.login: (_) => const LoginScreen(),
        },
      ),
    );

    // Submit empty form -> validation errors appear
    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);

    // Fill valid registration details and select a goal chip
    await tester.enterText(find.byType(TextFormField).at(0), 'Elena Vance');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'elena@herpresence.app',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'presence123');
    await tester.tap(find.text('Posture'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeDashboardScreen), findsOneWidget);
  });

  testWidgets('Home Dashboard renders cleanly on compact 360x640 Android viewport',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const HomeDashboardScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Elena'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Stylist'), findsOneWidget);
    expect(find.text('Academy'), findsOneWidget);
    expect(find.text('Challenges'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
