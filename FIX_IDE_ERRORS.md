# Fix IDE Analysis Errors

## Quick Fix Steps

### Option 1: Restart Dart Analysis Server (Fastest)

**In Android Studio / IntelliJ:**
1. Press `Ctrl + Shift + A` (or `Cmd + Shift + A` on Mac)
2. Type "Restart Dart Analysis Server"
3. Press Enter

**In VS Code:**
1. Press `Ctrl + Shift + P` (or `Cmd + Shift + P` on Mac)
2. Type "Dart: Restart Analysis Server"
3. Press Enter

### Option 2: Invalidate Caches (If Option 1 doesn't work)

**In Android Studio / IntelliJ:**
1. Go to `File` → `Invalidate Caches / Restart...`
2. Select `Invalidate and Restart`

### Option 3: Manual Clean and Rebuild

Run these commands in terminal:
```bash
cd c:\Users\Admin\AndroidStudioProjects\flutterhabitmaster
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Then restart your IDE.

## Verify Files Exist

The following files should exist (they do):
- ✅ `lib/stores/theme_store.g.dart`
- ✅ `shared_preferences` in pubspec.yaml
- ✅ All packages downloaded

## Why This Happens

The Dart analyzer caches information and sometimes doesn't detect:
- Newly generated files from build_runner
- New dependencies added to pubspec.yaml
- Changes after `flutter pub get`

Restarting the analysis server clears the cache and forces a fresh analysis.

## Still Having Issues?

If errors persist after restarting the analysis server, try:
1. Close the IDE completely
2. Delete the `.idea` folder (Android Studio) or `.vscode` folder (VS Code)
3. Open the project again
4. Wait for indexing to complete

The code is correct and will run fine - these are just IDE analysis errors!
