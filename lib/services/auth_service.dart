import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutterhabitmaster/services/supabase_service.dart';

class AuthService {
  final _supabase = Supabase.instance.client;
  final _supabaseService = SupabaseService();

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Check if user is logged in
  bool get isLoggedIn => currentUser != null;

  // Sign in with email and password
  Future<AuthResponse> signInWithEmail(String email, String password) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Sign up with email and password
  Future<AuthResponse> signUpWithEmail(String email, String password, {String? displayName}) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'display_name': displayName,
        },
      );

      // Create user profile in database
      if (response.user != null) {
        await _supabaseService.createUser(
          response.user!.id,
          email,
          displayName: displayName,
        );
      }

      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    await _supabase.auth.resetPasswordForEmail(email);
  }

  // Listen to auth state changes
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  // Update user profile
  Future<UserResponse> updateProfile({String? displayName, String? avatarUrl}) async {
    final updates = <String, dynamic>{};
    
    if (displayName != null) {
      updates['display_name'] = displayName;
    }
    if (avatarUrl != null) {
      updates['avatar_url'] = avatarUrl;
    }

    final response = await _supabase.auth.updateUser(
      UserAttributes(data: updates),
    );

    // Update in database
    if (response.user != null && currentUser != null) {
      await _supabaseService.updateUser(
        currentUser!.id,
        displayName: displayName,
        avatarUrl: avatarUrl,
      );
    }

    return response;
  }
}
