import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/category_badge.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/module_card.dart';

class ModuleGridCard extends StatelessWidget {
  const ModuleGridCard({
    super.key,
    required this.module,
    required this.onTapStudy,
    required this.onToggleFavorite,
  });

  final StudyModule module;
  final VoidCallback onTapStudy;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTapStudy,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ModuleThumbnail(module: module, size: 40),
                  const Spacer(),
                  ModuleFavoriteButton(
                    isFavorite: module.isFavorite,
                    onPressed: onToggleFavorite,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  CategoryBadge(category: module.category),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '${module.durationMinutes} menit',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption(color: AppColors.inkMuted),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.cardTitleCompact(),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      module.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodySmall(color: AppColors.inkMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ModuleActionChip(
                  isDone: module.isDone,
                  onTap: onTapStudy,
                  centered: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
