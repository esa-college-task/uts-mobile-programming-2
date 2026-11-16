import 'package:flutter/material.dart';

abstract final class AppColors {
  // Main Gradient
  static const Color skyBase = Color(0xFFBFE4FA);
  static const Color pinkBase = Color(0xFFF9CEDE);

  // Neutral surfaces and accecent
  static const Color canvas = Color(0xFFFAFBFD);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF3F7FA);
  static const Color surfaceBorder = Color(0xFFE5ECF2);
  static const Color inkPrimary = Color(0xFF182026);
  static const Color inkMuted = Color(0xFF42525E);

  // Contrast accent
  static const Color accentRose = Color(0xFFB41856);
  static const Color accentSoft = Color(0xFFFCE8F0);
  static const Color accentSoftText = Color(0xFF9E164B);

  // Category-specific badge & thumbnail tones
  static const Color twkBg = Color(0xFFFCE8F0);
  static const Color twkInk = Color(0xFF9E164B);
  static const Color tiuBg = Color(0xFFE0F4F7);
  static const Color tiuInk = Color(0xFF08555E);
  static const Color tkpBg = Color(0xFFFEF3C7);
  static const Color tkpInk = Color(0xFF7A4B00);

  // Semantic feedback
  static const Color successBg = Color(0xFFE0F4F7);
  static const Color successInk = Color(0xFF08555E);
  static const Color errorBg = Color(0xFFFCE8F0);
  static const Color errorInk = Color(0xFF9E164B);
}
