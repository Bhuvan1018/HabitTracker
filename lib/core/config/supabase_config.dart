import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Supabase Configuration
/// 
/// Credentials are loaded from the .env file
/// 1. Copy .env.example to .env
/// 2. Go to https://supabase.com/dashboard
/// 3. Select your project
/// 4. Go to Settings > API
/// 5. Copy your credentials to the .env file

class SupabaseConfig {
  // Load from .env file
  static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
  
  static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';
  
  // Database tables
  static const String usersTable = 'users';
  static const String habitsTable = 'habits';
  static const String habitLogsTable = 'habit_logs';
  static const String categoriesTable = 'categories';
  static const String achievementsTable = 'achievements';
  static const String userAchievementsTable = 'user_achievements';
  static const String quotesTable = 'motivational_quotes';
}
