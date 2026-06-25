class Habit {
  final String id;
  final String name;
  final String description;
  final DateTime createdAt;
  final List<String> completedDates;

  const Habit({
    required this.id,
    required this.name,
    this.description = '',
    required this.createdAt,
    this.completedDates = const [],
  });

  bool isCompletedOn(DateTime date) {
    final key = _dateKey(date);
    return completedDates.contains(key);
  }

  bool get isCompletedToday => isCompletedOn(DateTime.now());

  int get currentStreak {
    int streak = 0;
    DateTime day = DateTime.now();
    while (completedDates.contains(_dateKey(day))) {
      streak++;
      day = day.subtract(const Duration(days: 1));
    }
    return streak;
  }

  int get totalCompleted => completedDates.length;

  double completionRate(int days) {
    if (days == 0) return 0;
    int count = 0;
    final today = DateTime.now();
    for (int i = 0; i < days; i++) {
      final day = today.subtract(Duration(days: i));
      if (completedDates.contains(_dateKey(day))) count++;
    }
    return count / days;
  }

  static String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  Habit copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? createdAt,
    List<String>? completedDates,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      completedDates: completedDates ?? this.completedDates,
    );
  }
}
