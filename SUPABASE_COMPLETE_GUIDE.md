# 📊 Complete Supabase Database Setup Guide

## 🚀 Step-by-Step Setup

### Step 1: Create Supabase Project

1. Go to [https://supabase.com](https://supabase.com)
2. Sign up or log in
3. Click **"New Project"**
4. Fill in:
   - **Project name**: `habit-master` (or your choice)
   - **Database Password**: Choose a strong password (save it!)
   - **Region**: Choose closest to your users
5. Click **"Create new project"** and wait for setup (~2 minutes)

### Step 2: Get Your Credentials

1. Once created, go to **Settings** (⚙️) > **API**
2. Copy these two values:
   - **Project URL** (looks like: `https://xxxxxxxxxxxxx.supabase.co`)
   - **anon public** key (under Project API keys)

### Step 3: Update Flutter App Configuration

Open `lib/core/config/supabase_config.dart` and replace:

```dart
static const String supabaseUrl = 'YOUR_SUPABASE_URL_HERE';
static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY_HERE';
```

With your actual credentials:

```dart
static const String supabaseUrl = 'https://xxxxxxxxxxxxx.supabase.co';
static const String supabaseAnonKey = 'eyJhbGci...your_actual_key';
```

### Step 4: Create Database Tables

1. In Supabase Dashboard, go to **SQL Editor** (</> icon on left sidebar)
2. Click **"+ New Query"**
3. Open the `SUPABASE_SETUP.sql` file in your project
4. Copy ALL the SQL content
5. Paste it into the Supabase SQL Editor
6. Click **"Run"** (or press Ctrl/Cmd + Enter)

✅ You should see: **"Success. No rows returned"**

This creates:
- ✅ 7 tables (users, habits, habit_logs, categories, achievements, etc.)
- ✅ Row Level Security policies
- ✅ Sample data (categories, achievements, quotes)
- ✅ Indexes for performance
- ✅ Triggers for auto-updating timestamps

### Step 5: Verify Tables Created

1. Go to **Table Editor** in Supabase Dashboard
2. You should see these tables:
   - `users`
   - `categories` (with 9 default categories)
   - `habits`
   - `habit_logs`
   - `achievements` (with 10 default achievements)
   - `user_achievements`
   - `motivational_quotes` (with 15 quotes)

### Step 6: Install Dependencies

Run in your terminal:

```bash
cd c:\Users\Admin\AndroidStudioProjects\flutterhabitmaster
flutter pub get
```

### Step 7: Test Connection

Run your app:

```bash
flutter run
```

If everything is configured correctly, the app will start without errors.

---

## 📋 Database Schema Overview

### **users** table
Stores user profile information
- `id` - UUID (Primary Key)
- `email` - User email
- `display_name` - Display name
- `avatar_url` - Profile picture URL
- `created_at`, `updated_at` - Timestamps

### **categories** table
Habit categories (Health, Fitness, Learning, etc.)
- `id` - UUID (Primary Key)
- `name` - Category name
- `icon_name` - Material icon name
- `color` - Hex color code
- `created_at` - Timestamp

### **habits** table
User's habits
- `id` - UUID (Primary Key)
- `user_id` - References users
- `title` - Habit name
- `description` - Optional description
- `category_id` - References categories
- `frequency` - daily/weekly/custom
- `target_count` - Times to complete per period
- `custom_days` - Array of days [1-7]
- `reminder_time` - Optional reminder
- `is_active` - Soft delete flag
- `current_streak`, `longest_streak` - Streak tracking
- `created_at`, `updated_at` - Timestamps

### **habit_logs** table
Habit completion records
- `id` - UUID (Primary Key)
- `habit_id` - References habits
- `user_id` - References users
- `completed_at` - When completed
- `notes` - Optional notes
- `mood` - 1-5 mood rating
- `created_at` - Timestamp

### **achievements** table
Available achievements
- `id` - UUID (Primary Key)
- `name` - Achievement name
- `description` - Description
- `type` - streak/total_habits/consistency/completion
- `threshold` - Required value to unlock
- `icon_name` - Material icon
- `badge_url` - Optional badge image
- `created_at` - Timestamp

### **user_achievements** table
User's unlocked achievements
- `id` - UUID (Primary Key)
- `user_id` - References users
- `achievement_id` - References achievements
- `unlocked_at` - When unlocked

### **motivational_quotes** table
Inspirational quotes
- `id` - UUID (Primary Key)
- `quote` - Quote text
- `author` - Quote author
- `created_at` - Timestamp

---

## 🔐 Security: Row Level Security (RLS)

All tables have RLS enabled, which means:
- ✅ Users can only access their own data
- ✅ Public data (categories, achievements, quotes) readable by all
- ✅ Database-level security (not just app-level)

---

## 🔌 Using the Database Service

### Example: Create a Habit

```dart
import 'package:flutterhabitmaster/services/supabase_service.dart';
import 'package:flutterhabitmaster/models/habit_model.dart';
import 'package:uuid/uuid.dart';

final supabase = SupabaseService();
final userId = supabase.client.auth.currentUser!.id;

final newHabit = HabitModel(
  id: const Uuid().v4(),
  userId: userId,
  title: 'Morning Exercise',
  description: 'Exercise for 30 minutes',
  categoryId: 'fitness_category_id',
  frequency: 'daily',
  targetCount: 1,
  createdAt: DateTime.now(),
);

final createdHabit = await supabase.createHabit(newHabit);
```

### Example: Get User's Habits

```dart
final habits = await supabase.getUserHabits(userId);
for (var habit in habits) {
  print('${habit.title} - Streak: ${habit.currentStreak}');
}
```

### Example: Log Habit Completion

```dart
import 'package:flutterhabitmaster/models/habit_log_model.dart';

final log = HabitLogModel(
  id: const Uuid().v4(),
  habitId: habit.id,
  userId: userId,
  completedAt: DateTime.now(),
  mood: 4, // 1-5 scale
  createdAt: DateTime.now(),
);

await supabase.logHabitCompletion(log);
```

### Example: Get Statistics

```dart
final stats = await supabase.getUserStats(userId);
print('Total habits: ${stats['total_habits']}');
print('Total completions: ${stats['total_completions']}');
print('Max streak: ${stats['max_longest_streak']}');
```

### Example: Get Random Motivational Quote

```dart
final quote = await supabase.getRandomQuote();
print('${quote['quote']} - ${quote['author']}');
```

---

## 📊 Common Queries You Might Need

### Get Today's Completed Habits

```sql
SELECT h.*, COUNT(hl.id) as completions_today
FROM habits h
LEFT JOIN habit_logs hl ON h.id = hl.habit_id 
  AND DATE(hl.completed_at) = CURRENT_DATE
WHERE h.user_id = 'USER_ID' 
  AND h.is_active = true
GROUP BY h.id;
```

### Get Habits by Category

```sql
SELECT h.*, c.name as category_name
FROM habits h
JOIN categories c ON h.category_id = c.id
WHERE h.user_id = 'USER_ID' 
  AND h.is_active = true
ORDER BY c.name, h.title;
```

### Get Weekly Completion Rate

```sql
SELECT 
  DATE(completed_at) as date,
  COUNT(*) as completions
FROM habit_logs
WHERE user_id = 'USER_ID'
  AND completed_at >= CURRENT_DATE - INTERVAL '7 days'
GROUP BY DATE(completed_at)
ORDER BY date;
```

### Find Top Performing Habits

```sql
SELECT 
  h.title,
  h.current_streak,
  COUNT(hl.id) as total_completions
FROM habits h
LEFT JOIN habit_logs hl ON h.id = hl.habit_id
WHERE h.user_id = 'USER_ID' 
  AND h.is_active = true
GROUP BY h.id, h.title, h.current_streak
ORDER BY h.current_streak DESC, total_completions DESC
LIMIT 5;
```

---

## 🐛 Troubleshooting

### Error: "Invalid API key"
- Double-check your `supabaseAnonKey` in `supabase_config.dart`
- Make sure there are no extra spaces or quotes

### Error: "Failed to fetch"
- Verify your `supabaseUrl` is correct
- Check your internet connection
- Ensure Supabase project is running (green status in dashboard)

### Error: "Row Level Security policy violation"
- Make sure user is authenticated
- Verify RLS policies were created (check SQL Editor output)
- Check if `auth.uid()` matches the `user_id` in your data

### Tables Not Created
- Re-run the `SUPABASE_SETUP.sql` script
- Check SQL Editor for error messages
- Ensure UUID extension is enabled

---

## 🔄 Migrations & Updates

When you need to modify the database:

1. Go to SQL Editor in Supabase
2. Create a new migration query
3. Make your changes (add columns, tables, etc.)
4. Test in a development project first!

Example: Add a new column to habits table:

```sql
ALTER TABLE habits 
ADD COLUMN priority INTEGER DEFAULT 1 
CHECK (priority >= 1 AND priority <= 5);
```

---

## 📱 Testing the Database

You can test your database directly in Supabase:

1. Go to **Table Editor**
2. Select a table
3. Click **"Insert row"** to add test data
4. Use **"Filters"** to query data

---

## 🎯 Next Steps

1. ✅ Complete Supabase setup (Steps 1-7 above)
2. ✅ Test authentication with Firebase (already configured)
3. ✅ Integrate `SupabaseService` into your MobX stores
4. ✅ Update UI to fetch real data from Supabase
5. ✅ Test habit creation and logging
6. ✅ Implement streak calculations
7. ✅ Add achievement unlocking logic

---

## 💾 Backup & Export

To backup your data:

1. Go to **Database** > **Backups** in Supabase
2. Enable daily backups (recommended)
3. Or manually export: **Table Editor** > Select table > **"Export as CSV"**

---

## 📚 Additional Resources

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Flutter SDK](https://supabase.com/docs/reference/dart/introduction)
- [Row Level Security Guide](https://supabase.com/docs/guides/auth/row-level-security)
- [PostgreSQL Functions](https://supabase.com/docs/guides/database/functions)

---

**Need Help?** Check the Supabase dashboard logs or ask in their [Discord community](https://discord.supabase.com)!
