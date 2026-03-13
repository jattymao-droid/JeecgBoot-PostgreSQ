# JeecgBoot PostgreSQL 适配指南

本文档说明如何将 JeecgBoot 项目从 MySQL 适配到 PostgreSQL 数据库。

## 前置条件

- PostgreSQL 12+ 已安装并运行
- Python 3.7+ 已安装
- JeecgBoot 项目已克隆到本地

## 步骤 1: 安装 Python 依赖

```bash
pip install -r requirements.txt
```

## 步骤 2: 转换 SQL 文件

运行转换脚本将 MySQL SQL 文件转换为 PostgreSQL 兼容格式：

```bash
python convert_mysql_to_postgresql.py jeecg-boot/db/jeecgboot-mysql-5.7.sql jeecg-boot/db/jeecgboot-postgresql.sql
```

这将生成 `jeecgboot-postgresql.sql` 文件。

## 步骤 3: 初始化 PostgreSQL 数据库

运行初始化脚本创建数据库并导入 SQL 脚本：

```bash
python init_postgresql_db.py
```

脚本将：
1. 连接到 PostgreSQL
2. 创建 `jeecg-boot` 数据库
3. 导入转换后的 SQL 脚本

## 步骤 4: 配置应用

### 方式 A: 使用配置文件（推荐）

编辑 `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application.yml`：

```yaml
spring:
  application:
    name: jeecg-system
  config:
    import: optional:classpath:config/application-liteflow.yml
  profiles:
    active: postgresql
```

### 方式 B: 使用启动参数

```bash
java -jar jeecg-system-start.jar -Dspring.profiles.active=postgresql
```

### 方式 C: 使用环境变量

```bash
export SPRING_PROFILES_ACTIVE=postgresql
java -jar jeecg-system-start.jar
```

## 步骤 5: 验证配置

检查 PostgreSQL 配置文件 `application-postgresql.yml` 中的数据库连接信息：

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

## 步骤 6: 构建和运行

### 使用 Maven 构建

```bash
cd jeecg-boot
mvn clean install -DskipTests
```

### 运行应用

```bash
cd jeecg-boot/jeecg-module-system/jeecg-system-start
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
```

或者直接运行 JAR：

```bash
java -jar target/jeecg-system-start-3.9.1.jar --spring.profiles.active=postgresql
```

## 转换说明

### 数据类型转换

| MySQL | PostgreSQL |
|-------|-----------|
| INT(n) | INTEGER |
| BIGINT(n) | BIGINT |
| TINYINT(n) | SMALLINT |
| FLOAT(n,m) | REAL |
| DOUBLE(n,m) | DOUBLE PRECISION |
| DECIMAL(n,m) | NUMERIC(n,m) |
| VARCHAR(n) | VARCHAR(n) |
| CHAR(n) | CHAR(n) |
| TEXT | TEXT |
| LONGTEXT | TEXT |
| DATETIME | TIMESTAMP |
| DATE | DATE |
| TIME | TIME |
| BLOB | BYTEA |
| JSON | JSONB |

### 语句转换

- `SET NAMES utf8mb4` → 移除（PostgreSQL 默认 UTF-8）
- `SET FOREIGN_KEY_CHECKS = 0` → 移除
- `USE database_name` → 移除
- `AUTO_INCREMENT` → `SERIAL`
- `ENGINE=InnoDB` → 移除
- `CHARACTER SET utf8mb4` → 移除
- `COLLATE utf8mb4_unicode_ci` → 移除
- `IFNULL()` → `COALESCE()`

## 常见问题

### 1. 连接失败

**问题**: `psycopg2.OperationalError: could not connect to server`

**解决方案**:
- 确保 PostgreSQL 服务正在运行
- 检查主机、端口、用户名和密码是否正确
- 检查防火墙设置

### 2. 数据库已存在

**问题**: 初始化脚本提示数据库已存在

**解决方案**:
- 如果需要重新初始化，先删除旧数据库：
  ```bash
  psql -U postgres -c "DROP DATABASE \"jeecg-boot\";"
  ```
- 然后重新运行初始化脚本

### 3. SQL 导入失败

**问题**: 某些 SQL 语句执行失败

**解决方案**:
- 检查转换后的 SQL 文件是否有语法错误
- 某些复杂的 MySQL 特定语句可能需要手动调整
- 查看 `jeecgboot-postgresql.sql` 文件中的注释

### 4. 应用启动失败

**问题**: 应用无法连接到数据库

**解决方案**:
- 确保 `application-postgresql.yml` 中的连接信息正确
- 检查 PostgreSQL 驱动是否已添加到依赖中（已在 pom.xml 中）
- 查看应用日志获取详细错误信息

## 手动调整

某些 MySQL 特定的功能可能需要手动调整：

### 1. 自增 ID

MySQL:
```sql
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  ...
);
```

PostgreSQL:
```sql
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  ...
);
```

### 2. 字符集和排序规则

MySQL 中的字符集和排序规则在 PostgreSQL 中通常不需要指定，因为 PostgreSQL 使用 UTF-8 作为默认编码。

### 3. 时间戳默认值

MySQL:
```sql
CREATE TABLE logs (
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  ...
);
```

PostgreSQL:
```sql
CREATE TABLE logs (
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ...
);
```

## 性能优化建议

1. **创建索引**: 确保所有外键和常用查询字段都有索引
2. **统计信息**: 运行 `ANALYZE` 命令更新统计信息
3. **连接池**: 配置适当的数据库连接池大小
4. **查询优化**: 使用 `EXPLAIN` 分析慢查询

## 备份和恢复

### 备份数据库

```bash
pg_dump -U postgres -d jeecg-boot -f jeecg-boot-backup.sql
```

### 恢复数据库

```bash
psql -U postgres -d jeecg-boot -f jeecg-boot-backup.sql
```

## 参考资源

- [PostgreSQL 官方文档](https://www.postgresql.org/docs/)
- [psycopg2 文档](https://www.psycopg.org/docs/)
- [JeecgBoot 官方文档](https://jeecg.com/)

## 支持

如有问题，请：
1. 检查本文档中的常见问题部分
2. 查看应用日志获取详细错误信息
3. 参考 PostgreSQL 和 JeecgBoot 的官方文档
