-- ===================================================================
-- SUPABASE DATABASE SETUP FOR HABIT MASTER APP
-- ===================================================================
-- Execute these queries in your Supabase SQL Editor
-- https://supabase.com/dashboard/project/YOUR_PROJECT/editor
-- ===================================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ===================================================================
-- 1. USERS TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email TEXT NOT NULL UNIQUE,
    display_name TEXT,
    avatar_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ
);

-- Add RLS (Row Level Security) for users
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own data" 
    ON users FOR SELECT 
    USING (auth.uid() = id);

CREATE POLICY "Users can update their own data" 
    ON users FOR UPDATE 
    USING (auth.uid() = id);

CREATE POLICY "Users can insert their own data" 
    ON users FOR INSERT 
    WITH CHECK (auth.uid() = id);

-- ===================================================================
-- 2. CATEGORIES TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS categories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL UNIQUE,
    icon_name TEXT,
    color TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add RLS for categories (public read, admin write)
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view categories" 
    ON categories FOR SELECT 
    USING (true);

-- Insert default categories
INSERT INTO categories (name, icon_name, color) VALUES
    ('Health', 'fitness_center', '#4CAF50'),
    ('Fitness', 'directions_run', '#FF9800'),
    ('Learning', 'menu_book', '#9C27B0'),
    ('Productivity', 'work', '#2196F3'),
    ('Mindfulness', 'spa', '#00BCD4'),
    ('Social', 'people', '#E91E63'),
    ('Finance', 'attach_money', '#4CAF50'),
    ('Hobbies', 'palette', '#FF5722'),
    ('Other', 'category', '#607D8B')
ON CONFLICT (name) DO NOTHING;

-- ===================================================================
-- 3. HABITS TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS habits (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    description TEXT,
    category_id UUID REFERENCES categories(id),
    frequency TEXT DEFAULT 'daily' CHECK (frequency IN ('daily', 'weekly', 'custom')),
    target_count INTEGER DEFAULT 1,
    icon_name TEXT,
    color TEXT,
    custom_days INTEGER[], -- Array of day numbers [1,2,3,4,5,6,7]
    reminder_time TIMESTAMPTZ,
    is_active BOOLEAN DEFAULT true,
    current_streak INTEGER DEFAULT 0,
    longest_streak INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ
);

-- Add indexes for better performance
CREATE INDEX idx_habits_user_id ON habits(user_id);
CREATE INDEX idx_habits_category_id ON habits(category_id);
CREATE INDEX idx_habits_is_active ON habits(is_active);

-- Add RLS for habits
ALTER TABLE habits ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own habits" 
    ON habits FOR SELECT 
    USING (auth.uid() = user_id);

CREATE POLICY "Users can create their own habits" 
    ON habits FOR INSERT 
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own habits" 
    ON habits FOR UPDATE 
    USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own habits" 
    ON habits FOR DELETE 
    USING (auth.uid() = user_id);

