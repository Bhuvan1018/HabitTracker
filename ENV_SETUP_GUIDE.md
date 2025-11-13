# 🔐 Environment Variables Setup Guide (.env)

## ✅ What I've Added

Your project now uses a **`.env` file** to securely store Supabase credentials!

### Files Created:
- ✅ `.env` - Your actual credentials (already exists, needs your values)
- ✅ `.env.example` - Template file (safe to commit to git)
- ✅ Updated `.gitignore` - Prevents `.env` from being committed

---

## 🚀 Quick Setup (3 Steps)

### Step 1: Get Your Supabase Credentials

1. Go to [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Select your project (or create one)
3. Click **Settings** (⚙️ gear icon) on the left
4. Click **API** in the settings menu
5. You'll see:
   - **Project URL** - Copy this
   - **Project API keys** → **anon public** - Copy this

### Step 2: Update Your .env File

Open the `.env` file in your project root and replace the placeholders:

**Before:**
```env
SUPABASE_URL=your_supabase_url_here
SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

**After:**
```env
SUPABASE_URL=https://xxxxxxxxxxxxx.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS...
```

⚠️ **IMPORTANT:** 
- No quotes around the values
- No spaces around the `=` sign
- Copy the FULL anon key (it's very long!)

### Step 3: Install Dependencies & Run

```bash
flutter pub get
flutter run
```

**That's it!** Your app is now connected to Supabase! 🎉

---

## 📁 File Structure

```
flutterhabitmaster/
├── .env                    ← Your actual credentials (NOT in git)
├── .env.example            ← Template (safe to commit)
├── .gitignore              ← Updated to ignore .env
└── lib/
    ├── main.dart           ← Loads .env on startup
    └── core/
        └── config/
            └── supabase_config.dart  ← Reads from .env
```

---

## 🔒 Security Features

### What's Protected:
✅ **`.env` is in `.gitignore`** - Won't be committed to git
✅ **Credentials loaded at runtime** - Not hardcoded in source
✅ **`.env.example` provided** - Team members know what's needed

### Best Practices:
- ✅ Never commit `.env` file
- ✅ Never share `.env` in public channels
- ✅ Use different credentials for development/production
- ✅ Rotate keys if accidentally exposed

---

## 🔄 For Team Members

If someone else clones your project:

1. Copy `.env.example` to `.env`:
   ```bash
   cp .env.example .env
   ```

2. Get Supabase credentials from project admin

3. Update `.env` with actual values

4. Run the app:
   ```bash
   flutter pub get
   flutter run
   ```

---

## 🧪 Verify Configuration

Check if your credentials are loaded correctly:

```dart
import 'package:flutterhabitmaster/core/config/supabase_config.dart';

void checkConfig() {
  print('URL: ${SupabaseConfig.supabaseUrl}');
  print('Key: ${SupabaseConfig.supabaseAnonKey.substring(0, 20)}...');
  
  // Should NOT be empty
  if (SupabaseConfig.supabaseUrl.isEmpty) {
    print('❌ ERROR: SUPABASE_URL not set in .env');
  }
  if (SupabaseConfig.supabaseAnonKey.isEmpty) {
    print('❌ ERROR: SUPABASE_ANON_KEY not set in .env');
  }
}
```

---

## 🐛 Troubleshooting

### Error: "Unable to load asset: .env"

**Cause:** `.env` file doesn't exist or isn't in assets

**Fix:**
1. Make sure `.env` file exists in project root
2. Check `pubspec.yaml` has:
   ```yaml
   flutter:
     assets:
       - .env
   ```
3. Run `flutter pub get`
4. Restart your app

### Error: "Invalid API key"

**Cause:** Wrong credentials or empty values

**Fix:**
1. Double-check your `.env` file values
2. Make sure there are no extra spaces
3. Verify in Supabase Dashboard: Settings > API
4. Make sure you copied the **anon** key, not the service_role key

### Error: "FormatException"

**Cause:** Syntax error in `.env` file

**Fix:**
1. No quotes around values: ✅ `KEY=value` ❌ `KEY="value"`
2. No spaces around `=`: ✅ `KEY=value` ❌ `KEY = value`
3. One variable per line

### Credentials Not Loading

**Fix:**
1. Clean and rebuild:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

2. Hot restart the app (not hot reload)

---

## 📝 Example .env File (Filled Out)

```env
# Supabase Configuration
# Get these from: https://supabase.com/dashboard/project/YOUR_PROJECT/settings/api

# Your Supabase Project URL
SUPABASE_URL=https://abcdefghijklmnop.supabase.co

# Your Supabase anon/public key
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYyMzA5MTIzNCwiZXhwIjoxOTM4NjY3MjM0fQ.abcdefghijklmnopqrstuvwxyz1234567890
```

⚠️ **Note:** These are example values! Use your actual credentials from Supabase.

---

## 🎯 What Gets Loaded

When you run the app:

1. `main.dart` loads `.env` file
2. `SupabaseConfig` reads credentials
3. Supabase initializes with those credentials
4. Your app connects to your Supabase project

---

## 🔄 Multiple Environments (Advanced)

For different environments (dev/staging/prod), create multiple `.env` files:

```
.env.development
.env.staging
.env.production
```

Load the appropriate one in `main.dart`:

```dart
const environment = String.fromEnvironment('ENV', defaultValue: 'development');
await dotenv.load(fileName: ".env.$environment");
```

Run with:
```bash
flutter run --dart-define=ENV=production
```

---

## ✅ Checklist

Before running your app, verify:

- [ ] `.env` file exists in project root
- [ ] `.env` contains your actual Supabase URL
- [ ] `.env` contains your actual Supabase anon key
- [ ] No quotes around values in `.env`
- [ ] `.env` is listed in `.gitignore`
- [ ] Ran `flutter pub get`
- [ ] Created database tables in Supabase (run `SUPABASE_SETUP.sql`)

---

## 🎉 Success!

If everything is configured correctly:
- ✅ App starts without errors
- ✅ Can connect to Supabase
- ✅ Database operations work
- ✅ Credentials are secure

Need help? Check the other documentation files:
- `QUICK_START.md` - Fast setup guide
- `SUPABASE_COMPLETE_GUIDE.md` - Detailed Supabase setup
- `SETUP_COMPLETE.md` - Complete overview
