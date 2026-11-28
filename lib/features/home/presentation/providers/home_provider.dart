import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:uts_mobile_programming_2/features/home/data/dummy_home_repository.dart';
import 'package:uts_mobile_programming_2/features/home/domain/home_repository.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/domain/progress_stats.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => const DummyHomeRepository(),
);

class HomeState {
  static const int pageSize = 6;

  const HomeState({
    required this.isLoading,
    required this.isLoadingMore,
    required this.modules,
    required this.weeklyDays,
    required this.streakDays,
    required this.todayCompleted,
    required this.searchQuery,
    required this.selectedFilter,
    required this.viewMode,
    required this.visibleCount,
    this.errorMessage,
  });

  static List<DayStreakEntry> uncheckedDays(List<DayStreakEntry> days) {
    return [for (final day in days) day.copyWith(isActive: false)];
  }

  factory HomeState.initial(List<DayStreakEntry> initialDays) {
    return HomeState(
      isLoading: true,
      isLoadingMore: false,
      modules: const [],
      weeklyDays: uncheckedDays(initialDays),
      streakDays: 0,
      todayCompleted: false,
      searchQuery: '',
      selectedFilter: StudyFilter.all,
      viewMode: ModuleViewMode.list,
      visibleCount: pageSize,
    );
  }

  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;
  final List<StudyModule> modules;
  final List<DayStreakEntry> weeklyDays;
  final int streakDays;
  final bool todayCompleted;
  final String searchQuery;
  final StudyFilter selectedFilter;
  final ModuleViewMode viewMode;
  final int visibleCount;

  bool get hasActiveFilters =>
      selectedFilter != StudyFilter.all || searchQuery.trim().isNotEmpty;

  List<StudyModule> get filteredModules {
    final query = searchQuery.trim().toLowerCase();
    return modules.where((module) {
      final matchesFilter = switch (selectedFilter) {
        StudyFilter.all => true,
        StudyFilter.twk => module.category == StudyCategory.twk,
        StudyFilter.tiu => module.category == StudyCategory.tiu,
        StudyFilter.tkp => module.category == StudyCategory.tkp,
        StudyFilter.favorites => module.isFavorite,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return module.title.toLowerCase().contains(query) ||
          module.summary.toLowerCase().contains(query) ||
          module.topicTag.toLowerCase().contains(query) ||
          module.category.code.toLowerCase().contains(query);
    }).toList();
  }

  List<StudyModule> get visibleModules =>
      filteredModules.take(visibleCount).toList();

  bool get hasMoreModules => visibleCount < filteredModules.length;

  int get remainingCount =>
      (filteredModules.length - visibleCount).clamp(0, filteredModules.length);

  List<StudyModule> get spotlightModules {
    return modules.where((module) => !module.isDone).take(4).toList();
  }

  StudyStats get stats {
    var twkDone = 0;
    var twkTotal = 0;
    var tiuDone = 0;
    var tiuTotal = 0;
    var tkpDone = 0;
    var tkpTotal = 0;

    for (final m in modules) {
      switch (m.category) {
        case StudyCategory.twk:
          twkTotal++;
          if (m.isDone) twkDone++;
        case StudyCategory.tiu:
          tiuTotal++;
          if (m.isDone) tiuDone++;
        case StudyCategory.tkp:
          tkpTotal++;
          if (m.isDone) tkpDone++;
      }
    }

    return StudyStats(
      streakDays: streakDays,
      todayCompleted: todayCompleted,
      completedCount: twkDone + tiuDone + tkpDone,
      totalCount: modules.length,
      twkDone: twkDone,
      twkTotal: twkTotal,
      tiuDone: tiuDone,
      tiuTotal: tiuTotal,
      tkpDone: tkpDone,
      tkpTotal: tkpTotal,
    );
  }

  HomeState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    bool clearError = false,
    List<StudyModule>? modules,
    List<DayStreakEntry>? weeklyDays,
    int? streakDays,
    bool? todayCompleted,
    String? searchQuery,
    StudyFilter? selectedFilter,
    ModuleViewMode? viewMode,
    int? visibleCount,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      modules: modules ?? this.modules,
      weeklyDays: weeklyDays ?? this.weeklyDays,
      streakDays: streakDays ?? this.streakDays,
      todayCompleted: todayCompleted ?? this.todayCompleted,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      viewMode: viewMode ?? this.viewMode,
      visibleCount: visibleCount ?? this.visibleCount,
    );
  }
}

