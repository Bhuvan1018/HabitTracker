class AchievementModel {
  final String id;
  final String name;
  final String description;
  final String type; // streak, total_habits, consistency
  final int threshold; // Value needed to unlock
  final String? iconName;
  final String? badgeUrl;
  final DateTime createdAt;

  AchievementModel({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.threshold,
    this.iconName,
    this.badgeUrl,
    required this.createdAt,
  });

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      type: json['type'] as String,
      threshold: json['threshold'] as int,
      iconName: json['icon_name'] as String?,
      badgeUrl: json['badge_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type,
      'threshold': threshold,
      'icon_name': iconName,
      'badge_url': badgeUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

class UserAchievementModel {
  final String id;
  final String userId;
  final String achievementId;
  final DateTime unlockedAt;
  final AchievementModel? achievement;

  UserAchievementModel({
    required this.id,
    required this.userId,
    required this.achievementId,
    required this.unlockedAt,
    this.achievement,
  });

  factory UserAchievementModel.fromJson(Map<String, dynamic> json) {
    return UserAchievementModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      achievementId: json['achievement_id'] as String,
      unlockedAt: DateTime.parse(json['unlocked_at'] as String),
      achievement: json['achievement'] != null
          ? AchievementModel.fromJson(json['achievement'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'achievement_id': achievementId,
      'unlocked_at': unlockedAt.toIso8601String(),
    };
  }
}
