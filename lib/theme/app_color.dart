import 'package:flutter/material.dart';

/// AppColors — matches Figma tokens exactly (Dark Theme)
class AppColors {
  // ===================== TEXT =====================
  static const Color text1 = Color(0xFFFFFFFF); // 100%
  static const Color text2 = Color(0xB8FFFFFF); // 72%
  static const Color text3 = Color(0x7AFFFFFF); // 48%
  static const Color text4 = Color(0x3DFFFFFF); // 24%
  static const Color text5 = Color(0x3DFFFFFF); // 24%

  // ===================== BASE =====================
  static const Color base1 = Color(0xFF101010);
  static const Color base2 = Color(0xFF151515);

  // ===================== SURFACE =====================
  static const Color surfaceWhite1 = Color(0x05FFFFFF); // 2%
  static const Color surfaceWhite2 = Color(0xFF1C1C1C); // 5%

  static const Color surfaceBlack1 = Color(0xE6101010); // 90%
  static const Color surfaceBlack2 = Color(0xB3101010); // 70%
  static const Color surfaceBlack3 = Color(0x80101010); // 50%

  // ===================== COLORS =====================
  static const Color primaryAccent = Color(0xFF9196FF);
  static const Color secondaryAccent = Color(0xFF5961FF);
  static const Color positive = Color(0xFF5EBD8B);
  static const Color negative = Color(0xFFC22743);

  // ===================== BORDER =====================
  // Gradient border can’t be represented as a single color
  static const Gradient borderGradient = LinearGradient(
    colors: [Color(0x00FFFFFF), Color(0x26FFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color border1 = Color(0x14FFFFFF); // 8%
  static const Color border2 = Color(0x29FFFFFF); // 16%
  static const Color border3 = Color(0x3DFFFFFF); // 24%

  // ===================== EFFECTS =====================
  static const double bgBlur12 = 12.0;
  static const double bgBlur40 = 40.0;
  static const double bgBlur80 = 80.0;
}
