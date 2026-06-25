import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';
import '../../domain/entities/habit.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistika'),
        centerTitle: true,
      ),
      body: Consumer<HabitProvider>(
        builder: (_, provider, child) {
          final habits = provider.habits;
          if (habits.isEmpty) {
            return const Center(child: Text('Hali ma\'lumot yo\'q'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _OverallStatsCard(provider: provider),
              const SizedBox(height: 16),
              const Text(
                'Har bir odat statistikasi',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ...habits.map((h) => _HabitStatCard(habit: h)),
            ],
          );
        },
      ),
    );
  }
}

class _OverallStatsCard extends StatelessWidget {
  final HabitProvider provider;
  const _OverallStatsCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Umumiy ko\'rsatkichlar',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    )),
            const Divider(height: 20),
            _StatRow(
              icon: Icons.list_alt,
              label: 'Jami odatlar',
              value: '${provider.totalHabits}',
            ),
            _StatRow(
              icon: Icons.today,
              label: 'Bugun bajarildi',
              value: '${provider.completedToday}',
            ),
            _StatRow(
              icon: Icons.percent,
              label: 'Bugungi foiz',
              value: '${(provider.todayCompletionRate * 100).toStringAsFixed(0)}%',
            ),
          ],
        ),
      ),
    );
  }
}

class _HabitStatCard extends StatelessWidget {
  final Habit habit;
  const _HabitStatCard({required this.habit});

  @override
  Widget build(BuildContext context) {
    final rate7 = habit.completionRate(7);
    final rate30 = habit.completionRate(30);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(habit.name,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15)),
            if (habit.description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2, bottom: 6),
                child: Text(habit.description,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                _MiniStat(
                    icon: Icons.local_fire_department,
                    color: Colors.orange,
                    label: 'Streak',
                    value: '${habit.currentStreak} kun'),
                const SizedBox(width: 12),
                _MiniStat(
                    icon: Icons.check_circle_outline,
                    color: Colors.green,
                    label: 'Jami',
                    value: '${habit.totalCompleted} marta'),
              ],
            ),
            const SizedBox(height: 10),
            _ProgressRow(label: '7 kun', value: rate7),
            const SizedBox(height: 6),
            _ProgressRow(label: '30 kun', value: rate30),
          ],
        ),
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final double value;
  const _ProgressRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(label,
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(value * 100).toStringAsFixed(0)}%',
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _MiniStat({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 10, color: Colors.grey)),
            Text(value,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(label)),
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
