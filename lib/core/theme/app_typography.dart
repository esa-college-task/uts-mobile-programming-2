import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';

abstract final class AppTypography {
  static TextStyle _heading({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.inkPrimary,
    double height = 1.3,
  }) {
    return GoogleFonts.quicksand(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle _body({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.inkPrimary,
    double height = 1.4,
  }) {
    return GoogleFonts.lexend(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle heroTitle({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 20, height: 1.25, color: color);

  static TextStyle headline({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 18, height: 1.3, color: color);

  static TextStyle sectionTitle({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 16, height: 1.3, color: color);

  static TextStyle cardTitle({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 14, height: 1.3, color: color);

  static TextStyle cardTitleCompact({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 13, height: 1.25, color: color);

  static TextStyle buttonLabel({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 13, height: 1.2, color: color);

  static TextStyle chipLabel({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 12, height: 1.2, color: color);

  static TextStyle badgeLabel({Color color = AppColors.inkPrimary}) =>
      _heading(fontSize: 11, height: 1.2, color: color);

  static TextStyle bodyLarge({
    Color color = AppColors.inkPrimary,
    FontWeight fontWeight = FontWeight.w400,
  }) => _body(fontSize: 14, fontWeight: fontWeight, color: color);

  static TextStyle bodyMedium({
    Color color = AppColors.inkPrimary,
    FontWeight fontWeight = FontWeight.w400,
  }) => _body(fontSize: 13, fontWeight: fontWeight, color: color);

  static TextStyle bodySmall({
    Color color = AppColors.inkMuted,
    FontWeight fontWeight = FontWeight.w400,
  }) => _body(fontSize: 12, fontWeight: fontWeight, color: color, height: 1.35);

  static TextStyle caption({
    Color color = AppColors.inkMuted,
    FontWeight fontWeight = FontWeight.w500,
  }) => _body(fontSize: 11, fontWeight: fontWeight, color: color, height: 1.3);

  static TextTheme buildTextTheme() {
    return TextTheme(
      headlineSmall: heroTitle(),
      titleLarge: headline(),
      titleMedium: sectionTitle(),
      titleSmall: cardTitle(),
      bodyLarge: bodyLarge(),
      bodyMedium: bodyMedium(),
      bodySmall: bodySmall(),
      labelLarge: buttonLabel(),
      labelMedium: chipLabel(),
      labelSmall: caption(),
    );
  }
}