-- ===================================================================
-- 4. HABIT_LOGS TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS habit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    habit_id UUID NOT NULL REFERENCES habits(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    completed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    notes TEXT,
    mood INTEGER CHECK (mood >= 1 AND mood <= 5),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add indexes
CREATE INDEX idx_habit_logs_habit_id ON habit_logs(habit_id);
CREATE INDEX idx_habit_logs_user_id ON habit_logs(user_id);
CREATE INDEX idx_habit_logs_completed_at ON habit_logs(completed_at);

-- Add RLS for habit_logs
ALTER TABLE habit_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own habit logs" 
    ON habit_logs FOR SELECT 
    USING (auth.uid() = user_id);

CREATE POLICY "Users can create their own habit logs" 
    ON habit_logs FOR INSERT 
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own habit logs" 
    ON habit_logs FOR DELETE 
    USING (auth.uid() = user_id);

-- ===================================================================
-- 5. ACHIEVEMENTS TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS achievements (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL UNIQUE,
    description TEXT NOT NULL,
    type TEXT NOT NULL CHECK (type IN ('streak', 'total_habits', 'consistency', 'completion')),
    threshold INTEGER NOT NULL,
    icon_name TEXT,
    badge_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add RLS for achievements (public read)
ALTER TABLE achievements ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view achievements" 
    ON achievements FOR SELECT 
    USING (true);

-- Insert default achievements
INSERT INTO achievements (name, description, type, threshold, icon_name) VALUES
    ('First Step', 'Complete your first habit', 'completion', 1, 'stars'),
    ('Getting Started', 'Complete 10 habits', 'completion', 10, 'trending_up'),
    ('Habit Builder', 'Complete 50 habits', 'completion', 50, 'emoji_events'),
    ('Century Club', 'Complete 100 habits', 'completion', 100, 'workspace_premium'),
    ('3-Day Streak', 'Maintain a 3-day streak', 'streak', 3, 'local_fire_department'),
    ('Week Warrior', 'Maintain a 7-day streak', 'streak', 7, 'whatshot'),
    ('Streak Master', 'Maintain a 30-day streak', 'streak', 30, 'military_tech'),
    ('Consistency King', 'Maintain a 90-day streak', 'streak', 90, 'diamond'),
    ('Habit Collector', 'Create 5 habits', 'total_habits', 5, 'add_circle'),
    ('Routine Expert', 'Create 10 habits', 'total_habits', 10, 'format_list_bulleted')
ON CONFLICT (name) DO NOTHING;

-- ===================================================================
-- 6. USER_ACHIEVEMENTS TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS user_achievements (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    achievement_id UUID NOT NULL REFERENCES achievements(id) ON DELETE CASCADE,
    unlocked_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, achievement_id)
);

-- Add indexes
CREATE INDEX idx_user_achievements_user_id ON user_achievements(user_id);
CREATE INDEX idx_user_achievements_achievement_id ON user_achievements(achievement_id);

-- Add RLS for user_achievements
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own achievements" 
    ON user_achievements FOR SELECT 
    USING (auth.uid() = user_id);

CREATE POLICY "Users can unlock their own achievements" 
    ON user_achievements FOR INSERT 
    WITH CHECK (auth.uid() = user_id);

-- ===================================================================
-- 7. MOTIVATIONAL_QUOTES TABLE
-- ===================================================================
CREATE TABLE IF NOT EXISTS motivational_quotes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    quote TEXT NOT NULL,
    author TEXT DEFAULT 'Unknown',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Add RLS for quotes (public read)
ALTER TABLE motivational_quotes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view quotes" 
    ON motivational_quotes FOR SELECT 
    USING (true);

-- Insert sample motivational quotes
INSERT INTO motivational_quotes (quote, author) VALUES
    ('The secret of getting ahead is getting started.', 'Mark Twain'),
    ('Success is the sum of small efforts repeated day in and day out.', 'Robert Collier'),
    ('Don''t watch the clock; do what it does. Keep going.', 'Sam Levenson'),
    ('The only way to do great work is to love what you do.', 'Steve Jobs'),
    ('Believe you can and you''re halfway there.', 'Theodore Roosevelt'),
    ('It does not matter how slowly you go as long as you do not stop.', 'Confucius'),
    ('Everything you''ve ever wanted is on the other side of fear.', 'George Addair'),
    ('Success is not final, failure is not fatal: it is the courage to continue that counts.', 'Winston Churchill'),
    ('Hardships often prepare ordinary people for an extraordinary destiny.', 'C.S. Lewis'),
    ('The future depends on what you do today.', 'Mahatma Gandhi'),
    ('You are never too old to set another goal or to dream a new dream.', 'C.S. Lewis'),
    ('Life is 10% what happens to you and 90% how you react to it.', 'Charles R. Swindoll'),
    ('Small daily improvements over time lead to stunning results.', 'Robin Sharma'),
    ('A habit cannot be tossed out the window; it must be coaxed down the stairs a step at a time.', 'Mark Twain'),
    ('Motivation is what gets you started. Habit is what keeps you going.', 'Jim Ryun')
ON CONFLICT DO NOTHING;

-- ===================================================================
-- 8. FUNCTIONS & TRIGGERS
-- ===================================================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Add triggers for updated_at
DROP TRIGGER IF EXISTS update_users_updated_at ON users;
CREATE TRIGGER update_users_updated_at 
    BEFORE UPDATE ON users 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_habits_updated_at ON habits;
CREATE TRIGGER update_habits_updated_at 
    BEFORE UPDATE ON habits 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- ===================================================================
-- 9. VIEWS (Optional - for easier querying)
-- ===================================================================

-- View for habit statistics
CREATE OR REPLACE VIEW habit_statistics AS
SELECT 
    h.id as habit_id,
    h.user_id,
    h.title,
    h.current_streak,
    h.longest_streak,
    COUNT(hl.id) as total_completions,
    MAX(hl.completed_at) as last_completed
FROM habits h
LEFT JOIN habit_logs hl ON h.id = hl.habit_id
WHERE h.is_active = true
GROUP BY h.id, h.user_id, h.title, h.current_streak, h.longest_streak;

-- ===================================================================
-- SETUP COMPLETE!
-- ===================================================================
-- Next steps:
-- 1. Copy your Supabase URL and anon key from Settings > API
-- 2. Update lib/core/config/supabase_config.dart with your credentials
-- 3. Run: flutter pub get
-- 4. Initialize Supabase in your main.dart
-- ===================================================================
