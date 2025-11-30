# 🚀 Quick Deploy Guide (5 Minutes)

## Option 1: Render (Recommended - Easiest)

### 1. Sign up at [render.com](https://render.com) (free)

### 2. Create Database
- Click **"New +"** → **"PostgreSQL"**
- Name: `safebuddy-db`
- Plan: **Free**
- Copy the **Internal Database URL**

### 3. Deploy Web Service
- Click **"New +"** → **"Web Service"**
- Connect GitHub → Select this repo
- Settings:
  - **Build Command**: `npm install && npm run build`
  - **Start Command**: `npm start`
  - **Plan**: **Free**

### 4. Add Environment Variables
Go to **Environment** tab, add:

```
NODE_ENV=production
PORT=10000
DATABASE_URL=<paste database URL from step 2>
SESSION_SECRET=<any random string>
VITE_API_BASE=https://your-app-name.onrender.com
FIREBASE_SERVICE_ACCOUNT=<your Firebase JSON as single line>
OPENWEATHER_API_KEY=<get free key from openweathermap.org>
```

### 5. Deploy!
- Click **"Create Web Service"**
- Wait 5-10 minutes
- Your app is live! 🎉

### 6. Run Database Setup
- Go to **Shell** tab in your service
- Run: `npm run db:push`

---

## Option 2: Railway (Also Easy)

1. Sign up at [railway.app](https://railway.app)
2. **"New Project"** → **"Deploy from GitHub"**
3. Add **PostgreSQL** database (automatic)
4. Add same environment variables as above
5. Done! Auto-deploys on git push.

---

## 🔑 Getting Your Firebase Service Account

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. **Settings** (gear icon) → **Project Settings**
4. **Service Accounts** tab
5. Click **"Generate New Private Key"**
6. Download JSON file
7. Copy entire JSON content
8. Paste as single line in `FIREBASE_SERVICE_ACCOUNT` variable

---

## ✅ After Deployment Checklist

- [ ] App loads at live URL
- [ ] Can register/login
- [ ] Database migrations run (`npm run db:push`)
- [ ] SOS button works
- [ ] Push notifications work (test with guardian)
- [ ] Share URL with guardians

---

## 🆘 Need Help?

Check `DEPLOYMENT.md` for detailed instructions and troubleshooting.

