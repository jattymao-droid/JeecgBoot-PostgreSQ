# PostgreSQL 快速参考指南

## 快速启动

### 1. 启动 PostgreSQL 服务

```bash
# macOS (使用 Homebrew)
brew services start postgresql

# Linux (使用 systemctl)
sudo systemctl start postgresql

# Windows (使用 Services)
# 在服务管理器中启动 PostgreSQL 服务
```

### 2. 创建数据库

```bash
# 使用 Python 脚本（推荐）
cd JeecgBoot
python import_postgresql_db.py

# 或手动创建
psql -U postgres -h 127.0.0.1
CREATE DATABASE "jeecg-boot" ENCODING 'UTF8';
```

### 3. 启动 JeecgBoot 应用

```bash
# 方式 1: Maven
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"

# 方式 2: IDE (添加 VM 参数)
-Dspring.profiles.active=postgresql

# 方式 3: 修改配置文件
# 编辑 application.yml，设置 active: postgresql
```

## 配置速查表

| 配置项 | 值 | 说明 |
|--------|-----|------|
| 数据库类型 | PostgreSQL | - |
| 主机 | 127.0.0.1 | 本地开发环境 |
| 端口 | 5432 | PostgreSQL 默认端口 |
| 数据库名 | jeecg-boot | - |
| 用户名 | postgres | 默认超级用户 |
| 密码 | mm5621528 | 本地开发密码 |
| 驱动类 | org.postgresql.Driver | - |
| Hibernate 方言 | PostgreSQLDialect | - |
| Quartz 委托 | PostgreSQLDelegate | 重要！ |

## 常用命令

### PostgreSQL 连接

```bash
# 连接到 PostgreSQL
psql -U postgres -h 127.0.0.1

# 连接到特定数据库
psql -U postgres -h 127.0.0.1 -d jeecg-boot

# 执行 SQL 文件
psql -U postgres -h 127.0.0.1 -d jeecg-boot -f script.sql
```

### 数据库操作

```sql
-- 列出所有数据库
\l

-- 连接到数据库
\c jeecg-boot

-- 列出所有表
\dt

-- 查看表结构
\d table_name

-- 查看表数据
SELECT * FROM table_name LIMIT 10;

-- 备份数据库
pg_dump -U postgres jeecg-boot > backup.sql

-- 恢复数据库
psql -U postgres jeecg-boot < backup.sql
```

### 应用启动

```bash
# 清理并编译
mvn clean install -DskipTests

# 启动应用（PostgreSQL）
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"

# 启动应用（MySQL）
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=mysql"

# 查看应用日志
tail -f logs/jeecg-boot.log
```

## 验证配置

### 1. 检查数据库连接

```bash
# 运行验证脚本
python verify_database.py

# 输出示例:
# [OK] Total tables: 0
# [OK] Tables created:
# [CHECK] Key tables:
#   - sys_user: NOT FOUND
```

### 2. 检查应用启动

```bash
# 查看应用日志
tail -f logs/jeecg-boot.log

# 查找关键信息
grep "Started" logs/jeecg-boot.log
grep "ERROR" logs/jeecg-boot.log
```

### 3. 访问应用

```
http://localhost:8080/jeecg-boot
```

## 故障排查

### 连接失败

```bash
# 检查 PostgreSQL 是否运行
psql -U postgres -h 127.0.0.1 -c "SELECT 1"

# 检查防火墙
sudo ufw allow 5432/tcp

# 检查配置文件
cat application-postgresql.yml | grep -A 5 "datasource"
```

### 启动失败

```bash
# 查看详细错误
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql" -X

# 检查日志
tail -100 logs/jeecg-boot.log | grep ERROR
```

### 数据库表不存在

```bash
# 重新导入数据库
python drop_database.py
python import_postgresql_db.py

# 验证表
python verify_database.py
```

## 性能优化

### 连接池调优

```yaml
# application-postgresql.yml
spring:
  datasource:
    druid:
      initial-size: 10
      min-idle: 10
      maxActive: 2000
```

### 查询优化

```yaml
# 启用 SQL 日志
mybatis-plus:
  configuration:
    log-impl: org.apache.ibatis.logging.stdout.StdOutImpl
```

### 缓存配置

```yaml
# Redis 缓存
spring:
  data:
    redis:
      host: 127.0.0.1
      port: 6379
```

## 文件位置

| 文件 | 位置 |
|------|------|
| 主配置 | `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application.yml` |
| PostgreSQL 配置 | `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml` |
| MySQL 配置 | `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-mysql.yml` |
| SQL 脚本 | `jeecg-boot/db/jeecgboot-postgresql.sql` |
| 转换工具 | `convert_mysql_to_postgresql.py` |
| 导入工具 | `import_postgresql_db.py` |

## 切换数据库

### 从 PostgreSQL 切换到 MySQL

1. 修改 `application.yml`:
```yaml
spring:
  profiles:
    active: mysql
```

2. 重启应用

### 从 MySQL 切换到 PostgreSQL

1. 修改 `application.yml`:
```yaml
spring:
  profiles:
    active: postgresql
```

2. 重启应用

## 监控和调试

### Druid 监控

```
URL: http://localhost:8080/jeecg-boot/druid/index.html
用户名: admin
密码: 123456
```

### 应用健康检查

```
URL: http://localhost:8080/jeecg-boot/actuator/health
```

### 应用指标

```
URL: http://localhost:8080/jeecg-boot/actuator/metrics
```

## 常见错误

| 错误 | 原因 | 解决方案 |
|------|------|---------|
| Connection refused | PostgreSQL 未运行 | 启动 PostgreSQL 服务 |
| Authentication failed | 用户名/密码错误 | 检查配置文件 |
| Database does not exist | 数据库未创建 | 运行 `import_postgresql_db.py` |
| Table does not exist | 表未创建 | 检查 SQL 导入是否成功 |
| Quartz job failed | Quartz 配置错误 | 检查 `driverDelegateClass` 是否为 `PostgreSQLDelegate` |

## 相关文档

- 详细配置: `BACKEND_POSTGRESQL_CONFIG.md`
- 设置指南: `POSTGRESQL_SETUP.md`
- 迁移指南: `POSTGRESQL_MIGRATION.md`
- 适配状态: `POSTGRESQL_ADAPTATION_STATUS.md`

---

**快速参考版本**: 1.0
**最后更新**: 2026-03-11
