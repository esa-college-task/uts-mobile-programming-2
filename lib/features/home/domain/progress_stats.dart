class DayStreakEntry {
  const DayStreakEntry({
    required this.shortInitial,
    required this.dayLabel,
    required this.isActive,
    this.isToday = false,
  });

  final String shortInitial;
  final String dayLabel;
  final bool isActive;
  final bool isToday;

  DayStreakEntry copyWith({bool? isActive}) {
    return DayStreakEntry(
      shortInitial: shortInitial,
      dayLabel: dayLabel,
      isActive: isActive ?? this.isActive,
      isToday: isToday,
    );
  }
}

class StudyStats {
  const StudyStats({
    required this.streakDays,
    required this.todayCompleted,
    required this.completedCount,
    required this.totalCount,
    required this.twkDone,
    required this.twkTotal,
    required this.tiuDone,
    required this.tiuTotal,
    required this.tkpDone,
    required this.tkpTotal,
  });

  final int streakDays;
  final bool todayCompleted;
  final int completedCount;
  final int totalCount;
  final int twkDone;
  final int twkTotal;
  final int tiuDone;
  final int tiuTotal;
  final int tkpDone;
  final int tkpTotal;

  double get progressRatio => totalCount == 0 ? 0 : completedCount / totalCount;

  int get progressPercent => (progressRatio * 100).round();
}
