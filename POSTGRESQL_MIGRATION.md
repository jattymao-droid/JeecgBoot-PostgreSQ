# JeecgBoot PostgreSQL 迁移总结

## 概述

本项目已成功适配 PostgreSQL 数据库。以下是所有进行的改动和配置。

## 文件清单

### 新增文件

1. **convert_mysql_to_postgresql.py** - MySQL 到 PostgreSQL SQL 转换工具
   - 自动转换数据类型
   - 移除 MySQL 特定的语句
   - 转换函数和操作符
   - 添加 PostgreSQL 特定的设置

2. **init_postgresql_db.py** - PostgreSQL 数据库初始化脚本
   - 连接到 PostgreSQL
   - 创建 `jeecg-boot` 数据库
   - 导入转换后的 SQL 脚本
   - 提供详细的执行反馈

3. **requirements.txt** - Python 依赖文件
   - psycopg2-binary==2.9.9

4. **setup_postgresql.sh** - Linux/Mac 快速设置脚本
   - 自动执行所有设置步骤

5. **setup_postgresql.bat** - Windows 快速设置脚本
   - 自动执行所有设置步骤

6. **POSTGRESQL_SETUP.md** - 详细的设置指南
   - 前置条件
   - 分步骤说明
   - 常见问题解决
   - 性能优化建议

7. **jeecgboot-postgresql.sql** - 转换后的 PostgreSQL SQL 脚本
   - 从 MySQL 脚本自动转换生成

### 修改文件

1. **application-postgresql.yml** - PostgreSQL 配置文件
   - 更新数据库连接 URL: `jdbc:postgresql://127.0.0.1:5432/jeecg-boot`
   - 更新用户名: `postgres`
   - 更新密码: `mm5621528`
   - 驱动类: `org.postgresql.Driver`

## 快速开始

### 方式 1: 使用自动化脚本（推荐）

#### Linux/Mac:
```bash
chmod +x setup_postgresql.sh
./setup_postgresql.sh
```

#### Windows:
```cmd
setup_postgresql.bat
```

### 方式 2: 手动步骤

1. **安装 Python 依赖**
   ```bash
   pip install -r requirements.txt
   ```

2. **转换 SQL 文件**
   ```bash
   python convert_mysql_to_postgresql.py jeecg-boot/db/jeecgboot-mysql-5.7.sql jeecg-boot/db/jeecgboot-postgresql.sql
   ```

3. **初始化数据库**
   ```bash
   python init_postgresql_db.py
   ```

4. **构建项目**
   ```bash
   cd jeecg-boot
   mvn clean install -DskipTests
   ```

5. **运行应用**
   ```bash
   cd jeecg-boot/jeecg-module-system/jeecg-system-start
   mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
   ```

## 配置说明

### 数据库连接配置

文件: `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml`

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
```

### 激活 PostgreSQL 配置

三种方式选择其一：

**方式 1: 修改 application.yml**
```yaml
spring:
  profiles:
    active: postgresql
