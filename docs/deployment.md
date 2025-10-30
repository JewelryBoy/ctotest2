# Deployment Guide

This document provides instructions for deploying the MP3 Player application to production.

## Architecture Overview

- **Frontend**: Deployed on Vercel (static hosting + edge functions)
- **Backend**: Deployed on Railway or Render (containerized Node.js/Python app)
- **Database**: PostgreSQL on Railway/Render or managed service (AWS RDS, DigitalOcean)
- **Storage**: AWS S3, DigitalOcean Spaces, or Backblaze B2 for MP3 files

## Prerequisites

- GitHub account with repository access
- Vercel account
- Railway or Render account
- S3-compatible storage (AWS S3, DO Spaces, etc.)
- Domain name (optional)

## Frontend Deployment (Vercel)

### Step 1: Connect Repository

1. Go to [Vercel Dashboard](https://vercel.com/dashboard)
2. Click "New Project"
3. Import your GitHub repository
4. Select the `frontend` directory as the root directory

### Step 2: Configure Build Settings

Vercel should auto-detect Vite settings. If not, configure:

- **Framework Preset**: Vite
- **Root Directory**: `frontend`
- **Build Command**: `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `npm install`

### Step 3: Environment Variables

Add the following environment variables in Vercel dashboard:

```
VITE_API_URL=https://your-backend-url.railway.app/api
VITE_WS_URL=wss://your-backend-url.railway.app
VITE_APP_NAME=MP3 Player
VITE_ENABLE_REGISTRATION=true
VITE_ENABLE_PUBLIC_PLAYLISTS=true
```

### Step 4: Deploy

Click "Deploy" and wait for the build to complete.

### Step 5: Custom Domain (Optional)

1. Go to Project Settings > Domains
2. Add your custom domain
3. Configure DNS records as instructed

## Backend Deployment (Railway)

### Step 1: Create New Project

1. Go to [Railway Dashboard](https://railway.app/dashboard)
2. Click "New Project"
3. Select "Deploy from GitHub repo"
4. Choose your repository

### Step 2: Add PostgreSQL Database

1. Click "New Service"
2. Select "Database" > "PostgreSQL"
3. Note the connection string (DATABASE_URL)

### Step 3: Configure Backend Service

1. Click on your backend service
2. Go to Settings
3. Configure:
   - **Root Directory**: `backend`
   - **Build Command**: `npm install && npm run build`
   - **Start Command**: `npm start`
   - **Port**: 3000

### Step 4: Environment Variables

Add all variables from `backend/.env.example`:

```bash
NODE_ENV=production
PORT=3000
DATABASE_URL=${{Postgres.DATABASE_URL}}
JWT_SECRET=<generate-secure-random-string>
JWT_EXPIRATION=7d
CORS_ORIGIN=https://your-frontend.vercel.app
S3_ENDPOINT=https://s3.amazonaws.com
S3_ACCESS_KEY_ID=<your-aws-access-key>
S3_SECRET_ACCESS_KEY=<your-aws-secret-key>
S3_BUCKET_NAME=mp3-player-production
S3_REGION=us-east-1
MAX_FILE_SIZE=52428800
```

### Step 5: Deploy

Railway will automatically deploy on push to main branch.

### Step 6: Run Migrations

1. Go to backend service
2. Click "Settings" > "Deploy"
3. Add deployment command: `npm run migrate`

Or use Railway CLI:

```bash
railway run npm run migrate
```

## Backend Deployment (Render)

### Step 1: Create Web Service

1. Go to [Render Dashboard](https://dashboard.render.com)
2. Click "New +" > "Web Service"
3. Connect your GitHub repository

### Step 2: Configure Service

- **Name**: mp3-player-backend
- **Environment**: Node
- **Region**: Choose closest to users
- **Branch**: main
- **Root Directory**: `backend`
- **Build Command**: `npm install && npm run build`
- **Start Command**: `npm start`

### Step 3: Add PostgreSQL Database

1. Click "New +" > "PostgreSQL"
2. Choose plan (free tier available)
3. Note the internal/external connection strings

### Step 4: Environment Variables

Add environment variables in service settings (same as Railway above).

Link database:

```
DATABASE_URL=${{postgres.DATABASE_URL}}
```

### Step 5: Deploy

Render will automatically deploy. Monitor logs for any errors.

## Database Setup

### Run Migrations

After deployment, run migrations:

**Railway:**
```bash
railway run npm run migrate
```

**Render:**
```bash
# Use Render Shell or add to build command
npm run migrate
```

### Seed Data (Optional)

For demo/staging environments:

```bash
railway run npm run seed
```

## Object Storage Setup (AWS S3)

### Step 1: Create S3 Bucket

1. Go to AWS S3 Console
2. Create new bucket (e.g., `mp3-player-production`)
3. Choose region closest to your users
4. Disable "Block all public access" (we'll use signed URLs)

### Step 2: Configure CORS

Add CORS policy to bucket:

```json
[
  {
    "AllowedHeaders": ["*"],
    "AllowedMethods": ["GET", "PUT", "POST", "DELETE"],
    "AllowedOrigins": ["https://your-frontend.vercel.app"],
    "ExposeHeaders": ["ETag"],
    "MaxAgeSeconds": 3000
  }
]
```

### Step 3: Create IAM User

1. Go to IAM > Users
2. Create user with programmatic access
3. Attach policy: `AmazonS3FullAccess` (or create custom policy)
4. Save Access Key ID and Secret Access Key

### Step 4: Configure Lifecycle Rules (Optional)

Set up lifecycle rules for temporary uploads:

- Delete incomplete multipart uploads after 1 day
- Transition old files to Glacier after 90 days (optional)

## Alternative: DigitalOcean Spaces

Cheaper alternative to S3:

1. Create Space in DO control panel
2. Generate API keys
3. Use S3-compatible configuration:

```bash
S3_ENDPOINT=https://nyc3.digitaloceanspaces.com
S3_REGION=us-east-1
S3_FORCE_PATH_STYLE=false
```

## DNS & Domain Configuration

### Vercel Frontend

Add DNS records for custom domain:

```
Type: A
Name: @
Value: 76.76.21.21

Type: CNAME
Name: www
Value: cname.vercel-dns.com
```

### Railway/Render Backend

Add DNS records for API subdomain:

```
Type: CNAME
Name: api
Value: your-app.railway.app (or render.com)
```

## SSL/TLS Certificates

Both Vercel and Railway/Render automatically provision SSL certificates via Let's Encrypt.

## Monitoring & Logging

### Application Logs

**Railway:**
```bash
railway logs
```

**Render:**
View logs in dashboard or use CLI

### Error Tracking (Sentry)

1. Create Sentry project
2. Add DSN to environment variables:

```
SENTRY_DSN=https://...@sentry.io/...
SENTRY_ENVIRONMENT=production
```

### Uptime Monitoring

Use services like:
- UptimeRobot
- Pingdom
- Better Uptime

Configure checks for:
- Frontend: `https://your-domain.com`
- Backend: `https://api.your-domain.com/health`

## Backup Strategy

### Database Backups

**Automated Backups:**
- Railway: Daily automatic backups (paid plans)
- Render: Point-in-time recovery (paid plans)

**Manual Backups:**
```bash
# Railway
railway run pg_dump > backup.sql

# Render (use connection string)
pg_dump $DATABASE_URL > backup.sql
```

### Storage Backups

Enable S3 versioning and cross-region replication for critical data.

## Scaling Considerations

### Horizontal Scaling

**Railway/Render:**
- Increase number of instances in dashboard
- Configure load balancing (automatic)

### Database Scaling

- Upgrade to larger instance
- Enable read replicas
- Implement connection pooling (PgBouncer)

### CDN (Optional)

Add CloudFlare in front of Vercel for:
- DDoS protection
- Caching
- Additional security

## CI/CD Pipeline

### GitHub Actions

Already configured in `.github/workflows/ci.yml`.

On push to `main`:
1. Run tests
2. Build frontend and backend
3. Deploy to Vercel (frontend)
4. Deploy to Railway/Render (backend)

### Deployment Hooks

Configure webhooks for:
- Successful deployments (notify Slack)
- Failed deployments (create issue)
- Post-deploy health checks

## Environment-Specific Configuration

### Staging Environment

Deploy staging branch separately:

**Frontend:**
- Vercel: Create preview deployment
- URL: `https://staging.your-domain.com`

**Backend:**
- Railway: Create separate project
- Database: Separate staging database

### Production Checklist

Before going live:

- [ ] All environment variables configured
- [ ] Database migrations run successfully
- [ ] SSL certificates active
- [ ] CORS configured correctly
- [ ] File upload limits set appropriately
- [ ] Rate limiting enabled
- [ ] Error tracking configured
- [ ] Monitoring and alerts set up
- [ ] Backup strategy in place
- [ ] DNS records configured
- [ ] Load testing performed
- [ ] Security audit completed

## Rollback Procedure

If deployment fails:

**Vercel:**
```bash
vercel rollback
```

**Railway:**
1. Go to Deployments
2. Select previous successful deployment
3. Click "Redeploy"

**Database:**
```bash
# Restore from backup
psql $DATABASE_URL < backup.sql
```

## Security Best Practices

1. **Environment Variables**: Never commit secrets to Git
2. **HTTPS Only**: Enforce HTTPS for all traffic
3. **CORS**: Restrict to specific origins
4. **Rate Limiting**: Protect against abuse
5. **JWT Secrets**: Use strong random strings (32+ characters)
6. **Database**: Use SSL connections
7. **File Uploads**: Validate and scan uploaded files
8. **Dependencies**: Regularly update and audit

## Cost Estimation

### Free Tier (Starter)

- Vercel: Free (hobby plan)
- Railway: $5/month credit (covers small apps)
- Database: Included in Railway
- Storage: AWS S3 free tier (5GB)

**Total**: ~$5-10/month

### Small Production (100 users)

- Vercel: $20/month (Pro)
- Railway: $20/month
- Database: Included
- Storage: ~$10/month (50GB)

**Total**: ~$50/month

### Medium Production (1000 users)

- Vercel: $20/month
- Railway: $50/month (or dedicated)
- Database: $25/month (dedicated)
- Storage: ~$50/month (200GB)

**Total**: ~$150/month

## Support & Troubleshooting

### Common Issues

**Issue**: CORS errors
- **Solution**: Check CORS_ORIGIN matches frontend URL

**Issue**: File upload fails
- **Solution**: Check S3 credentials and bucket permissions

**Issue**: Database connection refused
- **Solution**: Verify DATABASE_URL and network access

**Issue**: Slow API responses
- **Solution**: Add database indexes, enable caching

### Getting Help

- Check application logs
- Review environment variables
- Test endpoints with Postman
- Monitor database queries
- Check storage bucket access

## Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Railway Documentation](https://docs.railway.app)
- [Render Documentation](https://render.com/docs)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3)
