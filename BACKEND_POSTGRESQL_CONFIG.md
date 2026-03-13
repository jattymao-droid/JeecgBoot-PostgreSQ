# JeecgBoot 后端 PostgreSQL 配置适配指南

## 概述

JeecgBoot 后端已完全适配 PostgreSQL 数据库。本文档详细说明了所有配置更改和使用方法。

## 配置文件修改

### 1. 主配置文件 (application.yml)

**文件路径**: `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application.yml`

**修改内容**:
```yaml
spring:
  application:
    name: jeecg-system
  config:
    import: optional:classpath:config/application-liteflow.yml
  profiles:
    # PostgreSQL 适配配置 - 已适配 PostgreSQL 数据库
    # 可选值: postgresql (PostgreSQL), mysql (MySQL)
    # 默认使用 PostgreSQL，如需切换到 MySQL，改为: mysql
    active: postgresql
```

**说明**:
- 默认激活 `postgresql` 配置文件
- 可通过修改 `active` 值切换数据库
- 支持 `postgresql` 和 `mysql` 两种配置

### 2. PostgreSQL 配置文件 (application-postgresql.yml)

**文件路径**: `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml`

#### 2.1 数据库连接配置

```yaml
spring:
  datasource:
    dynamic:
      datasource:
        master:
          # PostgreSQL 数据库连接配置
          url: jdbc:postgresql://127.0.0.1:5432/jeecg-boot?stringtype=unspecified&useSSL=false&serverTimezone=Asia/Shanghai
          username: postgres
          password: mm5621528
          driver-class-name: org.postgresql.Driver
```

**参数说明**:
| 参数 | 值 | 说明 |
|------|-----|------|
| host | 127.0.0.1 | PostgreSQL 服务器地址 |
| port | 5432 | PostgreSQL 默认端口 |
| database | jeecg-boot | 数据库名称 |
| username | postgres | 数据库用户名 |
| password | mm5621528 | 数据库密码 |
| stringtype | unspecified | PostgreSQL 字符串类型处理 |
| useSSL | false | 是否使用 SSL 连接 |

#### 2.2 Quartz 定时任务配置

```yaml
spring:
  quartz:
    properties:
      org:
        quartz:
          jobStore:
            # PostgreSQL JDBC 驱动委托类
            driverDelegateClass: org.quartz.impl.jdbcjobstore.PostgreSQLDelegate
```

**重要**: 使用 `PostgreSQLDelegate` 而不是 `StdJDBCDelegate`

#### 2.3 Hibernate/JPA 配置

```yaml
spring:
  jpa:
    # PostgreSQL Hibernate 方言配置
    database-platform: org.hibernate.dialect.PostgreSQLDialect
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect
        format_sql: true
        use_sql_comments: true
```

**说明**:
- 使用 PostgreSQL 特定的 Hibernate 方言
- 启用 SQL 格式化和注释支持

#### 2.4 连接池配置

```yaml
spring:
  datasource:
    druid:
      # PostgreSQL 验证查询语句
      validationQuery: SELECT 1
      # 连接池参数
      initial-size: 5
      min-idle: 5
      maxActive: 1000
      maxWait: 60000
      timeBetweenEvictionRunsMillis: 60000
      minEvictableIdleTimeMillis: 300000
```

#### 2.5 AIRag 向量库配置

```yaml
jeecg:
  ai-rag:
    embed-store:
      host: 127.0.0.1
      port: 5432
      database: postgres
      user: postgres
      password: postgres
      table: embeddings
```

## 启动应用

### 方式 1: Maven 命令行

```bash
# 使用 PostgreSQL 配置启动
mvn clean install -DskipTests
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
```

### 方式 2: IDE 配置

#### IntelliJ IDEA
1. 打开 Run → Edit Configurations
2. 在 VM options 中添加: `-Dspring.profiles.active=postgresql`
3. 点击 Run

#### Eclipse
1. 右键项目 → Run As → Run Configurations
2. 在 Arguments 标签中，VM arguments 添加: `-Dspring.profiles.active=postgresql`
3. 点击 Run

### 方式 3: 修改配置文件

编辑 `application.yml`:
```yaml
spring:
  profiles:
    active: postgresql
```

### 方式 4: Docker 启动

```bash
# 使用 docker-compose 启动
docker-compose -f docker-compose.yml up

# 或指定 PostgreSQL 配置
docker run -e SPRING_PROFILES_ACTIVE=postgresql jeecg-boot:latest
```

## 数据库初始化

### 1. 创建数据库

```bash
# 使用 Python 脚本创建数据库
cd JeecgBoot
python import_postgresql_db.py
```

### 2. 验证数据库

```bash
# 验证数据库连接和表结构
python verify_database.py
```

### 3. 手动创建数据库

```sql
-- 使用 psql 连接 PostgreSQL
psql -U postgres -h 127.0.0.1

-- 创建数据库
CREATE DATABASE "jeecg-boot" ENCODING 'UTF8';

-- 连接到数据库
\c "jeecg-boot"

-- 导入 SQL 脚本
\i jeecg-boot/db/jeecgboot-postgresql.sql
```

## 多数据源配置

如需配置多个 PostgreSQL 数据源，修改 `application-postgresql.yml`:

