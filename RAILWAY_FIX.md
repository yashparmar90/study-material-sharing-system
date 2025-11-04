# 🔧 Railway Deployment Fix

## The Problem
Railway is trying to use Nixpacks instead of Docker, causing the "Error creating build plan with Railpack" error.

## Solution: Force Docker in Railway Dashboard

Follow these steps **in the Railway dashboard**:

### Step 1: Configure Service Settings

1. Go to your Railway project
2. Click on your **service** (study-material-sharing-system)
3. Go to **"Settings"** tab
4. Scroll down to **"Build"** section
5. Find **"Builder"** dropdown
6. Select **"Dockerfile"** (not Nixpacks)
7. Save changes

### Step 2: Set Dockerfile Path

In the same Settings page:
1. Find **"Dockerfile Path"** field
2. Enter: `Dockerfile` (or `./Dockerfile`)
3. Save changes

### Step 3: Set Root Directory

1. Find **"Root Directory"** field
2. Leave it as `/` or empty
3. Save changes

### Step 4: Redeploy

1. Go to **"Deployments"** tab
2. Click **"Redeploy"** button
3. Railway will now use Docker to build

---

## Alternative: Delete and Recreate Service

If the above doesn't work:

### 1. Delete Current Service
1. Go to Settings
2. Scroll to bottom
3. Click **"Delete Service"**
4. Confirm deletion

### 2. Create New Service
1. Click **"New"** in your project
2. Select **"GitHub Repo"**
3. Choose your repository
4. Railway will detect Dockerfile automatically

### 3. Configure Environment Variables
Add these after service is created:
- `DB_HOST` = `${MYSQLHOST}`
- `DB_PORT` = `${MYSQLPORT}`
- `DB_NAME` = `${MYSQLDATABASE}`
- `DB_USER` = `${MYSQLUSER}`
- `DB_PASSWORD` = `${MYSQLPASSWORD}`

---

## Verify Dockerfile is Being Used

After redeploying, check the build logs:
1. Go to **"Deployments"** tab
2. Click on the active deployment
3. Check **"Build Logs"**
4. You should see:
   - ✅ "Building with Dockerfile"
   - ✅ Maven downloading dependencies
   - ✅ Building WAR file
   - ✅ Tomcat starting

---

## If Still Failing

### Check Build Logs for Specific Errors

Common issues:
1. **Maven build fails** - Check pom.xml
2. **Out of memory** - Upgrade Railway plan
3. **Timeout** - Build takes too long (upgrade plan)

### Contact Railway Support

If nothing works:
1. Go to Railway Discord: [discord.gg/railway](https://discord.gg/railway)
2. Share your error logs
3. Mention you're trying to deploy a Java/Tomcat app with Docker

---

## Expected Build Time

- **First build:** 5-10 minutes (downloading dependencies)
- **Subsequent builds:** 2-5 minutes (cached layers)

---

## Success Indicators

When deployment succeeds, you'll see:
- ✅ Green checkmark on deployment
- ✅ Service status: "Active"
- ✅ Generated URL is accessible
- ✅ Tomcat welcome page or your app loads

---

## Next Steps After Successful Deployment

1. Add MySQL database
2. Configure environment variables
3. Initialize database with SQL script
4. Test the application

---

Good luck! 🚀
