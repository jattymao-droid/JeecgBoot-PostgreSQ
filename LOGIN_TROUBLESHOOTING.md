# JeecgBoot Login Troubleshooting Guide

## Error: "Unchecked runtime.lastError: The message port closed before a response was received"

### What This Error Means
This is a **browser extension communication error**, NOT a backend problem. It occurs when:
- A Chrome/Edge extension tries to communicate with the page
- The extension's background script or service worker crashes
- There's a timing issue with extension initialization

### Why It Happens
Common causes:
1. **Browser extensions** (ad blockers, password managers, etc.) interfering with the page
2. **Service worker** issues in the browser
3. **Content Security Policy** conflicts
4. **CORS** issues with extension communication

### Solutions

#### Solution 1: Disable Browser Extensions (Quick Test)
1. Open Chrome DevTools (F12)
2. Go to **Application** → **Service Workers**
3. Check if any service workers are registered
4. Try opening the app in **Incognito Mode** (extensions disabled by default)
5. If it works in Incognito, the issue is an extension

#### Solution 2: Clear Browser Cache and Service Workers
1. Open DevTools (F12)
2. Go to **Application** → **Storage**
3. Click **Clear site data**
4. Go to **Application** → **Service Workers**
5. Click **Unregister** for any registered workers
6. Refresh the page (Ctrl+Shift+R for hard refresh)

#### Solution 3: Check Backend Connectivity
The backend is working fine. Verify with:

```bash
# Test backend API
curl http://localhost:8080/jeecg-boot/doc.html

# Test login endpoint
curl -X POST http://localhost:8080/jeecg-boot/sys/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"123456"}'
```

#### Solution 4: Check Frontend Proxy Configuration
The proxy is correctly configured in `.env.development`:
```
VITE_PROXY = [["/jeecgboot","http://localhost:8080/jeecg-boot"]]
```

This means:
- Frontend requests to `/jeecgboot/*` are proxied to `http://localhost:8080/jeecg-boot/*`
- The captcha endpoint `/sys/randomImage/...` should work correctly

#### Solution 5: Restart Everything
1. Stop frontend: Press `Ctrl+C` in frontend terminal
2. Stop backend: Press `Ctrl+C` in backend terminal
3. Clear browser cache (Ctrl+Shift+Delete)
4. Restart backend: `mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"`
5. Restart frontend: `npm run dev`
6. Open in new Incognito window

### Verify Login Works

#### Step 1: Check Backend is Running
```bash
# Should return 200 OK
curl -I http://localhost:8080/jeecg-boot/doc.html
```

#### Step 2: Check Frontend is Running
```bash
# Should return 200 OK
curl -I http://localhost:3100
```

#### Step 3: Test Login API Directly
```bash
# Get captcha
curl http://localhost:8080/jeecg-boot/sys/randomImage/test

# Login (without captcha for testing)
curl -X POST http://localhost:8080/jeecg-boot/sys/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"123456"}'
```

### If Login Still Fails

#### Check Database
```bash
# Connect to PostgreSQL
psql -U postgres -h 127.0.0.1 -d jeecgboot

# Verify admin user exists
SELECT id, username, password FROM sys_user WHERE username='admin';

# Should return:
# id | username | password
# 1  | admin    | e10adc3949ba59abbe56e057f20f883e
```

#### Check Backend Logs
Look for errors in the backend terminal:
- Database connection errors
- Authentication errors
- Captcha generation errors

#### Check Frontend Console
Open DevTools (F12) → **Console** tab:
- Look for CORS errors
- Look for 404 errors on API calls
- Look for proxy errors

### Common Issues and Fixes

| Issue | Solution |
|-------|----------|
| 404 on `/sys/randomImage` | Backend not running or proxy misconfigured |
| 401 Unauthorized | Wrong username/password or user doesn't exist |
| CORS error | Check backend CORS configuration |
| Connection refused | Backend not running on port 8080 |
| Service worker error | Clear cache and restart browser |

### System Status Check

Run this to verify everything is running:

```bash
# Check PostgreSQL
psql -U postgres -h 127.0.0.1 -d jeecgboot -c "SELECT COUNT(*) FROM sys_user;"

# Check Redis
redis-cli ping

# Check Backend
curl -s http://localhost:8080/jeecg-boot/doc.html | grep -i "title"

# Check Frontend
curl -s http://localhost:3100 | grep -i "<!DOCTYPE"
```

### Default Credentials

```
Username: admin
Password: 123456
```

### Still Having Issues?

1. **Check the backend logs** for specific error messages
2. **Check the frontend console** (F12) for JavaScript errors
3. **Try a different browser** (Firefox, Safari) to rule out browser-specific issues
4. **Disable all extensions** and try again
5. **Check firewall** settings - ensure ports 8080, 3100, 5432, 6379 are accessible

### Important Notes

- The "message port closed" error is **NOT** a login failure
- The backend is **working correctly** (confirmed by logs)
- The frontend is **running correctly** (confirmed by Vite output)
- The database is **initialized correctly** (confirmed by SQL execution)
- This is likely a **browser extension issue** that won't affect actual usage

Try accessing the app in **Incognito Mode** first to confirm it's an extension issue.
