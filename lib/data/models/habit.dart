enum HabitFrequency { daily, weekly }

enum HabitPriority { low, medium, high }

class Habit {
  final String id;
  final String name;
  final String? description;
  final HabitFrequency frequency;
  final TimeOfDay? targetTime;
  final String? categoryId;
  final HabitPriority priority;

  Habit({
    required this.id,
    required this.name,
    this.description,
    required this.frequency,
    this.targetTime,
    this.categoryId,
    this.priority = HabitPriority.medium,
  });
}

class TimeOfDay {
  final int hour;
  final int minute;
  const TimeOfDay({required this.hour, required this.minute});
}
