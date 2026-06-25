import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/habit.dart';
import '../../domain/usecases/add_habit.dart';
import '../../domain/usecases/delete_habit.dart';
import '../../domain/usecases/get_habits.dart';
import '../../domain/usecases/toggle_habit.dart';

class HabitProvider extends ChangeNotifier {
  final GetHabits _getHabits;
  final AddHabit _addHabit;
  final DeleteHabit _deleteHabit;
  final ToggleHabit _toggleHabit;

  HabitProvider({
    required GetHabits getHabits,
    required AddHabit addHabit,
    required DeleteHabit deleteHabit,
    required ToggleHabit toggleHabit,
  })  : _getHabits = getHabits,
        _addHabit = addHabit,
        _deleteHabit = deleteHabit,
        _toggleHabit = toggleHabit;

  List<Habit> _habits = [];
  bool _isLoading = false;
  String? _error;

  List<Habit> get habits => _habits;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get totalHabits => _habits.length;
  int get completedToday => _habits.where((h) => h.isCompletedToday).length;

  double get todayCompletionRate =>
      totalHabits == 0 ? 0 : completedToday / totalHabits;

  Future<void> loadHabits() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _habits = await _getHabits();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addHabit(String name, String description) async {
    final habit = Habit(
      id: const Uuid().v4(),
      name: name,
      description: description,
      createdAt: DateTime.now(),
    );
    await _addHabit(habit);
    _habits.add(habit);
    notifyListeners();
  }

  Future<void> toggleHabit(Habit habit) async {
    final updated = await _toggleHabit(habit, DateTime.now());
    final idx = _habits.indexWhere((h) => h.id == habit.id);
    if (idx != -1) _habits[idx] = updated;
    notifyListeners();
  }

  Future<void> deleteHabit(String id) async {
    await _deleteHabit(id);
    _habits.removeWhere((h) => h.id == id);
    notifyListeners();
  }
}
