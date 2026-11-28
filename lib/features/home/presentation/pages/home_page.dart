import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:uts_mobile_programming_2/core/theme/app_colors.dart';
import 'package:uts_mobile_programming_2/core/theme/app_typography.dart';
import 'package:uts_mobile_programming_2/core/widgets/empty_views.dart';
import 'package:uts_mobile_programming_2/core/widgets/error_views.dart';
import 'package:uts_mobile_programming_2/core/widgets/loading_views.dart';
import 'package:uts_mobile_programming_2/features/auth/presentation/providers/auth_provider.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/providers/home_provider.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/home_header.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/module_card.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/module_detail_sheet.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/module_grid_card.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/quick_modules_slider.dart';
import 'package:uts_mobile_programming_2/features/home/presentation/widgets/search_filter_bar.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();
  final GlobalKey _headerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(_handleSearchFocusChange);
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_handleSearchFocusChange);
    _searchFocusNode.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleSearchFocusChange() {
    if (mounted) setState(() {});
    if (!_searchFocusNode.hasFocus) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      final headerBox =
          _headerKey.currentContext?.findRenderObject() as RenderBox?;
      if (headerBox == null) return;
      final targetOffset = headerBox.size.height;
      if (_scrollController.offset < targetOffset) {
        _scrollController.animateTo(
          targetOffset,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _clearSearchAndReset() {
    _searchController.clear();
    _searchFocusNode.unfocus();
    ref.read(homeProvider.notifier).resetFilters();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final state = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);
    final filtered = state.filteredModules;
    final visible = state.visibleModules;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isWideScreen = screenWidth >= 600;
    final showGrid = state.viewMode == ModuleViewMode.grid || isWideScreen;
    final gridColumns = screenWidth >= 900 ? 3 : 2;
    final isFavoritesEmpty =
        state.selectedFilter == StudyFilter.favorites &&
        state.searchQuery.trim().isEmpty;
    final isSearchActive =
        _searchFocusNode.hasFocus || state.searchQuery.trim().isNotEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: AppColors.canvas,
      ),
      child: Scaffold(
        backgroundColor: AppColors.canvas,
        body: SafeArea(
          bottom: false,
          child: CustomScrollView(
            controller: _scrollController,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(
                child: KeyedSubtree(
                  key: _headerKey,
                  child: HomeHeader(
                    user: user,
                    stats: state.stats,
                    weeklyDays: state.weeklyDays,
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: SearchFilterBarDelegate(
                  searchController: _searchController,
                  focusNode: _searchFocusNode,
                  searchQuery: state.searchQuery,
                  selectedFilter: state.selectedFilter,
                  onSearchChanged: notifier.setSearchQuery,
                  onClearSearch: () {
                    _searchController.clear();
                    notifier.setSearchQuery('');
                  },
                  onFilterSelected: notifier.setFilter,
                ),
              ),
              if (state.isLoading)
                const SliverToBoxAdapter(
                  child: LoadingView(
                    message: 'Menyiapkan materi belajar SKD...',
                  ),
                )
              else if (state.errorMessage != null)
                SliverToBoxAdapter(
                  child: ErrorView(
                    title: 'Gagal memuat materi belajar',
                    message: state.errorMessage!,
                    onRetry: notifier.loadModules,
                  ),
                )
              else ...[
                if (!state.hasActiveFilters)
                  SliverToBoxAdapter(
                    child: QuickModulesSlider(
                      modules: state.spotlightModules,
                      onSelectModule: (m) =>
                          showModuleDetailSheet(context, m.id),
                      onToggleFavorite: notifier.toggleFavorite,
                    ),
                  ),
                SliverToBoxAdapter(
                  child: _CollectionHeader(
                    visibleCount: visible.length,
                    hasMore: state.hasMoreModules,
                    viewMode: state.viewMode,
                    isWideScreen: isWideScreen,
                    onToggleView: notifier.toggleViewMode,
                  ),
                ),
                if (filtered.isEmpty)
                  SliverToBoxAdapter(
                    child: EmptyView(
                      icon: isFavoritesEmpty
                          ? Icons.favorite_border_rounded
                          : Icons.search_off_rounded,
                      title: isFavoritesEmpty
                          ? 'Belum ada modul favorit'
                          : 'Materi tidak ditemukan',
                      description: isFavoritesEmpty
                          ? 'Ketuk ikon hati pada modul untuk menyimpannya di sini.'
                          : 'Coba ubah kata kunci pencarian atau kembali ke filter Semua.',
                      actionLabel: isFavoritesEmpty
                          ? 'Lihat Semua Modul'
                          : 'Reset Filter',
                      onAction: _clearSearchAndReset,
                    ),
                  )
                else ...[
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      4,
                      16,
                      state.hasMoreModules ? 12 : 32,
                    ),
                    sliver: showGrid
                        ? SliverGrid.builder(
                            itemCount: visible.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: gridColumns,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  mainAxisExtent: 238,
                                ),
                            itemBuilder: (context, index) {
                              final module = visible[index];
                              return ModuleGridCard(
                                module: module,
                                onTapStudy: () =>
                                    showModuleDetailSheet(context, module.id),
                                onToggleFavorite: () =>
                                    notifier.toggleFavorite(module.id),
                              );
                            },
                          )
                        : SliverList.separated(
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final module = visible[index];
                              return ModuleCard(
                                module: module,
                                onTapStudy: () =>
                                    showModuleDetailSheet(context, module.id),
                                onToggleFavorite: () =>
                                    notifier.toggleFavorite(module.id),
                              );
                            },
                          ),
                  ),
                  if (state.hasMoreModules)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                        child: Center(
                          child: state.isLoadingMore
                              ? Container(
                                  height: 44,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: AppColors.surfaceBorder,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.accentRose,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        'Memuat submateri lainnya...',
                                        style: AppTypography.bodySmall(
                                          color: AppColors.inkMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : OutlinedButton.icon(
                                  onPressed: notifier.loadMore,
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(44, 44),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 10,
                                    ),
                                    foregroundColor: AppColors.inkPrimary,
                                    backgroundColor: AppColors.surface,
                                    side: const BorderSide(
                                      color: AppColors.surfaceBorder,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.expand_more_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                    'Muat Lebih Banyak',
                                    style: AppTypography.buttonLabel(),
                                  ),
                                ),
                        ),
                      ),
                    ),
                ],
              ],

              if (isSearchActive)
                SliverLayoutBuilder(
                  builder: (context, constraints) {
                    final headerBox =
                        _headerKey.currentContext?.findRenderObject()
                            as RenderBox?;
                    final headerHeight = headerBox?.size.height ?? 0;
                    final neededTail =
                        (headerHeight +
                                constraints.viewportMainAxisExtent -
                                constraints.precedingScrollExtent)
                            .clamp(0.0, constraints.viewportMainAxisExtent);
                    return SliverToBoxAdapter(
                      child: SizedBox(height: neededTail),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CollectionHeader extends StatelessWidget {
  const _CollectionHeader({
    required this.visibleCount,
    required this.hasMore,
    required this.viewMode,
    required this.isWideScreen,
    required this.onToggleView,
  });

  final int visibleCount;
  final bool hasMore;
  final ModuleViewMode viewMode;
  final bool isWideScreen;
  final VoidCallback onToggleView;

  @override
  Widget build(BuildContext context) {
    final countLabel = hasMore
        ? '$visibleCount topik ditampilkan'
        : '$visibleCount topik tersedia';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Semua Submateri', style: AppTypography.sectionTitle()),
                Text(
                  countLabel,
                  style: AppTypography.bodySmall(color: AppColors.inkMuted),
                ),
              ],
            ),
          ),
          if (!isWideScreen)
            _ViewModeToggle(viewMode: viewMode, onToggle: onToggleView),
        ],
      ),
    );
  }
}

class _ViewModeToggle extends StatelessWidget {
  const _ViewModeToggle({required this.viewMode, required this.onToggle});

  final ModuleViewMode viewMode;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final isList = viewMode == ModuleViewMode.list;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ModeButton(
            icon: Icons.view_agenda_outlined,
            tooltip: 'Tampilan daftar',
            selected: isList,
            onTap: isList ? null : onToggle,
          ),
          _ModeButton(
            icon: Icons.grid_view_rounded,
            tooltip: 'Tampilan grid',
            selected: !isList,
            onTap: !isList ? null : onToggle,
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.icon,
    required this.tooltip,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      padding: EdgeInsets.zero,
      icon: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: selected ? AppColors.inkPrimary : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 18,
          color: selected ? Colors.white : AppColors.inkMuted,
        ),
      ),
    );
  }
}