```yaml
spring:
  datasource:
    dynamic:
      datasource:
        master:
          url: jdbc:postgresql://127.0.0.1:5432/jeecg-boot?stringtype=unspecified
          username: postgres
          password: mm5621528
          driver-class-name: org.postgresql.Driver
        # 添加第二个数据源
        slave:
          url: jdbc:postgresql://127.0.0.1:5432/jeecg-boot-slave?stringtype=unspecified
          username: postgres
          password: mm5621528
          driver-class-name: org.postgresql.Driver
```

## 性能优化建议

### 1. 连接池优化

```yaml
spring:
  datasource:
    druid:
      initial-size: 10        # 增加初始连接数
      min-idle: 10            # 增加最小空闲连接
      maxActive: 2000         # 增加最大活跃连接
      maxWait: 30000          # 减少等待时间
```

### 2. 查询优化

```yaml
mybatis-plus:
  configuration:
    # 启用 SQL 日志查看执行的 SQL
    log-impl: org.apache.ibatis.logging.stdout.StdOutImpl
```

### 3. 缓存配置

```yaml
spring:
  data:
    redis:
      database: 0
      host: 127.0.0.1
      port: 6379
      password: ''
      timeout: 2000ms
      jedis:
        pool:
          max-active: 8
          max-idle: 8
          min-idle: 0
```

## 常见问题

### Q1: 连接超时错误

**错误信息**: `Connection refused` 或 `timeout`

**解决方案**:
1. 检查 PostgreSQL 服务是否运行
2. 验证连接参数 (host, port, username, password)
3. 检查防火墙设置

```bash
# 测试连接
psql -U postgres -h 127.0.0.1 -d jeecg-boot
```

### Q2: 字符编码问题

**错误信息**: `character encoding mismatch`

**解决方案**:
1. 确保数据库使用 UTF-8 编码
2. 在连接字符串中添加: `?stringtype=unspecified`

```yaml
url: jdbc:postgresql://127.0.0.1:5432/jeecg-boot?stringtype=unspecified
```

### Q3: Quartz 定时任务失败

**错误信息**: `Quartz job store initialization failed`

**解决方案**:
1. 确保使用 `PostgreSQLDelegate`
2. 检查 QRTZ_* 表是否存在
3. 验证数据库权限

```yaml
driverDelegateClass: org.quartz.impl.jdbcjobstore.PostgreSQLDelegate
```

### Q4: 切换回 MySQL

**步骤**:
1. 修改 `application.yml`:
```yaml
spring:
  profiles:
    active: mysql
```

2. 确保 `application-mysql.yml` 存在并配置正确

3. 重启应用

## 数据库迁移

### 从 MySQL 迁移到 PostgreSQL

#### 方式 1: 使用 pgloader (推荐)

```bash
# 安装 pgloader
# macOS
brew install pgloader

# Linux
sudo apt-get install pgloader

# 执行迁移
pgloader mysql://root:password@localhost/jeecg-boot postgresql://postgres:mm5621528@localhost/jeecg-boot
```

#### 方式 2: 使用 Python 脚本

```bash
# 转换 SQL 脚本
python convert_mysql_to_postgresql.py jeecg-boot/db/jeecgboot-mysql-5.7.sql jeecg-boot/db/jeecgboot-postgresql.sql

# 导入到 PostgreSQL
python import_postgresql_db.py
```

#### 方式 3: 手动迁移

1. 导出 MySQL 数据
2. 转换 SQL 语法
3. 导入到 PostgreSQL

## 监控和日志

### 启用 SQL 日志

```yaml
logging:
  level:
    org.jeecg.modules.system.mapper: debug
    org.hibernate.SQL: debug
    org.hibernate.type.descriptor.sql.BasicBinder: trace
```

### 启用 Druid 监控

访问: `http://localhost:8080/jeecg-boot/druid/index.html`

用户名: `admin`
密码: `123456`

### 查看应用日志

```bash
# 查看实时日志
tail -f logs/jeecg-boot.log

# 搜索错误
grep ERROR logs/jeecg-boot.log
```

## 生产环境建议

### 1. 安全配置

```yaml
spring:
  datasource:
    dynamic:
      datasource:
        master:
          url: jdbc:postgresql://db-server:5432/jeecg-boot?stringtype=unspecified&useSSL=true&sslmode=require
          username: ${DB_USERNAME}
          password: ${DB_PASSWORD}
```

### 2. 备份策略

```bash
# 定期备份数据库
pg_dump -U postgres -h 127.0.0.1 jeecg-boot > backup_$(date +%Y%m%d).sql

# 恢复数据库
psql -U postgres -h 127.0.0.1 jeecg-boot < backup_20260311.sql
```

### 3. 性能监控

```yaml
management:
  endpoints:
    web:
      exposure:
        include: metrics,health,info,env
  metrics:
    export:
      prometheus:
        enabled: true
```

## 相关文件

- `application.yml` - 主配置文件
- `application-postgresql.yml` - PostgreSQL 配置文件
- `convert_mysql_to_postgresql.py` - SQL 转换工具
- `import_postgresql_db.py` - 数据库导入工具
- `verify_database.py` - 数据库验证工具

## 支持和帮助

- 查看 `POSTGRESQL_SETUP.md` 获取详细设置指南
- 查看 `POSTGRESQL_MIGRATION.md` 获取迁移技术细节
- 查看 `POSTGRESQL_ADAPTATION_STATUS.md` 获取适配状态

---

**配置状态**: ✓ 已完全适配 PostgreSQL
**最后更新**: 2026-03-11
**版本**: 1.0
