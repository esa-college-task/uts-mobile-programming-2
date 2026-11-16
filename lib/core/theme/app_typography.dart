import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static TextStyle displayHeading({
    double fontSize = 18,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.inkPrimary,
    double? height,
  }) {
    return GoogleFonts.quicksand(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle body({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.inkPrimary,
    double height = 1.45,
  }) {
    return GoogleFonts.lexend(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextTheme buildTextTheme() {
    return TextTheme(
      headlineSmall: displayHeading(fontSize: 20, height: 1.25),
      titleLarge: displayHeading(fontSize: 18, height: 1.3),
      titleMedium: displayHeading(fontSize: 15, height: 1.3),
      titleSmall: displayHeading(fontSize: 13.5, height: 1.35),
      bodyLarge: body(fontSize: 14, color: AppColors.inkPrimary),
      bodyMedium: body(fontSize: 13, color: AppColors.inkPrimary),
      bodySmall: body(fontSize: 12, color: AppColors.inkMuted),
      labelLarge: displayHeading(fontSize: 13, fontWeight: FontWeight.w700),
      labelMedium: body(fontSize: 11.5, fontWeight: FontWeight.w600),
      labelSmall: body(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: AppColors.inkMuted,
      ),
    );
  }
}
