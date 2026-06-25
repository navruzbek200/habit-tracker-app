import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/datasources/habit_local_datasource.dart';
import 'data/repositories/habit_repository_impl.dart';
import 'domain/usecases/add_habit.dart';
import 'domain/usecases/delete_habit.dart';
import 'domain/usecases/get_habits.dart';
import 'domain/usecases/toggle_habit.dart';
import 'presentation/providers/habit_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  final datasource = HabitLocalDatasourceImpl(prefs);
  final repository = HabitRepositoryImpl(datasource);

  runApp(
    ChangeNotifierProvider(
      create: (_) => HabitProvider(
        getHabits: GetHabits(repository),
        addHabit: AddHabit(repository),
        deleteHabit: DeleteHabit(repository),
        toggleHabit: ToggleHabit(repository),
      ),
      child: const HabitTrackerApp(),
    ),
  );
}

class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Odatlarni kuzatish',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: const CardThemeData(elevation: 2),
      ),
      home: const HomeScreen(),
    );
  }
}
