import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';

({Color bg, Color ink}) categoryTone(StudyCategory category) {
  return switch (category) {
    StudyCategory.twk => (bg: AppColors.twkBg, ink: AppColors.twkInk),
    StudyCategory.tiu => (bg: AppColors.tiuBg, ink: AppColors.tiuInk),
    StudyCategory.tkp => (bg: AppColors.tkpBg, ink: AppColors.tkpInk),
  };
}

class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});

  final StudyCategory category;

  @override
  Widget build(BuildContext context) {
    final tone = categoryTone(category);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        category.code,
        style: AppTypography.badgeLabel(color: tone.ink),
      ),
    );
  }
}
