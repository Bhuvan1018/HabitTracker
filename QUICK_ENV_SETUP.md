# ⚡ Quick .env Setup (2 Minutes)

## 📋 Step-by-Step

### 1. Get Supabase Credentials (1 min)
```
→ Go to: https://supabase.com/dashboard
→ Select your project
→ Settings ⚙️ > API
→ Copy "Project URL" 
→ Copy "anon public" key
```

### 2. Update .env File (30 seconds)
Open `.env` in your project root and paste your credentials:

```env
SUPABASE_URL=https://xxxxxxxxxxxxx.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

⚠️ **No quotes! No spaces around `=`**

### 3. Run App (30 seconds)
```bash
flutter pub get
flutter run
```

**Done!** ✅ Your app is connected to Supabase!

---

## 🔍 Verify It's Working

Your `.env` should look like this (with YOUR actual values):

```env
# Supabase Configuration
# Get these from: https://supabase.com/dashboard/project/YOUR_PROJECT/settings/api

# Your Supabase Project URL (looks like: https://xxxxxxxxxxxxx.supabase.co)
SUPABASE_URL=https://abcdefghijklmnop.supabase.co

# Your Supabase anon/public key (starts with: eyJhbGci...)
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYyMzA5MTIzNCwiZXhwIjoxOTM4NjY3MjM0fQ.abcdefghijklmnopqrstuvwxyz1234567890
```

---

## ❌ Common Mistakes

| ❌ Wrong | ✅ Correct |
|----------|-----------|
| `SUPABASE_URL="https://..."` | `SUPABASE_URL=https://...` |
| `SUPABASE_URL = https://...` | `SUPABASE_URL=https://...` |
| `SUPABASE_URL='https://...'` | `SUPABASE_URL=https://...` |

---

## 🐛 If You Get Errors

**"Unable to load asset: .env"**
```bash
flutter clean
flutter pub get
flutter run
```

**"Invalid API key"**
→ Check you copied the full key (it's very long!)
→ Make sure it's the **anon** key, not service_role

**Still not working?**
→ Read full guide: `ENV_SETUP_GUIDE.md`

---

## 🔒 Security Note

✅ `.env` is in `.gitignore` - Your credentials are safe!
✅ Never commit `.env` to git
✅ Never share `.env` publicly

---

**Need more details?** Check `ENV_SETUP_GUIDE.md` for the complete guide!
