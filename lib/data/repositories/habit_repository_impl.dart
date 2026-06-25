import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';
import '../datasources/habit_local_datasource.dart';
import '../models/habit_model.dart';

class HabitRepositoryImpl implements HabitRepository {
  final HabitLocalDatasource datasource;
  HabitRepositoryImpl(this.datasource);

  @override
  Future<List<Habit>> getHabits() => datasource.getHabits();

  @override
  Future<void> addHabit(Habit habit) async {
    final habits = await datasource.getHabits();
    habits.add(HabitModel.fromEntity(habit));
    await datasource.saveHabits(habits);
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    final habits = await datasource.getHabits();
    final idx = habits.indexWhere((h) => h.id == habit.id);
    if (idx != -1) habits[idx] = HabitModel.fromEntity(habit);
    await datasource.saveHabits(habits);
  }

  @override
  Future<void> deleteHabit(String id) async {
    final habits = await datasource.getHabits();
    habits.removeWhere((h) => h.id == id);
    await datasource.saveHabits(habits);
  }
}
