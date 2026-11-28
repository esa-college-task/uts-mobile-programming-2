import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/category_badge.dart';

class ModuleCard extends StatelessWidget {
  const ModuleCard({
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
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ModuleThumbnail(module: module, size: 52),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CategoryBadge(category: module.category),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            '${module.durationMinutes} menit · ${module.pointsCount} poin',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.caption(
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      module.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.cardTitle(),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      module.summary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodySmall(color: AppColors.inkMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ModuleFavoriteButton(
                    isFavorite: module.isFavorite,
                    onPressed: onToggleFavorite,
                  ),
                  const SizedBox(height: 4),
                  ModuleActionChip(isDone: module.isDone, onTap: onTapStudy),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModuleThumbnail extends StatelessWidget {
  const ModuleThumbnail({super.key, required this.module, required this.size});

  final StudyModule module;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            module.category.assetPath,
            width: size,
            height: size,
            cacheWidth: 128,
            cacheHeight: 128,
            fit: BoxFit.cover,
          ),
        ),
        if (module.isDone)
          Positioned(
            right: -4,
            bottom: -4,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: AppColors.inkPrimary,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 11,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}

class ModuleFavoriteButton extends StatelessWidget {
  const ModuleFavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
  });

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: isFavorite ? 'Hapus dari favorit' : 'Simpan ke favorit',
      onPressed: onPressed,
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      icon: Icon(
        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        size: 20,
        color: isFavorite ? AppColors.accentRose : AppColors.inkMuted,
      ),
    );
  }
}

class ModuleActionChip extends StatelessWidget {
  const ModuleActionChip({
    super.key,
    required this.isDone,
    required this.onTap,
    this.centered = false,
  });

  final bool isDone;
  final VoidCallback onTap;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        constraints: const BoxConstraints(minHeight: 34),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        alignment: centered ? Alignment.center : null,
        decoration: BoxDecoration(
          color: isDone ? AppColors.surfaceMuted : AppColors.accentRose,
          borderRadius: BorderRadius.circular(999),
          border: isDone ? Border.all(color: AppColors.surfaceBorder) : null,
        ),
        child: Text(
          isDone ? 'Ulangi' : 'Pelajari',
          style: AppTypography.chipLabel(
            color: isDone ? AppColors.inkPrimary : Colors.white,
          ),
        ),
      ),
    );
  }
}
