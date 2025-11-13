# Animations and Theme Selection Guide

## 🎨 Features Added

### 1. **Theme Selection System**
The app now supports dynamic theme switching with three modes:
- **Light Mode** - Bright theme for daytime use
- **Dark Mode** - Eye-friendly dark theme
- **System Mode** - Automatically follows device settings

#### How to Use:
- **Dashboard**: Look for the theme toggle button in the app bar (right side)
- The theme preference is automatically saved and persists across app restarts

### 2. **Page Transition Animations**
Beautiful animated transitions when navigating between pages:

| Route | Animation Effect |
|-------|-----------------|
| `/login` | Fade transition |
| `/register` | Slide from right |
| `/` (Dashboard) | Dissolve (fade + scale) |
| `/habits/create` | Slide from bottom |

#### Available Transition Types:
All transitions are defined in `lib/core/routing/page_transitions.dart`:
- `fadeTransition` - Simple fade in/out
- `slideFromRightTransition` - Slides from right edge
- `slideFromBottomTransition` - Slides from bottom edge
- `scaleTransition` - Zoom effect
- `dissolveTransition` - Fade + subtle scale (dissolve effect)
- `rotationFadeTransition` - Rotation + fade
- `slideAndFadeTransition` - Combined slide and fade

### 3. **Animated Buttons**
Interactive buttons with press animations for better user feedback:

#### `AnimatedButton` Widget
Full-featured button with scale animation on press:
```dart
AnimatedButton(
  onPressed: () {
    // Your action
  },
  child: Text('Click Me'),
)
```

#### `AnimatedIconButton` Widget
Icon-only button with scale animation:
```dart
AnimatedIconButton(
  icon: Icons.favorite,
  onPressed: () {
    // Your action
  },
)
```

### 4. **Theme Selector Widgets**

#### `ThemeSelector` Widget
Full theme selector with labels:
```dart
ThemeSelector(
  showLabels: true,
  iconSize: 24,
)
```

#### `ThemeToggleButton` Widget
Simple icon button that cycles through themes:
```dart
ThemeToggleButton()
```

## 📁 New Files Created

1. **`lib/stores/theme_store.dart`** - MobX store for theme management
2. **`lib/stores/theme_store.g.dart`** - Generated MobX code
3. **`lib/core/routing/page_transitions.dart`** - Custom page transition animations
4. **`lib/widgets/animated_button.dart`** - Animated button widgets
5. **`lib/widgets/theme_selector.dart`** - Theme selection UI components

## 🔧 Modified Files

1. **`lib/app/app.dart`** - Integrated theme store with observer pattern
2. **`lib/core/routing/app_router.dart`** - Added page transition animations
3. **`lib/features/dashboard/dashboard_page.dart`** - Added theme toggle button
4. **`lib/features/auth/login_page.dart`** - Replaced button with animated version
5. **`pubspec.yaml`** - Added `shared_preferences` dependency

## 🎯 How to Add Animations to Your Buttons

### Replace Standard Buttons:
```dart
// Before:
FilledButton(
  onPressed: () {},
  child: Text('Submit'),
)

// After (with animation):
AnimatedButton(
  onPressed: () {},
  child: Text('Submit'),
)
```

### Customize Animation:
```dart
AnimatedButton(
  onPressed: () {},
  scaleAmount: 0.90,  // How much to scale down (default: 0.95)
  animationDuration: Duration(milliseconds: 150),
  color: Colors.blue,
  child: Text('Custom'),
)
```

## 🚀 How to Change Page Transitions

Edit `lib/core/routing/app_router.dart` and change the `transitionsBuilder`:

```dart
GoRoute(
  path: '/your-route',
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: YourPage(),
      // Change this line to use different animation:
      transitionsBuilder: PageTransitions.slideFromRightTransition,
    );
  },
)
```

## 🎨 Adding Theme Selector to Any Page

Add the theme selector to any page by importing and using it:

```dart
import 'package:flutterhabitmaster/widgets/theme_selector.dart';

// In your widget build method:
ThemeSelector()  // Full selector with labels

// Or for a compact version:
ThemeToggleButton()  // Just the icon
```

## 💡 Tips

1. **Theme Access**: Access the theme store anywhere using:
   ```dart
   final themeStore = ThemeStoreProvider.of(context);
   themeStore.setThemeMode(ThemeMode.dark);
   ```

2. **Custom Transitions**: Create your own by adding methods to `PageTransitions` class

3. **Button Animations**: All animated buttons automatically disable during loading states

4. **Performance**: All animations use hardware acceleration via Flutter's rendering engine

## 🔄 Next Steps

- Run the app and test the theme switcher on the dashboard
- Navigate between pages to see the smooth transitions
- Try clicking buttons to see the press animations
- The theme preference will be saved automatically

## 🐛 Troubleshooting

If you encounter issues:
1. Make sure all packages are installed: `flutter pub get`
2. If MobX errors occur, run: `flutter pub run build_runner build --delete-conflicting-outputs`
3. Clean and rebuild: `flutter clean && flutter pub get && flutter run`

Enjoy your beautifully animated app! 🎉
