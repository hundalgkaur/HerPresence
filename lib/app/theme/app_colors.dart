import 'package:flutter/material.dart';

/// Color tokens mapped 1:1 from the Stitch `DESIGN.md` design system
/// for HerPresence (ivory, beige, dusty rose, and muted gold).
abstract final class AppColors {
  // Brand accents & semantic helpers
  static const Color dustyRose = Color(0xFFC7979E);
  static const Color mutedGold = Color(0xFFC8A676);
  static const Color champagneTint = Color(0xFFFFEEDB);
  static const Color success = Color(0xFF2E6B4F);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color warning = Color(0xFF9A6700);
  static const Color onWarning = Color(0xFFFFFFFF);

  // Light palette (Material 3)
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF6B3841),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF874F58),
    onPrimaryContainer: Color(0xFFFFFFFF),
    secondary: Color(0xFF755A30),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFDD7A3),
    onSecondaryContainer: Color(0xFF422C06),
    tertiary: Color(0xFF623D43),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFF7D545B),
    onTertiaryContainer: Color(0xFFFFFFFF),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF93000A),
    surface: Color(0xFFFDF9F3),
    onSurface: Color(0xFF1C1C18),
    surfaceDim: Color(0xFFDDDAD4),
    surfaceBright: Color(0xFFFDF9F3),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF7F3ED),
    surfaceContainer: Color(0xFFF1EDE7),
    surfaceContainerHigh: Color(0xFFEBE8E2),
    surfaceContainerHighest: Color(0xFFE6E2DC),
    onSurfaceVariant: Color(0xFF514345),
    outline: Color(0xFF847375),
    outlineVariant: Color(0xFFD6C2C3),
    inverseSurface: Color(0xFF31302D),
    onInverseSurface: Color(0xFFF4F0EA),
    inversePrimary: Color(0xFFFBB4BD),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );

  // Dark palette (Material 3)
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFFBB4BD),
    onPrimary: Color(0xFF50222A),
    primaryContainer: Color(0xFF874F58),
    onPrimaryContainer: Color(0xFFFFCDD3),
    secondary: Color(0xFFE5C18F),
    onSecondary: Color(0xFF422C06),
    secondaryContainer: Color(0xFF5B421B),
    onSecondaryContainer: Color(0xFFD3B07F),
    tertiary: Color(0xFFEDB9C1),
    onTertiary: Color(0xFF48272D),
    tertiaryContainer: Color(0xFF7D545B),
    onTertiaryContainer: Color(0xFFFFCDD4),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF141310),
    onSurface: Color(0xFFE6E2DC),
    surfaceDim: Color(0xFF141310),
    surfaceBright: Color(0xFF3A3935),
    surfaceContainerLowest: Color(0xFF0F0E0B),
    surfaceContainerLow: Color(0xFF1C1C18),
    surfaceContainer: Color(0xFF20201C),
    surfaceContainerHigh: Color(0xFF2B2A26),
    surfaceContainerHighest: Color(0xFF363531),
    onSurfaceVariant: Color(0xFFD6C2C3),
    outline: Color(0xFF9E8C8E),
    outlineVariant: Color(0xFF514345),
    inverseSurface: Color(0xFFE6E2DC),
    onInverseSurface: Color(0xFF31302D),
    inversePrimary: Color(0xFF864E57),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
  );
}