```

**方式 2: 启动参数**
```bash
java -jar app.jar --spring.profiles.active=postgresql
```

**方式 3: 环境变量**
```bash
export SPRING_PROFILES_ACTIVE=postgresql
java -jar app.jar
```

## 转换详情

### 数据类型映射

| MySQL | PostgreSQL | 说明 |
|-------|-----------|------|
| INT(n) | INTEGER | 整数类型 |
| BIGINT(n) | BIGINT | 大整数 |
| TINYINT(n) | SMALLINT | 小整数 |
| FLOAT(n,m) | REAL | 浮点数 |
| DOUBLE(n,m) | DOUBLE PRECISION | 双精度浮点 |
| DECIMAL(n,m) | NUMERIC(n,m) | 精确数值 |
| VARCHAR(n) | VARCHAR(n) | 可变长字符串 |
| CHAR(n) | CHAR(n) | 固定长字符串 |
| TEXT | TEXT | 文本 |
| LONGTEXT | TEXT | 长文本 |
| DATETIME | TIMESTAMP | 日期时间 |
| DATE | DATE | 日期 |
| TIME | TIME | 时间 |
| BLOB | BYTEA | 二进制数据 |
| JSON | JSONB | JSON 数据 |

### SQL 语句转换

| MySQL | PostgreSQL | 说明 |
|-------|-----------|------|
| SET NAMES utf8mb4 | (移除) | PostgreSQL 默认 UTF-8 |
| SET FOREIGN_KEY_CHECKS = 0 | (移除) | PostgreSQL 不需要 |
| USE database_name | (移除) | 在连接时指定数据库 |
| AUTO_INCREMENT | SERIAL | 自增序列 |
| ENGINE=InnoDB | (移除) | PostgreSQL 默认存储引擎 |
| CHARACTER SET utf8mb4 | (移除) | PostgreSQL 默认 UTF-8 |
| COLLATE utf8mb4_unicode_ci | (移除) | PostgreSQL 默认排序规则 |
| IFNULL() | COALESCE() | 空值处理函数 |

## 验证安装

### 1. 检查数据库连接

```bash
psql -U postgres -d jeecg-boot -c "SELECT version();"
```

### 2. 检查表是否创建

```bash
psql -U postgres -d jeecg-boot -c "\dt"
```

### 3. 检查数据是否导入

```bash
psql -U postgres -d jeecg-boot -c "SELECT COUNT(*) FROM sys_user;"
```

## 常见问题

### Q1: 连接失败 - "could not connect to server"

**A:** 
- 确保 PostgreSQL 服务正在运行
- 检查主机、端口、用户名和密码
- 检查防火墙设置

### Q2: 数据库已存在

**A:** 删除旧数据库后重新初始化
```bash
psql -U postgres -c "DROP DATABASE \"jeecg-boot\";"
python init_postgresql_db.py
```

### Q3: SQL 导入失败

**A:** 
- 检查 PostgreSQL 版本是否 >= 12
- 查看 `jeecgboot-postgresql.sql` 中的错误
- 某些复杂语句可能需要手动调整

### Q4: 应用启动失败

**A:**
- 确保 `application-postgresql.yml` 配置正确
- 检查 PostgreSQL 驱动是否在 pom.xml 中
- 查看应用日志获取详细错误

## 性能优化

1. **创建索引**
   ```sql
   CREATE INDEX idx_user_id ON sys_user(id);
   ```

2. **更新统计信息**
   ```sql
   ANALYZE;
   ```

3. **配置连接池**
   - 在 `application-postgresql.yml` 中调整 `initial-size`, `min-idle`, `maxActive`

4. **查询优化**
   ```sql
   EXPLAIN ANALYZE SELECT * FROM sys_user WHERE id = '123';
   ```

## 备份和恢复

### 备份
```bash
pg_dump -U postgres -d jeecg-boot -f backup.sql
```

### 恢复
```bash
psql -U postgres -d jeecg-boot -f backup.sql
```

## 后续维护

1. **定期备份**: 建议每天备份一次
2. **监控性能**: 使用 `pg_stat_statements` 监控慢查询
3. **更新统计**: 定期运行 `ANALYZE` 更新统计信息
4. **清理日志**: 定期清理 PostgreSQL 日志文件

## 参考资源

- [PostgreSQL 官方文档](https://www.postgresql.org/docs/)
- [psycopg2 文档](https://www.psycopg.org/docs/)
- [JeecgBoot 官方文档](https://jeecg.com/)
- [MySQL 到 PostgreSQL 迁移指南](https://wiki.postgresql.org/wiki/Migration_from_MySQL_to_PostgreSQL)

## 支持

如有问题，请参考 `POSTGRESQL_SETUP.md` 中的详细说明或查看应用日志。

---

**最后更新**: 2026-03-11
**版本**: 1.0
