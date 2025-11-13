# ⚡ Quick Start Guide

## 🚀 Get Running in 5 Minutes

### 1️⃣ Setup Supabase (2 min)

```
1. Go to https://supabase.com → Create Project
2. Copy Project URL and anon key from Settings > API
3. Update .env file in project root with your credentials
   (See QUICK_ENV_SETUP.md for details)
4. Open SQL Editor in Supabase
5. Copy and run all content from SUPABASE_SETUP.sql
```

### 2️⃣ Install & Run (3 min)

```bash
flutter pub get
flutter run
```

**That's it! Your app should now be running!** 🎉

---

## 🎯 Most Common Operations

### Theme Switching
```dart
// Already added to dashboard app bar - just click the button!
```

### Create a Habit
```dart
final supabase = SupabaseService();
final habit = HabitModel(
  id: Uuid().v4(),
  userId: supabase.client.auth.currentUser!.id,
  title: 'Exercise',
  categoryId: 'category_id_here',
  frequency: 'daily',
  createdAt: DateTime.now(),
);
await supabase.createHabit(habit);
```

### Log Completion
```dart
final log = HabitLogModel(
  id: Uuid().v4(),
  habitId: habitId,
  userId: userId,
  completedAt: DateTime.now(),
  createdAt: DateTime.now(),
);
await supabase.logHabitCompletion(log);
```

### Get User's Habits
```dart
final habits = await supabase.getUserHabits(userId);
```

### Get Statistics
```dart
final stats = await supabase.getUserStats(userId);
// Returns: total_habits, total_completions, streaks
```

---

## 📁 Key Files You'll Use

| File | What It Does |
|------|-------------|
| `lib/services/supabase_service.dart` | All database operations |
| `lib/models/*.dart` | Data structures |
| `lib/stores/theme_store.dart` | Theme management |
| `lib/widgets/animated_button.dart` | Button animations |
| `lib/core/routing/page_transitions.dart` | Page animations |

---

## 🐛 Quick Fixes

### Error: "Invalid API key"
→ Update credentials in `lib/core/config/supabase_config.dart`

### Error: "Table does not exist"
→ Run `SUPABASE_SETUP.sql` in Supabase SQL Editor

### IDE shows errors
→ Press `Ctrl+Shift+P` → "Dart: Restart Analysis Server"

---

## 📚 Full Guides Available

- `SETUP_COMPLETE.md` - Complete overview
- `SUPABASE_COMPLETE_GUIDE.md` - Detailed Supabase setup
- `DATABASE_QUERIES_REFERENCE.md` - All query examples
- `ANIMATIONS_AND_THEME_GUIDE.md` - Animation usage

---

**Ready to build amazing habits! 💪**
