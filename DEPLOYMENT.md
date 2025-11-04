# Study Material Sharing System - Deployment Guide

## 🚀 Deployment to Render

This guide will help you deploy your Study Material Sharing System to Render using Docker.

---

## Prerequisites

1. **GitHub Account** - Your code needs to be in a GitHub repository
2. **Render Account** - Sign up at [render.com](https://render.com)
3. **Git installed** on your machine

---

## Step 1: Prepare Your Repository

### 1.1 Initialize Git (if not already done)

```bash
cd c:\Users\yashp\Videos\StudyMatarialSharingSystem
git init
git add .
git commit -m "Initial commit - Study Material Sharing System"
```

### 1.2 Create GitHub Repository

1. Go to [GitHub](https://github.com) and create a new repository
2. Name it: `study-material-sharing-system`
3. Don't initialize with README (we already have files)

### 1.3 Push to GitHub

```bash
git remote add origin https://github.com/YOUR_USERNAME/study-material-sharing-system.git
git branch -M main
git push -u origin main
```

---

## Step 2: Deploy to Render

### Option A: Using Render Dashboard (Recommended)

#### 2.1 Create MySQL Database

1. Log in to [Render Dashboard](https://dashboard.render.com)
2. Click **"New +"** → **"PostgreSQL"** (Note: Render's free tier doesn't support MySQL)
   
   **IMPORTANT:** Render's free tier only supports PostgreSQL, not MySQL. You have two options:
   
   **Option 1:** Use an external MySQL service:
   - [Railway](https://railway.app) - Offers free MySQL
   - [PlanetScale](https://planetscale.com) - Free MySQL database
   - [Aiven](https://aiven.io) - Free tier MySQL
   
   **Option 2:** Convert to PostgreSQL (requires code changes)

#### 2.2 Create Web Service

1. Click **"New +"** → **"Web Service"**
2. Connect your GitHub repository
3. Configure:
   - **Name:** `study-material-app`
   - **Environment:** `Docker`
   - **Branch:** `main`
   - **Dockerfile Path:** `./Dockerfile`
   - **Plan:** Free

4. Add Environment Variables:
   ```
   DB_HOST=<your-mysql-host>
   DB_PORT=3306
   DB_NAME=study_material_db
   DB_USER=<your-db-user>
   DB_PASSWORD=<your-db-password>
   ```

5. Click **"Create Web Service"**

---

## Step 3: Alternative - Use Railway (Supports MySQL)

Since Render's free tier doesn't support MySQL, **Railway** is a better option:

### 3.1 Deploy to Railway

1. Go to [Railway](https://railway.app)
2. Sign up with GitHub
3. Click **"New Project"** → **"Deploy from GitHub repo"**
4. Select your repository
5. Railway will auto-detect the Dockerfile

### 3.2 Add MySQL Database

1. In your Railway project, click **"New"** → **"Database"** → **"Add MySQL"**
2. Railway will automatically create environment variables

### 3.3 Configure Environment Variables

Railway auto-configures most variables, but verify:
- `DB_HOST` (auto-set)
- `DB_PORT` (auto-set)
- `DB_NAME` → Set to `study_material_db`
- `DB_USER` (auto-set)
- `DB_PASSWORD` (auto-set)

### 3.4 Initialize Database

1. Connect to your Railway MySQL database
2. Run the SQL script from `database_setup_complete.sql`

You can use Railway's built-in database client or connect via MySQL Workbench.

---

## Step 4: Test Your Deployment

Once deployed, your application will be available at:
- **Render:** `https://study-material-app.onrender.com`
- **Railway:** `https://your-app.up.railway.app`

### Test the following:
1. ✅ Access the homepage
2. ✅ Register a new user
3. ✅ Login
4. ✅ Upload a material
5. ✅ Browse categories
6. ✅ View materials

---

## Local Testing with Docker

Before deploying, test locally:

```bash
# Build and run with Docker Compose
docker-compose up --build

# Access at: http://localhost:8080
```

To stop:
```bash
docker-compose down
```

---

## Important Notes

### File Uploads
- Uploaded files are stored in `/usr/local/tomcat/uploads`
- On Render/Railway, you need persistent disk storage
- Free tiers may have storage limitations

### Database Initialization
- You need to manually run `database_setup_complete.sql` on your cloud database
- Use a MySQL client or the platform's database console

### Environment Variables
All database credentials are now configurable via environment variables:
- `DB_HOST` - Database host
- `DB_PORT` - Database port (default: 3306)
- `DB_NAME` - Database name
- `DB_USER` - Database username
- `DB_PASSWORD` - Database password

---

## Troubleshooting

### Application won't start
- Check logs in Render/Railway dashboard
- Verify all environment variables are set
- Ensure database is accessible

### Database connection failed
- Verify database credentials
- Check if database is running
- Ensure database allows external connections

### File uploads not working
- Check disk storage is mounted
- Verify upload directory permissions
- Check file size limits

---

## Cost Considerations

### Free Tier Limitations:
- **Render:** 750 hours/month, sleeps after 15 min inactivity
- **Railway:** $5 free credit/month, no sleep
- **Database:** Limited storage (usually 1GB)

### Recommended for Production:
- Upgrade to paid plans for:
  - No sleep/downtime
  - More storage
  - Better performance
  - Custom domains

---

## Next Steps

1. ✅ Push code to GitHub
2. ✅ Choose platform (Railway recommended for MySQL)
3. ✅ Deploy application
4. ✅ Set up database
5. ✅ Configure environment variables
6. ✅ Test all features
7. ✅ Set up custom domain (optional)

---

## Support

For issues or questions:
1. Check application logs
2. Review environment variables
3. Verify database connection
4. Check platform status pages

Good luck with your deployment! 🚀
