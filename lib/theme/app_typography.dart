import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// AppTypography — direct access to all text tokens (Dark Mode)
class AppTypography {
  // Base Google Font theme (dark mode)
  static final TextTheme base = GoogleFonts.spaceGroteskTextTheme(
    ThemeData.dark().textTheme,
  );

  // ================= HEADINGS =================

  static final TextStyle headingH1Bold = base.displayLarge!.copyWith(
    fontSize: 28,
    height: 36 / 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.03 * 28,
  );

  static final TextStyle headingH1Regular = base.displayMedium!.copyWith(
    fontSize: 28,
    height: 36 / 28,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.03 * 28,
  );

  static final TextStyle headingH2Bold = base.headlineLarge!.copyWith(
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.02 * 24,
  );

  static final TextStyle headingH2Regular = base.headlineMedium!.copyWith(
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.02 * 24,
  );

  static final TextStyle headingH3Bold = base.titleLarge!.copyWith(
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.01 * 20,
  );

  static final TextStyle headingH3Regular = base.titleMedium!.copyWith(
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.01 * 20,
  );

  // ================= BODY =================

  static final TextStyle bodyB1Bold = base.bodyLarge!.copyWith(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle bodyB1Regular = base.bodyMedium!.copyWith(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle bodyB2Bold = base.bodySmall!.copyWith(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle bodyB2Regular = base.bodySmall!.copyWith(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
  );

  // ================= SUBTEXT =================

  static final TextStyle subtextS1Bold = base.labelLarge!.copyWith(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle subtextS1Regular = base.labelMedium!.copyWith(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle subtextS2 = base.labelSmall!.copyWith(
    fontSize: 10,
    height: 12 / 10,
    fontWeight: FontWeight.w400,
  );
}
