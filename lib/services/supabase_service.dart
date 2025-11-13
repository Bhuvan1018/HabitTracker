import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutterhabitmaster/core/config/supabase_config.dart';
import 'package:flutterhabitmaster/models/user_model.dart';
import 'package:flutterhabitmaster/models/habit_model.dart';
import 'package:flutterhabitmaster/models/habit_log_model.dart';
import 'package:flutterhabitmaster/models/category_model.dart';
import 'package:flutterhabitmaster/models/achievement_model.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  SupabaseClient get client => Supabase.instance.client;

  // ==================== USER OPERATIONS ====================

  Future<UserModel?> getCurrentUser() async {
    final user = client.auth.currentUser;
    if (user == null) return null;

    final response = await client
        .from(SupabaseConfig.usersTable)
        .select()
        .eq('id', user.id)
        .single();

    return UserModel.fromJson(response);
  }

  Future<UserModel> createUser(String userId, String email, {String? displayName}) async {
    final userData = {
      'id': userId,
      'email': email,
      'display_name': displayName,
      'created_at': DateTime.now().toIso8601String(),
    };

    final response = await client
        .from(SupabaseConfig.usersTable)
        .insert(userData)
        .select()
        .single();

    return UserModel.fromJson(response);
  }

  Future<void> updateUser(String userId, {String? displayName, String? avatarUrl}) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };

    if (displayName != null) updates['display_name'] = displayName;
    if (avatarUrl != null) updates['avatar_url'] = avatarUrl;

    await client
        .from(SupabaseConfig.usersTable)
        .update(updates)
        .eq('id', userId);
  }

  // ==================== HABIT OPERATIONS ====================

  Future<List<HabitModel>> getUserHabits(String userId) async {
    final response = await client
        .from(SupabaseConfig.habitsTable)
        .select()
        .eq('user_id', userId)
        .eq('is_active', true)
        .order('created_at', ascending: false);

    return (response as List).map((json) => HabitModel.fromJson(json)).toList();
  }

  Future<HabitModel> createHabit(HabitModel habit) async {
    final response = await client
        .from(SupabaseConfig.habitsTable)
        .insert(habit.toJson())
        .select()
        .single();

    return HabitModel.fromJson(response);
  }

  Future<void> updateHabit(String habitId, Map<String, dynamic> updates) async {
    updates['updated_at'] = DateTime.now().toIso8601String();
    
    await client
        .from(SupabaseConfig.habitsTable)
        .update(updates)
        .eq('id', habitId);
  }

  Future<void> deleteHabit(String habitId) async {
    await client
        .from(SupabaseConfig.habitsTable)
        .update({'is_active': false, 'updated_at': DateTime.now().toIso8601String()})
        .eq('id', habitId);
  }

  Future<void> updateHabitStreak(String habitId, int currentStreak, int longestStreak) async {
    await client
        .from(SupabaseConfig.habitsTable)
        .update({
          'current_streak': currentStreak,
          'longest_streak': longestStreak,
          'updated_at': DateTime.now().toIso8601String(),
        })
        .eq('id', habitId);
  }

  // ==================== HABIT LOG OPERATIONS ====================

  Future<HabitLogModel> logHabitCompletion(HabitLogModel log) async {
    final response = await client
        .from(SupabaseConfig.habitLogsTable)
        .insert(log.toJson())
        .select()
        .single();

    return HabitLogModel.fromJson(response);
  }

  Future<List<HabitLogModel>> getHabitLogs(String habitId, {DateTime? startDate, DateTime? endDate}) async {
    var query = client
        .from(SupabaseConfig.habitLogsTable)
        .select()
        .eq('habit_id', habitId);

    if (startDate != null) {
      query = query.gte('completed_at', startDate.toIso8601String());
    }
    if (endDate != null) {
      query = query.lte('completed_at', endDate.toIso8601String());
    }

    final response = await query.order('completed_at', ascending: false);

    return (response as List).map((json) => HabitLogModel.fromJson(json)).toList();
  }

  Future<void> deleteHabitLog(String logId) async {
    await client
        .from(SupabaseConfig.habitLogsTable)
        .delete()
        .eq('id', logId);
  }

  Future<int> getHabitCompletionCount(String habitId, DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final response = await client
        .from(SupabaseConfig.habitLogsTable)
        .select('id')
        .eq('habit_id', habitId)
        .gte('completed_at', startOfDay.toIso8601String())
        .lt('completed_at', endOfDay.toIso8601String());

    return (response as List).length;
  }

  // ==================== CATEGORY OPERATIONS ====================

  Future<List<CategoryModel>> getCategories() async {
    final response = await client
        .from(SupabaseConfig.categoriesTable)
        .select()
        .order('name', ascending: true);

    return (response as List).map((json) => CategoryModel.fromJson(json)).toList();
  }

  Future<CategoryModel> createCategory(CategoryModel category) async {
    final response = await client
        .from(SupabaseConfig.categoriesTable)
        .insert(category.toJson())
        .select()
        .single();

    return CategoryModel.fromJson(response);
  }

  // ==================== ACHIEVEMENT OPERATIONS ====================

  Future<List<AchievementModel>> getAllAchievements() async {
    final response = await client
        .from(SupabaseConfig.achievementsTable)
        .select()
        .order('threshold', ascending: true);

    return (response as List).map((json) => AchievementModel.fromJson(json)).toList();
  }

  Future<List<UserAchievementModel>> getUserAchievements(String userId) async {
    final response = await client
        .from(SupabaseConfig.userAchievementsTable)
        .select('*, achievement:achievements(*)')
        .eq('user_id', userId)
        .order('unlocked_at', ascending: false);

    return (response as List).map((json) => UserAchievementModel.fromJson(json)).toList();
  }

  Future<UserAchievementModel> unlockAchievement(String userId, String achievementId) async {
    final userAchievement = {
      'user_id': userId,
      'achievement_id': achievementId,
      'unlocked_at': DateTime.now().toIso8601String(),
    };

    final response = await client
        .from(SupabaseConfig.userAchievementsTable)
        .insert(userAchievement)
        .select()
        .single();

    return UserAchievementModel.fromJson(response);
  }

  // ==================== STATISTICS ====================

  Future<Map<String, dynamic>> getUserStats(String userId) async {
    // Get total habits
    final habitsResponse = await client
        .from(SupabaseConfig.habitsTable)
        .select('id')
        .eq('user_id', userId)
        .eq('is_active', true);
    
    final totalHabits = (habitsResponse as List).length;

    // Get total completions
    final logsResponse = await client
        .from(SupabaseConfig.habitLogsTable)
        .select('id')
        .eq('user_id', userId);
    
    final totalCompletions = (logsResponse as List).length;

    // Get current streaks (sum of all habit streaks)
    final streaksResponse = await client
        .from(SupabaseConfig.habitsTable)
        .select('current_streak, longest_streak')
        .eq('user_id', userId)
        .eq('is_active', true);

    int totalCurrentStreak = 0;
    int maxLongestStreak = 0;
    
    for (var habit in streaksResponse as List) {
      totalCurrentStreak += (habit['current_streak'] as int? ?? 0);
      final longestStreak = habit['longest_streak'] as int? ?? 0;
      if (longestStreak > maxLongestStreak) {
        maxLongestStreak = longestStreak;
      }
    }

    return {
      'total_habits': totalHabits,
      'total_completions': totalCompletions,
      'total_current_streak': totalCurrentStreak,
      'max_longest_streak': maxLongestStreak,
    };
  }

  // ==================== MOTIVATIONAL QUOTES ====================

  Future<Map<String, dynamic>> getRandomQuote() async {
    final response = await client
        .from(SupabaseConfig.quotesTable)
        .select()
        .limit(1);

    if (response.isEmpty) {
      return {
        'quote': 'Keep building great habits!',
        'author': 'Habit Master',
      };
    }

    return response.first;
  }
}
