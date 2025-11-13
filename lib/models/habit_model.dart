class HabitModel {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final String categoryId;
  final String frequency; // daily, weekly, custom
  final int targetCount; // How many times per frequency period
  final String? iconName;
  final String? color;
  final List<int>? customDays; // For weekly habits: [1,2,3,4,5,6,7]
  final DateTime? reminderTime;
  final bool isActive;
  final int currentStreak;
  final int longestStreak;
  final DateTime createdAt;
  final DateTime? updatedAt;

  HabitModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.categoryId,
    this.frequency = 'daily',
    this.targetCount = 1,
    this.iconName,
    this.color,
    this.customDays,
    this.reminderTime,
    this.isActive = true,
    this.currentStreak = 0,
    this.longestStreak = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      categoryId: json['category_id'] as String,
      frequency: json['frequency'] as String? ?? 'daily',
      targetCount: json['target_count'] as int? ?? 1,
      iconName: json['icon_name'] as String?,
      color: json['color'] as String?,
      customDays: json['custom_days'] != null
          ? List<int>.from(json['custom_days'] as List)
          : null,
      reminderTime: json['reminder_time'] != null
          ? DateTime.parse(json['reminder_time'] as String)
          : null,
      isActive: json['is_active'] as bool? ?? true,
      currentStreak: json['current_streak'] as int? ?? 0,
      longestStreak: json['longest_streak'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'category_id': categoryId,
      'frequency': frequency,
      'target_count': targetCount,
      'icon_name': iconName,
      'color': color,
      'custom_days': customDays,
      'reminder_time': reminderTime?.toIso8601String(),
      'is_active': isActive,
      'current_streak': currentStreak,
      'longest_streak': longestStreak,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  HabitModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? categoryId,
    String? frequency,
    int? targetCount,
    String? iconName,
    String? color,
    List<int>? customDays,
    DateTime? reminderTime,
    bool? isActive,
    int? currentStreak,
    int? longestStreak,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HabitModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      frequency: frequency ?? this.frequency,
      targetCount: targetCount ?? this.targetCount,
      iconName: iconName ?? this.iconName,
      color: color ?? this.color,
      customDays: customDays ?? this.customDays,
      reminderTime: reminderTime ?? this.reminderTime,
      isActive: isActive ?? this.isActive,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
