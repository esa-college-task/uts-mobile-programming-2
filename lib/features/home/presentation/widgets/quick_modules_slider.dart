import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/module_grid_card.dart';

class QuickModulesSlider extends StatelessWidget {
  const QuickModulesSlider({
    super.key,
    required this.modules,
    required this.onSelectModule,
    required this.onToggleFavorite,
  });

  final List<StudyModule> modules;
  final ValueChanged<StudyModule> onSelectModule;
  final ValueChanged<String> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    if (modules.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
          child: Row(
            children: [
              Expanded(
                child: Text('Quiz Cepat', style: AppTypography.sectionTitle()),
              ),
              Text(
                '3 - 5 menit',
                style: AppTypography.bodySmall(color: AppColors.inkMuted),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 234,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: modules.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final module = modules[index];
              return SizedBox(
                width: 212,
                child: ModuleGridCard(
                  module: module,
                  onTapStudy: () => onSelectModule(module),
                  onToggleFavorite: () => onToggleFavorite(module.id),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
