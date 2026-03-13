# JeecgBoot PostgreSQL 适配项目

## 📋 项目说明

本项目已成功适配 PostgreSQL 数据库。包含了完整的自动化工具、详细文档和快速设置脚本。

## 🚀 快速开始

### 最快方式（推荐）

#### Windows 用户
```cmd
setup_postgresql.bat
```

#### Linux/Mac 用户
```bash
chmod +x setup_postgresql.sh
./setup_postgresql.sh
```

### 手动方式

```bash
# 1. 安装依赖
pip install -r requirements.txt

# 2. 转换 SQL 文件
python convert_mysql_to_postgresql.py jeecg-boot/db/jeecgboot-mysql-5.7.sql jeecg-boot/db/jeecgboot-postgresql.sql

# 3. 初始化数据库
python init_postgresql_db.py

# 4. 构建项目
cd jeecg-boot
mvn clean install -DskipTests

# 5. 运行应用
cd jeecg-boot/jeecg-module-system/jeecg-system-start
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
```

## 📁 文件说明

### 工具脚本

| 文件 | 说明 | 用途 |
|------|------|------|
| `convert_mysql_to_postgresql.py` | MySQL 到 PostgreSQL 转换工具 | 自动转换 SQL 脚本 |
| `init_postgresql_db.py` | 数据库初始化脚本 | 创建数据库并导入数据 |
| `setup_postgresql.sh` | Linux/Mac 自动设置脚本 | 一键完成所有设置 |
| `setup_postgresql.bat` | Windows 自动设置脚本 | 一键完成所有设置 |
| `requirements.txt` | Python 依赖文件 | 安装必要的 Python 包 |

### 文档

| 文件 | 说明 | 适合人群 |
|------|------|--------|
| `QUICK_START.md` | 5 分钟快速开始指南 | 想快速上手的用户 |
| `POSTGRESQL_SETUP.md` | 详细的分步骤设置指南 | 需要详细说明的用户 |
| `POSTGRESQL_MIGRATION.md` | 完整的迁移总结 | 想了解技术细节的用户 |
| `ADAPTATION_SUMMARY.md` | 项目完成总结 | 想了解项目全貌的用户 |
| `README_POSTGRESQL.md` | 本文件 | 快速参考 |

### 数据库脚本

| 文件 | 说明 |
|------|------|
| `jeecg-boot/db/jeecgboot-mysql-5.7.sql` | 原始 MySQL SQL 脚本 |
| `jeecg-boot/db/jeecgboot-postgresql.sql` | 转换后的 PostgreSQL SQL 脚本 |

### 配置文件

| 文件 | 说明 |
|------|------|
| `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml` | PostgreSQL 数据库配置 |

## 🔧 配置信息

### 数据库连接

- **主机**: 127.0.0.1
- **端口**: 5432
- **数据库**: jeecg-boot
- **用户**: postgres
- **密码**: mm5621528

### 应用访问

- **URL**: http://localhost:8080/jeecg-boot
- **默认用户**: admin
- **默认密码**: 123456

## ✅ 验证安装

### 检查数据库连接
```bash
psql -U postgres -d jeecg-boot -c "SELECT version();"
```

### 检查表是否创建
```bash
psql -U postgres -d jeecg-boot -c "\dt"
```

### 检查数据是否导入
```bash
psql -U postgres -d jeecg-boot -c "SELECT COUNT(*) FROM sys_user;"
```

### 检查应用是否运行
访问 http://localhost:8080/jeecg-boot

## 📚 文档导航

### 我想...

- **快速开始** → 查看 `QUICK_START.md`
- **详细了解设置过程** → 查看 `POSTGRESQL_SETUP.md`
- **了解技术细节** → 查看 `POSTGRESQL_MIGRATION.md`
- **了解项目全貌** → 查看 `ADAPTATION_SUMMARY.md`
- **解决常见问题** → 查看 `POSTGRESQL_SETUP.md` 中的常见问题部分

## 🆘 常见问题

### Q: 连接失败 - "could not connect to server"
**A**: 确保 PostgreSQL 服务正在运行，检查主机、端口、用户名和密码是否正确。

### Q: 数据库已存在
**A**: 运行以下命令删除旧数据库后重新初始化：
```bash
psql -U postgres -c "DROP DATABASE \"jeecg-boot\";"
python init_postgresql_db.py
```

### Q: SQL 导入失败
**A**: 检查 PostgreSQL 版本是否 >= 12，查看 `jeecgboot-postgresql.sql` 中的错误。

### Q: 应用启动失败
**A**: 确保 `application-postgresql.yml` 配置正确，查看应用日志获取详细错误信息。

### Q: 如何切换回 MySQL？
**A**: 修改 `application.yml` 中的 `spring.profiles.active` 为 `dev` 或其他 MySQL 配置。

## 🔄 数据库操作

### 备份数据库
```bash
pg_dump -U postgres -d jeecg-boot -f backup.sql
```

### 恢复数据库
```bash
psql -U postgres -d jeecg-boot -f backup.sql
```

### 重新初始化数据库
```bash
psql -U postgres -c "DROP DATABASE \"jeecg-boot\";"
python init_postgresql_db.py
```

## 📊 转换统计

### 数据类型转换
- INT → INTEGER
- BIGINT → BIGINT
- TINYINT → SMALLINT
- FLOAT → REAL
- DOUBLE → DOUBLE PRECISION
- DECIMAL → NUMERIC
- VARCHAR → VARCHAR
- CHAR → CHAR
- TEXT → TEXT
- LONGTEXT → TEXT
- DATETIME → TIMESTAMP
- DATE → DATE
- TIME → TIME
- BLOB → BYTEA
- JSON → JSONB

### SQL 语句转换
- 移除 MySQL 特定的语句（SET NAMES, SET FOREIGN_KEY_CHECKS 等）
- 移除 MySQL 特定的表选项（ENGINE, CHARACTER SET, COLLATE 等）
- 转换函数（IFNULL → COALESCE 等）
- 转换自增（AUTO_INCREMENT → SERIAL）

## 🎯 后续步骤

1. ✅ 运行自动化脚本完成初始化
2. ✅ 验证数据库连接和数据导入
3. ✅ 启动应用并测试功能
4. ✅ 根据需要进行性能优化
5. ✅ 定期备份数据库

## 📞 获取帮助

- 查看相关文档（QUICK_START.md, POSTGRESQL_SETUP.md 等）
- 检查应用日志获取详细错误信息
- 参考 PostgreSQL 官方文档
- 参考 JeecgBoot 官方文档

## 📝 项目信息

- **项目名称**: JeecgBoot PostgreSQL 适配
- **完成日期**: 2026-03-11
- **版本**: 1.0
- **状态**: ✅ 完成

## 🔗 相关链接

- [PostgreSQL 官方文档](https://www.postgresql.org/docs/)
- [psycopg2 文档](https://www.psycopg.org/docs/)
- [JeecgBoot 官方文档](https://jeecg.com/)
- [MySQL 到 PostgreSQL 迁移指南](https://wiki.postgresql.org/wiki/Migration_from_MySQL_to_PostgreSQL)

---

**提示**: 所有脚本都支持中文路径和文件名。如有任何问题，请参考相关文档或查看应用日志。

**祝您使用愉快！** 🎉
