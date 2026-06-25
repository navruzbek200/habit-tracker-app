import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit_model.dart';

abstract class HabitLocalDatasource {
  Future<List<HabitModel>> getHabits();
  Future<void> saveHabits(List<HabitModel> habits);
}

class HabitLocalDatasourceImpl implements HabitLocalDatasource {
  static const _key = 'habits';

  final SharedPreferences prefs;
  HabitLocalDatasourceImpl(this.prefs);

  @override
  Future<List<HabitModel>> getHabits() async {
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => HabitModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> saveHabits(List<HabitModel> habits) async {
    final encoded = jsonEncode(habits.map((h) => h.toJson()).toList());
    await prefs.setString(_key, encoded);
  }
}
