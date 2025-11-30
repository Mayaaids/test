# Free Deployment Guide for SafeBuddy Guardian

This guide will help you deploy your SafeBuddy Guardian app for **FREE** on various platforms.

## 🚀 Recommended: Render (Easiest & Most Reliable)

### Step 1: Create Render Account
1. Go to [render.com](https://render.com)
2. Sign up with GitHub (free)

### Step 2: Create PostgreSQL Database
1. In Render dashboard, click **"New +"** → **"PostgreSQL"**
2. Name it: `safebuddy-db`
3. Select **Free** plan
4. Choose your region
5. Click **"Create Database"**
6. Copy the **Internal Database URL** (you'll need this)

### Step 3: Deploy Web Service
1. In Render dashboard, click **"New +"** → **"Web Service"**
2. Connect your GitHub repository
3. Select this repository
4. Configure:
   - **Name**: `safebuddy-guardian`
   - **Environment**: `Node`
   - **Build Command**: `npm install && npm run build`
   - **Start Command**: `npm start`
   - **Plan**: **Free**

### Step 4: Set Environment Variables
In your Render web service, go to **Environment** tab and add:

```
NODE_ENV=production
PORT=10000
DATABASE_URL=<paste your PostgreSQL internal database URL>
SESSION_SECRET=<generate a random string>
VITE_API_BASE=https://your-app-name.onrender.com
```

**For Firebase (Required for Push Notifications):**
1. Get your Firebase service account JSON
2. Copy the entire JSON content
3. Add environment variable:
   ```
   FIREBASE_SERVICE_ACCOUNT=<paste entire JSON as single line>
   ```

**For Weather (Optional):**
```
OPENWEATHER_API_KEY=<your OpenWeather API key>
```
Get free key at: https://openweathermap.org/api

**For SMS (Optional - Not Required):**
```
TWILIO_ACCOUNT_SID=<your Twilio SID>
TWILIO_AUTH_TOKEN=<your Twilio token>
TWILIO_PHONE_NUMBER=<your Twilio number>
```

### Step 5: Deploy
1. Click **"Create Web Service"**
2. Wait for build to complete (5-10 minutes)
3. Your app will be live at: `https://your-app-name.onrender.com`

### Step 6: Run Database Migrations
After first deployment, run migrations:
1. Go to your web service → **Shell** tab
2. Run: `npm run db:push`

---

## 🚂 Alternative: Railway (Also Free)

### Step 1: Create Railway Account
1. Go to [railway.app](https://railway.app)
2. Sign up with GitHub (free)

### Step 2: Create New Project
1. Click **"New Project"**
2. Select **"Deploy from GitHub repo"**
3. Choose this repository

### Step 3: Add PostgreSQL Database
1. Click **"+ New"** → **"Database"** → **"Add PostgreSQL"**
2. Railway automatically creates database
3. Copy the `DATABASE_URL` from the database service

### Step 4: Set Environment Variables
In your service → **Variables** tab, add all the same variables as Render (see above)

### Step 5: Deploy
Railway auto-deploys on git push. Your app will be live automatically!

---

## ✈️ Alternative: Fly.io (Free Tier)

### Step 1: Install Fly CLI
```bash
# Windows (PowerShell)
iwr https://fly.io/install.ps1 -useb | iex
```

### Step 2: Login
```bash
fly auth login
```

### Step 3: Launch App
```bash
fly launch
```
Follow the prompts. Use the `fly.toml` file included in this repo.

### Step 4: Set Secrets
```bash
fly secrets set DATABASE_URL="your-database-url"
fly secrets set FIREBASE_SERVICE_ACCOUNT="your-json"
fly secrets set SESSION_SECRET="random-string"
# ... add other secrets
```

### Step 5: Deploy
```bash
fly deploy
```

---

## 📝 Important Notes

### Free Tier Limitations:
- **Render**: App sleeps after 15 min inactivity (wakes on first request)
- **Railway**: $5 free credit/month (usually enough for small apps)
- **Fly.io**: 3 shared VMs free

### Database Setup:
- All platforms offer free PostgreSQL
- Use the **internal database URL** for better performance
- Database persists data even when app sleeps

### Firebase Service Account:
1. Go to Firebase Console → Project Settings → Service Accounts
2. Click **"Generate New Private Key"**
3. Download JSON file
4. Copy entire JSON content as single line for environment variable

### After Deployment:
1. ✅ Test your app at the live URL
2. ✅ Run database migrations: `npm run db:push`
3. ✅ Test SOS functionality
4. ✅ Share URL with guardians

---

## 🔧 Troubleshooting

### App won't start:
- Check build logs for errors
- Verify all environment variables are set
- Ensure `DATABASE_URL` is correct

### Database connection fails:
- Use **internal database URL** (not external)
- Check database is running
- Verify `DATABASE_URL` format

### Push notifications not working:
- Verify `FIREBASE_SERVICE_ACCOUNT` is valid JSON
- Check Firebase project is active
- Test with browser console open

---

## 🎉 You're Live!

Once deployed, your app will be accessible at:
- **Render**: `https://your-app-name.onrender.com`
- **Railway**: `https://your-app-name.up.railway.app`
- **Fly.io**: `https://your-app-name.fly.dev`

Share this URL with your guardians and start using SafeBuddy Guardian! 🚀

