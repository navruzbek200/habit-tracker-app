import '../entities/habit.dart';
import '../repositories/habit_repository.dart';

class ToggleHabit {
  final HabitRepository repository;
  ToggleHabit(this.repository);

  Future<Habit> call(Habit habit, DateTime date) async {
    final key = _dateKey(date);
    final dates = List<String>.from(habit.completedDates);
    if (dates.contains(key)) {
      dates.remove(key);
    } else {
      dates.add(key);
    }
    final updated = habit.copyWith(completedDates: dates);
    await repository.updateHabit(updated);
    return updated;
  }

  static String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}
