import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography scale mapped 1:1 from Stitch `DESIGN.md`.
///
/// - Display / Headlines: Crimson Pro
/// - UI / Body / Labels: Commissioner
/// - Micro-metadata / Step counters: Spline Sans Mono
abstract final class AppTypography {
  static TextTheme buildTextTheme(ColorScheme colorScheme) {
    final onSurface = colorScheme.onSurface;
    final onSurfaceVariant = colorScheme.onSurfaceVariant;

    return TextTheme(
      displayLarge: GoogleFonts.crimsonPro(
        fontSize: 32,
        fontWeight: FontWeight.w500,
        height: 38 / 32,
        letterSpacing: -0.25,
        color: onSurface,
      ),
      headlineLarge: GoogleFonts.crimsonPro(
        fontSize: 28,
        fontWeight: FontWeight.w500,
        height: 34 / 28,
        letterSpacing: -0.2,
        color: onSurface,
      ),
      headlineMedium: GoogleFonts.crimsonPro(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        height: 30 / 24,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleLarge: GoogleFonts.commissioner(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 24 / 18,
        letterSpacing: 0,
        color: onSurface,
      ),
      titleMedium: GoogleFonts.commissioner(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 22 / 16,
        letterSpacing: 0.1,
        color: onSurface,
      ),
      bodyLarge: GoogleFonts.commissioner(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 25 / 16,
        letterSpacing: 0.1,
        color: onSurface,
      ),
      bodyMedium: GoogleFonts.commissioner(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 22 / 14,
        letterSpacing: 0.15,
        color: onSurfaceVariant,
      ),
      labelLarge: GoogleFonts.commissioner(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: 0.4,
        color: onSurface,
      ),
      labelMedium: GoogleFonts.commissioner(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
        letterSpacing: 0.5,
        color: onSurfaceVariant,
      ),
      labelSmall: GoogleFonts.splineSansMono(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16 / 12,
        letterSpacing: 0.8,
        color: onSurfaceVariant,
      ),
    );
  }
}
