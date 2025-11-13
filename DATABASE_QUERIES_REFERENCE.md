# 🗃️ Database Queries Quick Reference

## All Available Database Operations

### 👤 USER OPERATIONS

#### Get Current User
```dart
final user = await SupabaseService().getCurrentUser();
```

#### Create User
```dart
await SupabaseService().createUser(
  userId,
  email,
  displayName: 'John Doe',
);
```

#### Update User Profile
```dart
await SupabaseService().updateUser(
  userId,
  displayName: 'New Name',
  avatarUrl: 'https://example.com/avatar.jpg',
);
```

---

### 📝 HABIT OPERATIONS

#### Get All User Habits
```dart
final habits = await SupabaseService().getUserHabits(userId);
```

#### Create New Habit
```dart
final habit = HabitModel(
  id: Uuid().v4(),
  userId: userId,
  title: 'Morning Run',
  description: 'Run for 30 minutes',
  categoryId: categoryId,
  frequency: 'daily',
  targetCount: 1,
  iconName: 'directions_run',
  color: '#FF9800',
  createdAt: DateTime.now(),
);

final created = await SupabaseService().createHabit(habit);
```

#### Update Habit
```dart
await SupabaseService().updateHabit(
  habitId,
  {
    'title': 'Updated Title',
    'description': 'Updated description',
    'target_count': 2,
  },
);
```

#### Update Habit Streak
```dart
await SupabaseService().updateHabitStreak(
  habitId,
  currentStreak: 7,
  longestStreak: 15,
);
```

#### Delete Habit (Soft Delete)
```dart
await SupabaseService().deleteHabit(habitId);
```

---

### ✅ HABIT LOG OPERATIONS

#### Log Habit Completion
```dart
final log = HabitLogModel(
  id: Uuid().v4(),
  habitId: habitId,
  userId: userId,
  completedAt: DateTime.now(),
  notes: 'Felt great today!',
  mood: 5, // 1-5 scale
  createdAt: DateTime.now(),
);

await SupabaseService().logHabitCompletion(log);
```

#### Get Habit Logs (All)
```dart
final logs = await SupabaseService().getHabitLogs(habitId);
```

#### Get Habit Logs (Date Range)
```dart
final logs = await SupabaseService().getHabitLogs(
  habitId,
  startDate: DateTime(2024, 1, 1),
  endDate: DateTime(2024, 12, 31),
);
```

#### Get Completion Count for Today
```dart
final count = await SupabaseService().getHabitCompletionCount(
  habitId,
  DateTime.now(),
);
```

#### Delete Habit Log
```dart
await SupabaseService().deleteHabitLog(logId);
```

---

### 📂 CATEGORY OPERATIONS

#### Get All Categories
```dart
final categories = await SupabaseService().getCategories();
```

#### Create Custom Category
```dart
final category = CategoryModel(
  id: Uuid().v4(),
  name: 'My Custom Category',
  iconName: 'star',
  color: '#FF5722',
  createdAt: DateTime.now(),
);

await SupabaseService().createCategory(category);
```

---

### 🏆 ACHIEVEMENT OPERATIONS

#### Get All Achievements
```dart
final achievements = await SupabaseService().getAllAchievements();
```

#### Get User's Unlocked Achievements
```dart
final userAchievements = await SupabaseService().getUserAchievements(userId);
```

#### Unlock Achievement
```dart
await SupabaseService().unlockAchievement(
  userId,
  achievementId,
);
```

---

### 📊 STATISTICS

#### Get User Statistics
```dart
final stats = await SupabaseService().getUserStats(userId);

print('Total habits: ${stats['total_habits']}');
print('Total completions: ${stats['total_completions']}');
print('Total current streak: ${stats['total_current_streak']}');
print('Max longest streak: ${stats['max_longest_streak']}');
```

---

### 💬 MOTIVATIONAL QUOTES

#### Get Random Quote
```dart
final quote = await SupabaseService().getRandomQuote();

print('${quote['quote']}');
print('- ${quote['author']}');
```

---

## 🔍 Advanced SQL Queries (Run in Supabase SQL Editor)

### Get Weekly Habit Completion Heatmap
```sql
SELECT 
  DATE(completed_at) as date,
  habit_id,
  COUNT(*) as completions
FROM habit_logs
WHERE user_id = 'USER_ID'
  AND completed_at >= CURRENT_DATE - INTERVAL '7 days'
GROUP BY DATE(completed_at), habit_id
ORDER BY date DESC;
```

### Get Monthly Statistics
```sql
SELECT 
  DATE_TRUNC('month', completed_at) as month,
  COUNT(*) as total_completions,
  COUNT(DISTINCT habit_id) as unique_habits,
  COUNT(DISTINCT DATE(completed_at)) as active_days
FROM habit_logs
WHERE user_id = 'USER_ID'
  AND completed_at >= DATE_TRUNC('month', CURRENT_DATE) - INTERVAL '3 months'
GROUP BY month
ORDER BY month DESC;
```

