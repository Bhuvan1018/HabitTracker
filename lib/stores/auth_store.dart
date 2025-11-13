import 'package:mobx/mobx.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:flutterhabitmaster/services/auth_service.dart';

part 'auth_store.g.dart';

class AuthStore = _AuthStore with _$AuthStore;

abstract class _AuthStore with Store {
  final AuthService _authService = AuthService();

  @observable
  supabase.User? user;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  bool get isAuthenticated => user != null;

  @action
  void clearError() {
    errorMessage = null;
  }

  @action
  Future<bool> signIn(String email, String password) async {
    isLoading = true;
    errorMessage = null;

    try {
      final response = await _authService.signInWithEmail(email, password);
      user = response.user;
      isLoading = false;
      return true;
    } on supabase.AuthException catch (e) {
      isLoading = false;
      
      // Handle specific auth errors
      switch (e.statusCode) {
        case '400':
          errorMessage = 'Invalid email or password';
          break;
        case '401':
          errorMessage = 'Invalid login credentials';
          break;
        case '422':
          errorMessage = 'Email not confirmed. Please check your email.';
          break;
        default:
          errorMessage = e.message ?? 'Authentication failed';
      }
      return false;
    } catch (e) {
      isLoading = false;
      errorMessage = 'An unexpected error occurred. Please try again.';
      return false;
    }
  }

  @action
  Future<bool> signUp(String email, String password, {String? displayName}) async {
    isLoading = true;
    errorMessage = null;

    try {
      final response = await _authService.signUpWithEmail(
        email,
        password,
        displayName: displayName,
      );
      user = response.user;
      isLoading = false;
      
      // Check if email confirmation is required
      if (response.user != null && response.session == null) {
        errorMessage = 'Please check your email to confirm your account';
      }
      
      return true;
    } on supabase.AuthException catch (e) {
      isLoading = false;
      
      // Handle specific auth errors
      if (e.message.contains('already registered')) {
        errorMessage = 'Email already registered. Please sign in.';
      } else if (e.message.contains('password')) {
        errorMessage = 'Password must be at least 6 characters';
      } else {
        errorMessage = e.message ?? 'Sign up failed';
      }
      return false;
    } catch (e) {
      isLoading = false;
      errorMessage = 'An unexpected error occurred. Please try again.';
      return false;
    }
  }

  @action
  Future<void> signOut() async {
    isLoading = true;
    errorMessage = null;

    try {
      await _authService.signOut();
      user = null;
      isLoading = false;
    } catch (e) {
      isLoading = false;
      errorMessage = 'Sign out failed. Please try again.';
    }
  }

  @action
  Future<void> resetPassword(String email) async {
    isLoading = true;
    errorMessage = null;

    try {
      await _authService.resetPassword(email);
      isLoading = false;
      errorMessage = 'Password reset email sent. Please check your inbox.';
    } on supabase.AuthException catch (e) {
      isLoading = false;
      errorMessage = e.message ?? 'Failed to send reset email';
    } catch (e) {
      isLoading = false;
      errorMessage = 'An unexpected error occurred. Please try again.';
    }
  }

  @action
  void checkAuthState() {
    user = _authService.currentUser;
  }

  // Listen to auth state changes
  void initAuthListener() {
    _authService.authStateChanges.listen((data) {
      user = data.session?.user;
    });
  }
}
