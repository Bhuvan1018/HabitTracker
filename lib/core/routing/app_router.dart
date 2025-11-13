import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutterhabitmaster/features/auth/login_page.dart';
import 'package:flutterhabitmaster/features/auth/register_page.dart';
import 'package:flutterhabitmaster/features/dashboard/dashboard_page.dart';
import 'package:flutterhabitmaster/features/habits/create_habit_page.dart';
import 'package:flutterhabitmaster/features/habits/habit_detail_page.dart';
import 'package:flutterhabitmaster/features/settings/settings_page.dart';
import 'package:flutterhabitmaster/core/routing/page_transitions.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (BuildContext context, GoRouterState state) {
      final isLoggedIn = Supabase.instance.client.auth.currentUser != null;
      final isAuthRoute = state.matchedLocation == '/login' || 
                         state.matchedLocation == '/register';

      // If not logged in and trying to access protected route
      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }

      // If logged in and trying to access auth routes
      if (isLoggedIn && isAuthRoute) {
        return '/';
      }

      return null; // No redirect needed
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/login',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const LoginPage(),
            transitionsBuilder: PageTransitions.fadeTransition,
          );
        },
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const RegisterPage(),
            transitionsBuilder: PageTransitions.slideFromRightTransition,
          );
        },
      ),
      GoRoute(
        path: '/',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const DashboardPage(),
            transitionsBuilder: PageTransitions.dissolveTransition,
          );
        },
      ),
      GoRoute(
        path: '/habits/create',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const CreateHabitPage(),
            transitionsBuilder: PageTransitions.slideFromBottomTransition,
          );
        },
      ),
      GoRoute(
        path: '/habits/:id',
        pageBuilder: (BuildContext context, GoRouterState state) {
          final habitId = state.pathParameters['id']!;
          return CustomTransitionPage(
            key: state.pageKey,
            child: HabitDetailPage(habitId: habitId),
            transitionsBuilder: PageTransitions.slideFromRightTransition,
          );
        },
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const SettingsPage(),
            transitionsBuilder: PageTransitions.slideFromRightTransition,
          );
        },
      ),
    ],
  );
}