### Get Habit Completion Rate
```sql
SELECT 
  h.title,
  h.frequency,
  h.target_count,
  COUNT(hl.id) as actual_completions,
  (COUNT(hl.id)::float / h.target_count) * 100 as completion_rate
FROM habits h
LEFT JOIN habit_logs hl ON h.id = hl.habit_id
  AND hl.completed_at >= CURRENT_DATE - INTERVAL '7 days'
WHERE h.user_id = 'USER_ID' 
  AND h.is_active = true
GROUP BY h.id, h.title, h.frequency, h.target_count
ORDER BY completion_rate DESC;
```

### Find Longest Active Streak
```sql
SELECT 
  h.title,
  h.current_streak,
  h.longest_streak,
  MAX(hl.completed_at) as last_completion
FROM habits h
LEFT JOIN habit_logs hl ON h.id = hl.habit_id
WHERE h.user_id = 'USER_ID' 
  AND h.is_active = true
GROUP BY h.id, h.title, h.current_streak, h.longest_streak
ORDER BY h.current_streak DESC
LIMIT 1;
```

### Get Mood Trends
```sql
SELECT 
  DATE(completed_at) as date,
  AVG(mood) as average_mood,
  COUNT(*) as completions
FROM habit_logs
WHERE user_id = 'USER_ID'
  AND mood IS NOT NULL
  AND completed_at >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY DATE(completed_at)
ORDER BY date DESC;
```

### Best Time of Day for Completions
```sql
SELECT 
  EXTRACT(HOUR FROM completed_at) as hour,
  COUNT(*) as completions
FROM habit_logs
WHERE user_id = 'USER_ID'
GROUP BY hour
ORDER BY completions DESC
LIMIT 5;
```

### Category Performance
```sql
SELECT 
  c.name as category,
  COUNT(DISTINCT h.id) as total_habits,
  COUNT(hl.id) as total_completions,
  AVG(h.current_streak) as avg_streak
FROM categories c
JOIN habits h ON c.id = h.category_id
LEFT JOIN habit_logs hl ON h.id = hl.habit_id
WHERE h.user_id = 'USER_ID' 
  AND h.is_active = true
GROUP BY c.id, c.name
ORDER BY total_completions DESC;
```

### Check Achievement Progress
```sql
-- Check streak achievements
SELECT 
  a.name,
  a.threshold as required,
  MAX(h.current_streak) as current_progress,
  CASE 
    WHEN MAX(h.current_streak) >= a.threshold THEN 'Unlocked'
    ELSE 'Locked'
  END as status
FROM achievements a
CROSS JOIN habits h
WHERE a.type = 'streak'
  AND h.user_id = 'USER_ID'
  AND h.is_active = true
GROUP BY a.id, a.name, a.threshold
ORDER BY a.threshold;

-- Check completion achievements
SELECT 
  a.name,
  a.threshold as required,
  COUNT(hl.id) as current_progress,
  CASE 
    WHEN COUNT(hl.id) >= a.threshold THEN 'Unlocked'
    ELSE 'Locked'
  END as status
FROM achievements a
CROSS JOIN habit_logs hl
WHERE a.type = 'completion'
  AND hl.user_id = 'USER_ID'
GROUP BY a.id, a.name, a.threshold
ORDER BY a.threshold;
```

---

## 🔄 Real-time Subscriptions (For Future Implementation)

```dart
// Subscribe to habit changes
final subscription = SupabaseService().client
  .from('habits')
  .stream(primaryKey: ['id'])
  .eq('user_id', userId)
  .listen((List<Map<String, dynamic>> data) {
    // Handle real-time updates
    final habits = data.map((json) => HabitModel.fromJson(json)).toList();
    // Update your UI
  });

// Remember to cancel subscription
subscription.cancel();
```

---

## 💡 Tips

1. **Always use the current user's ID** from `Supabase.instance.client.auth.currentUser`
2. **Use UUID v4** for generating IDs: `Uuid().v4()`
3. **Handle errors** with try-catch blocks
4. **Use transactions** for operations that need to be atomic
5. **Add indexes** in Supabase for frequently queried columns
6. **Monitor query performance** in Supabase Dashboard > Logs

---

## 🎯 Common Patterns

### Pattern: Check and Update Streak
```dart
Future<void> updateStreakOnCompletion(String habitId, String userId) async {
  final supabase = SupabaseService();
  
  // Get today's logs
  final today = DateTime.now();
  final count = await supabase.getHabitCompletionCount(habitId, today);
  
  // Get yesterday's logs
  final yesterday = today.subtract(Duration(days: 1));
  final yesterdayCount = await supabase.getHabitCompletionCount(habitId, yesterday);
  
  // Calculate new streak
  int newStreak = yesterdayCount > 0 ? currentStreak + 1 : 1;
  int newLongest = max(newStreak, longestStreak);
  
  // Update in database
  await supabase.updateHabitStreak(habitId, newStreak, newLongest);
}
```

### Pattern: Bulk Insert Logs
```dart
Future<void> logMultipleCompletions(List<HabitLogModel> logs) async {
  final client = SupabaseService().client;
  
  final logsJson = logs.map((log) => log.toJson()).toList();
  
  await client.from('habit_logs').insert(logsJson);
}
```

---

**Need more examples?** Check `lib/services/supabase_service.dart` for all available methods!
