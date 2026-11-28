import 'package:uts_mobile_programming_2/features/home/data/dummy_modules.dart';
import 'package:uts_mobile_programming_2/features/home/domain/home_repository.dart';
import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/domain/progress_stats.dart';

class DummyHomeRepository implements HomeRepository {
  const DummyHomeRepository();

  @override
  Future<List<StudyModule>> loadModules() async {
    await Future<void>.delayed(const Duration(seconds: 3));
    return List<StudyModule>.from(dummyStudyModules);
  }

  @override
  List<DayStreakEntry> initialWeeklyStreak() {
    return const [
      DayStreakEntry(shortInitial: 'S', dayLabel: 'Sen', isActive: true),
      DayStreakEntry(shortInitial: 'S', dayLabel: 'Sel', isActive: true),
      DayStreakEntry(shortInitial: 'R', dayLabel: 'Rab', isActive: true),
      DayStreakEntry(shortInitial: 'K', dayLabel: 'Kam', isActive: true),
      DayStreakEntry(shortInitial: 'J', dayLabel: 'Jum', isActive: true),
      DayStreakEntry(
        shortInitial: 'S',
        dayLabel: 'Sab',
        isActive: false,
        isToday: true,
      ),
      DayStreakEntry(shortInitial: 'M', dayLabel: 'Min', isActive: false),
    ];
  }
}