class HomeNotifier extends Notifier<HomeState> {
  bool _disposed = false;

  @override
  HomeState build() {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    final repo = ref.read(homeRepositoryProvider);
    Future.microtask(loadModules);
    return HomeState.initial(repo.initialWeeklyStreak());
  }

  HomeState _errorState(List<DayStreakEntry> templateDays, String message) {
    return state.copyWith(
      isLoading: false,
      modules: const [],
      weeklyDays: HomeState.uncheckedDays(templateDays),
      streakDays: 0,
      todayCompleted: false,
      errorMessage: message,
    );
  }

  Future<void> loadModules() async {
    final repo = ref.read(homeRepositoryProvider);
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final modules = await repo.loadModules();
      final weeklyDays = repo.initialWeeklyStreak();
      if (_disposed) return;
      state = state.copyWith(
        isLoading: false,
        modules: modules,
        weeklyDays: weeklyDays,
        streakDays: weeklyDays.where((day) => day.isActive).length,
        todayCompleted: weeklyDays.any((day) => day.isToday && day.isActive),
        clearError: true,
      );
    } catch (error) {
      if (_disposed) return;
      state = _errorState(repo.initialWeeklyStreak(), error.toString());
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(
      searchQuery: query,
      visibleCount: HomeState.pageSize,
      isLoadingMore: false,
    );
  }

  void setFilter(StudyFilter filter) {
    state = state.copyWith(
      selectedFilter: filter,
      visibleCount: HomeState.pageSize,
      isLoadingMore: false,
    );
  }

  void resetFilters() {
    state = state.copyWith(
      searchQuery: '',
      selectedFilter: StudyFilter.all,
      visibleCount: HomeState.pageSize,
      isLoadingMore: false,
    );
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMoreModules) return;
    state = state.copyWith(isLoadingMore: true);
    await Future<void>.delayed(const Duration(seconds: 3));
    if (_disposed || !state.hasMoreModules) return;
    state = state.copyWith(
      isLoadingMore: false,
      visibleCount: state.visibleCount + HomeState.pageSize,
    );
  }

  void toggleViewMode() {
    final nextMode = state.viewMode == ModuleViewMode.list
        ? ModuleViewMode.grid
        : ModuleViewMode.list;
    state = state.copyWith(viewMode: nextMode);
  }

  void toggleFavorite(String moduleId) {
    final updated = [
      for (final m in state.modules)
        if (m.id == moduleId) m.copyWith(isFavorite: !m.isFavorite) else m,
    ];
    state = state.copyWith(modules: updated);
  }

  void completeModule(String moduleId) {
    var newlyCompleted = false;
    final updatedModules = [
      for (final m in state.modules)
        if (m.id == moduleId)
          () {
            if (!m.isDone) newlyCompleted = true;
            return m.copyWith(isDone: true);
          }()
        else
          m,
    ];

    if (!newlyCompleted) return;

    if (!state.todayCompleted) {
      final updatedDays = [
        for (final day in state.weeklyDays)
          if (day.isToday) day.copyWith(isActive: true) else day,
      ];
      state = state.copyWith(
        modules: updatedModules,
        weeklyDays: updatedDays,
        streakDays: state.streakDays + 1,
        todayCompleted: true,
      );
    } else {
      state = state.copyWith(modules: updatedModules);
    }
  }
}

final homeProvider = NotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);
