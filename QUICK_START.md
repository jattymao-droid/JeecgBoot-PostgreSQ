# JeecgBoot Quick Start Guide

## 🚀 System is Ready!

All services are running and the system is ready to use.

## 📱 Access the Application

**Frontend**: http://localhost:3100

## 🔐 Login Credentials

```
Username: admin
Password: 123456
```

## ✅ Verify Services

All services should be running:

```bash
# Check PostgreSQL
psql -U postgres -h 127.0.0.1 -d jeecgboot -c "SELECT COUNT(*) FROM sys_user;"

# Check Redis
redis-cli ping

# Check Backend
curl http://localhost:8080/jeecg-boot/doc.html

# Check Frontend
curl http://localhost:3100
```

## 🔧 Service Management

### Start Services (if not running)

**PostgreSQL**:
```bash
# Windows
pg_ctl -D "C:\Program Files\PostgreSQL\data" start

# Linux/Mac
brew services start postgresql
```

**Redis**:
```bash
# Windows
redis-server

# Linux/Mac
redis-server
```

**Backend**:
```bash
cd JeecgBoot/jeecg-boot/jeecg-module-system/jeecg-system-start
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
```

**Frontend**:
```bash
cd JeecgBoot/jeecgboot-vue3
npm run dev
```

### Stop Services

Press `Ctrl+C` in each terminal window.

## 🐛 Troubleshooting

### Login Not Working
1. Clear browser cache: Ctrl+Shift+Delete
2. Hard refresh: Ctrl+Shift+R
3. Try Incognito Mode: Ctrl+Shift+N
4. Check backend logs for errors

### Service Not Running
1. Check if port is in use: `netstat -an | grep LISTEN`
2. Check process: `ps aux | grep -E "redis|java|npm"`
3. Restart the service

### Database Connection Error
1. Verify PostgreSQL is running
2. Check connection: `psql -U postgres -h 127.0.0.1 -d jeecgboot`
3. Check database exists: `psql -U postgres -l | grep jeecgboot`

## 📚 Documentation

- **Full Setup Guide**: `SETUP_COMPLETE.md`
- **Login Guide**: `LOGIN_READY.md`
- **Troubleshooting**: `LOGIN_TROUBLESHOOTING.md`
- **System Status**: `SYSTEM_STATUS_VERIFIED.md`
- **API Docs**: http://localhost:8080/jeecg-boot/doc.html

## 🗄️ Database Access

**Connection Details**:
- Host: 127.0.0.1
- Port: 5432
- Database: jeecgboot
- User: postgres
- Password: mm5621528

**Tools**:
- psql: `psql -U postgres -h 127.0.0.1 -d jeecgboot`
- pgAdmin: http://localhost:5050 (if installed)
- DBeaver: Configure connection manually

## 📊 System Status

| Component | Status | URL |
|-----------|--------|-----|
| Frontend | ✓ Running | http://localhost:3100 |
| Backend | ✓ Running | http://localhost:8080/jeecg-boot |
| PostgreSQL | ✓ Running | 127.0.0.1:5432 |
| Redis | ✓ Running | 127.0.0.1:6379 |

## 🎯 Next Steps

1. Open http://localhost:3100
2. Login with admin/123456
3. Explore the dashboard
4. Check user management
5. Configure system settings

## ⚡ Performance Tips

- First load may take 5-10 seconds (Vite dev server)
- Clear browser cache if pages load slowly
- Use Incognito Mode to avoid extension conflicts
- Check backend logs for performance issues

## 🔒 Security Notes

- Change default admin password in production
- Configure Redis authentication in production
- Enable CORS restrictions in production
- Enable captcha in production
- Use HTTPS in production

## 📞 Support

If you encounter issues:
1. Check the troubleshooting guide
2. Review backend logs
3. Check frontend console (F12)
4. Verify all services are running
5. Try restarting all services

---

**Status**: ✓ Ready to use
**Last Updated**: 2026-03-12
**Version**: JeecgBoot 3.9.1
