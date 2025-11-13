import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutterhabitmaster/core/theme/app_theme.dart';
import 'package:flutterhabitmaster/core/routing/app_router.dart';
import 'package:flutterhabitmaster/stores/theme_store.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final ThemeStore _themeStore = ThemeStore();

  @override
  void initState() {
    super.initState();
    _themeStore.loadThemeMode();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) => MaterialApp.router(
        title: 'Habit Master',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeStore.themeMode,
        routerConfig: AppRouter.router,
        builder: (context, child) {
          // Provide theme store to all widgets
          return ThemeStoreProvider(
            themeStore: _themeStore,
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

/// Provider widget to access theme store from anywhere in the app
class ThemeStoreProvider extends InheritedWidget {
  final ThemeStore themeStore;

  const ThemeStoreProvider({
    super.key,
    required this.themeStore,
    required super.child,
  });

  static ThemeStore? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ThemeStoreProvider>()?.themeStore;
  }

  @override
  bool updateShouldNotify(ThemeStoreProvider oldWidget) {
    return themeStore != oldWidget.themeStore;
  }
}
