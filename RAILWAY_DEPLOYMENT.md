# 🚂 Railway Deployment Guide - Study Material Sharing System

## Quick Deployment Steps

Follow these steps to deploy your application to Railway.

---

## Step 1: Push to GitHub

### 1.1 Initialize Git Repository

Open your terminal in the project directory and run:

```bash
cd c:\Users\yashp\Videos\StudyMatarialSharingSystem
git init
git add .
git commit -m "Initial commit - Study Material Sharing System"
```

### 1.2 Create GitHub Repository

1. Go to [GitHub](https://github.com)
2. Click the **"+"** icon (top right) → **"New repository"**
3. Repository name: `study-material-sharing-system`
4. Description: `A web platform for sharing educational materials`
5. Keep it **Public** or **Private** (your choice)
6. **DO NOT** check "Initialize with README" (we already have files)
7. Click **"Create repository"**

### 1.3 Push to GitHub

Copy the commands from GitHub (they'll look like this):

```bash
git remote add origin https://github.com/YOUR_USERNAME/study-material-sharing-system.git
git branch -M main
git push -u origin main
```

**Replace `YOUR_USERNAME` with your actual GitHub username!**

---

## Step 2: Deploy to Railway

### 2.1 Sign Up for Railway

1. Go to [Railway.app](https://railway.app)
2. Click **"Login"** or **"Start a New Project"**
3. Sign in with your **GitHub account** (recommended)
4. Authorize Railway to access your repositories

### 2.2 Create New Project

1. Click **"New Project"**
2. Select **"Deploy from GitHub repo"**
3. Choose your repository: `study-material-sharing-system`
4. Railway will automatically detect the Dockerfile and start building

### 2.3 Add MySQL Database

1. In your Railway project dashboard, click **"New"**
2. Select **"Database"** → **"Add MySQL"**
3. Railway will automatically create the database and set environment variables

### 2.4 Configure Environment Variables

Railway auto-configures database variables, but let's verify:

1. Click on your **web service** (the one with your app)
2. Go to **"Variables"** tab
3. Verify these variables exist (Railway should auto-create them):
   - `MYSQL_URL` (auto-created)
   - `MYSQLHOST` (auto-created)
   - `MYSQLPORT` (auto-created)
   - `MYSQLDATABASE` (auto-created)
   - `MYSQLUSER` (auto-created)
   - `MYSQLPASSWORD` (auto-created)

4. Add these custom variables (click **"New Variable"**):
   - `DB_HOST` = `${MYSQLHOST}` (reference the auto-created variable)
   - `DB_PORT` = `${MYSQLPORT}`
   - `DB_NAME` = `${MYSQLDATABASE}`
   - `DB_USER` = `${MYSQLUSER}`
   - `DB_PASSWORD` = `${MYSQLPASSWORD}`

Or simply add them manually:
   - `DB_HOST` = (copy from MYSQLHOST)
   - `DB_PORT` = `3306`
   - `DB_NAME` = (copy from MYSQLDATABASE)
   - `DB_USER` = (copy from MYSQLUSER)
   - `DB_PASSWORD` = (copy from MYSQLPASSWORD)

### 2.5 Initialize Database

You need to run the SQL setup script on your Railway MySQL database:

**Option A: Using Railway's Database Tab**

1. Click on your **MySQL service**
2. Go to **"Data"** tab
3. Click **"Query"**
4. Copy and paste the contents of `database_setup_complete.sql`
5. Click **"Run"**

**Option B: Using MySQL Workbench**

1. Click on your **MySQL service** in Railway
2. Go to **"Connect"** tab
3. Copy the connection details
4. Open MySQL Workbench
5. Create new connection with Railway credentials
6. Run `database_setup_complete.sql`

**Option C: Using Railway CLI**

```bash
# Install Railway CLI
npm i -g @railway/cli

# Login
railway login

# Link to your project
railway link

# Connect to MySQL
railway connect mysql

# Then run your SQL script
```

---

## Step 3: Access Your Application

### 3.1 Get Your URL

1. Click on your **web service** in Railway
2. Go to **"Settings"** tab
3. Scroll to **"Networking"**
4. Click **"Generate Domain"**
5. Railway will give you a URL like: `https://your-app.up.railway.app`

### 3.2 Test Your Application

Open your Railway URL and test:

1. ✅ Homepage loads
2. ✅ Register a new user
3. ✅ Login works
4. ✅ Upload a material (as admin)
5. ✅ Browse categories
6. ✅ View materials

---

## Step 4: Default Admin Login

After database initialization, use these credentials:

- **Username:** `admin`
- **Password:** `admin123`

⚠️ **IMPORTANT:** Change this password immediately after first login!

---

## Troubleshooting

### Build Failed

**Check logs:**
1. Click on your web service
2. Go to **"Deployments"** tab
3. Click on the failed deployment
4. Check build logs for errors

**Common issues:**
- Maven build errors → Check `pom.xml`
- Docker build errors → Check `Dockerfile`
- Missing dependencies → Run `mvn clean install` locally first

### Database Connection Failed

**Check:**
1. Database service is running (green status)
2. Environment variables are set correctly
3. Database is initialized with SQL script
4. Web service can access database (they're in same project)

**Fix:**
1. Go to Variables tab
2. Verify all `DB_*` variables match MySQL variables
3. Redeploy the service

### Application Not Starting

**Check:**
1. Deployment logs for errors
2. Port configuration (should be 8080)
3. Tomcat startup logs
4. Java version compatibility

### File Uploads Not Working

**Note:** Railway's free tier has limited storage. For production:
1. Upgrade to paid plan for persistent storage
2. Or use external storage (AWS S3, Cloudinary)

---

## Railway Free Tier Limits

- **$5 free credit per month**
- **500 hours of usage**
- **1GB RAM per service**
- **Limited storage**
- **No sleep/downtime** (unlike Render)

For production use, consider upgrading to:
- **Hobby Plan:** $5/month
- **Pro Plan:** $20/month

---

## Monitoring Your Application

### View Logs

1. Click on your web service
2. Go to **"Deployments"** tab
3. Click on active deployment
4. View real-time logs

### Check Metrics

1. Click on your web service
2. Go to **"Metrics"** tab
3. View CPU, Memory, Network usage

### Set Up Alerts

1. Go to project settings
2. Configure notifications for:
   - Deployment failures
   - Service crashes
   - Resource limits

---

## Updating Your Application

When you make changes:

```bash
# Commit changes
git add .
git commit -m "Update: description of changes"

# Push to GitHub
git push origin main
```

Railway will automatically:
1. Detect the push
2. Build new Docker image
3. Deploy updated application
4. Zero-downtime deployment

---

## Custom Domain (Optional)

### Add Your Domain

1. Click on your web service
2. Go to **"Settings"** → **"Networking"**
3. Click **"Custom Domain"**
4. Enter your domain: `yourdomain.com`
5. Add the CNAME record to your DNS:
   - Type: `CNAME`
   - Name: `@` or `www`
   - Value: (provided by Railway)

---

## Cost Optimization

### Tips to Stay Within Free Tier:

1. **Optimize Docker image** - Use multi-stage builds (already done)
2. **Monitor usage** - Check metrics regularly
3. **Remove unused services** - Delete test deployments
4. **Efficient queries** - Optimize database queries
5. **Cache static content** - Reduce server load

---

## Next Steps After Deployment

1. ✅ Change default admin password
2. ✅ Test all features thoroughly
3. ✅ Add more categories if needed
4. ✅ Create additional admin accounts
5. ✅ Set up monitoring/alerts
6. ✅ Configure custom domain (optional)
7. ✅ Share with users!

---

## Support & Resources

- **Railway Docs:** [docs.railway.app](https://docs.railway.app)
- **Railway Discord:** [discord.gg/railway](https://discord.gg/railway)
- **Railway Status:** [status.railway.app](https://status.railway.app)

---

## Quick Command Reference

```bash
# Initialize Git
git init
git add .
git commit -m "Initial commit"

# Add remote and push
git remote add origin https://github.com/USERNAME/REPO.git
git branch -M main
git push -u origin main

# Update application
git add .
git commit -m "Update message"
git push origin main

# Install Railway CLI
npm i -g @railway/cli

# Login to Railway
railway login

# Link project
railway link

# View logs
railway logs
```

---

## 🎉 Congratulations!

Your Study Material Sharing System is now live on Railway!

**Share your application URL with students and teachers!**

---

**Need help?** Check the logs, review environment variables, or reach out to Railway support.

Good luck! 🚀
