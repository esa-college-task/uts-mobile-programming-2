import 'package:uts_mobile_programming_2/features/home/domain/module_model.dart';
import 'package:uts_mobile_programming_2/features/home/domain/progress_stats.dart';

abstract interface class HomeRepository {
  Future<List<StudyModule>> loadModules();

  List<DayStreakEntry> initialWeeklyStreak();
}
