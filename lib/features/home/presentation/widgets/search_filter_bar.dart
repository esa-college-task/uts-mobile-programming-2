import 'package:flutter/material.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';

class SearchFilterBarDelegate extends SliverPersistentHeaderDelegate {
  SearchFilterBarDelegate({
    required this.searchController,
    required this.focusNode,
    required this.searchQuery,
    required this.selectedFilter,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onFilterSelected,
  });

  final TextEditingController searchController;
  final FocusNode focusNode;
  final String searchQuery;
  final StudyFilter selectedFilter;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<StudyFilter> onFilterSelected;

  static const double _baseHeight = 114;

  @override
  double get minExtent => _baseHeight;

  @override
  double get maxExtent => _baseHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final isPinned = shrinkOffset > 0 || overlapsContent;

    return RepaintBoundary(
      child: Container(
        height: maxExtent,
        decoration: BoxDecoration(
          color: AppColors.canvas,
          border: Border(
            bottom: BorderSide(
              color: isPinned ? AppColors.surfaceBorder : Colors.transparent,
              width: 1,
            ),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: Column(
          children: [
            SizedBox(
              height: 48,
              child: TextField(
                controller: searchController,
                focusNode: focusNode,
                onChanged: onSearchChanged,
                textInputAction: TextInputAction.search,
                style: AppTypography.bodyMedium(),
                decoration: InputDecoration(
                  hintText: 'Cari materi: silogisme, bela negara, deret...',
                  hintStyle: AppTypography.bodySmall(color: AppColors.inkMuted),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    size: 20,
                    color: AppColors.inkMuted,
                  ),
                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                          tooltip: 'Hapus pencarian',
                          onPressed: onClearSearch,
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.inkMuted,
                          ),
                        )
                      : null,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: StudyFilter.values.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = StudyFilter.values[index];
                  final isSelected = filter == selectedFilter;
                  return _FilterChipButton(
                    filter: filter,
                    isSelected: isSelected,
                    onTap: () => onFilterSelected(filter),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SearchFilterBarDelegate oldDelegate) {
    return searchQuery != oldDelegate.searchQuery ||
        selectedFilter != oldDelegate.selectedFilter;
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.filter,
    required this.isSelected,
    required this.onTap,
  });

  final StudyFilter filter;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isFavoriteTab = filter == StudyFilter.favorites;
    final activeBg = isFavoriteTab
        ? AppColors.accentRose
        : AppColors.inkPrimary;

    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Filter ${filter.label}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          alignment: Alignment.center,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? activeBg : AppColors.surface,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: isSelected ? activeBg : AppColors.surfaceBorder,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isFavoriteTab) ...[
                  Icon(
                    isSelected
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 14,
                    color: isSelected ? Colors.white : AppColors.accentRose,
                  ),
                  const SizedBox(width: 5),
                ],
                Text(
                  filter.label,
                  style: AppTypography.chipLabel(
                    color: isSelected ? Colors.white : AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
