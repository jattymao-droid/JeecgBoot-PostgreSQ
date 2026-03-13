# JeecgBoot PostgreSQL 版本

> 基于 JeecgBoot 的 PostgreSQL 数据库适配版本，完整支持 PostgreSQL 数据库

[![License](https://img.shields.io/badge/license-Apache%202-blue.svg)](https://www.apache.org/licenses/LICENSE-2.0)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-13%2B-blue.svg)](https://www.postgresql.org/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.7.x-green.svg)](https://spring.io/projects/spring-boot)
[![Vue3](https://img.shields.io/badge/Vue-3.x-brightgreen.svg)](https://v3.vuejs.org/)

## 🎯 项目特色

- ✅ **完整的 PostgreSQL 支持**：所有 SQL 语句已适配 PostgreSQL 语法
- ✅ **Flyway 数据库迁移**：自动化数据库版本管理
- ✅ **开箱即用**：提供完整的初始化脚本和配置
- ✅ **登录功能验证**：密码加密、用户认证完全正常
- ✅ **详细文档**：包含完整的配置和部署文档

## 📋 主要改动

### 数据库层面
- 所有 MySQL 特有语法转换为 PostgreSQL 语法
- 字段类型适配（datetime → timestamp, text → varchar 等）
- 序列（Sequence）替代自增主键
- 函数和存储过程适配
- 索引和约束优化

### 应用层面
- MyBatis XML 映射文件 PostgreSQL 适配
- Flyway 迁移脚本完整支持
- 配置文件优化（application-postgresql.yml）
- 密码加密算法验证通过

## 🚀 快速开始

### 环境要求

- JDK 1.8+
- PostgreSQL 13+
- Node.js 16+
- Maven 3.6+

### 1. 数据库准备

```bash
# 创建数据库
createdb -U postgres jeecg-boot

# 或使用 psql
psql -U postgres
CREATE DATABASE "jeecg-boot" ENCODING 'UTF8';
```

### 2. 初始化数据库

```bash
# 使用 Python 脚本初始化（推荐）
python init_postgresql_db.py

# 或手动执行 SQL
psql -U postgres -d jeecg-boot -f jeecg-boot/db/jeecgboot-postgresql.sql
```

### 3. 配置后端

编辑 `jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application.yml`：

```yaml
spring:
  profiles:
    active: postgresql  # 使用 PostgreSQL 配置

# 在 application-postgresql.yml 中配置数据库连接
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/jeecg-boot
    username: postgres
    password: your_password
```

### 4. 启动后端

```bash
cd jeecg-boot/jeecg-module-system/jeecg-system-start
mvn clean install
mvn spring-boot:run
```

### 5. 启动前端

```bash
cd jeecgboot-vue3
pnpm install
pnpm dev
```

### 6. 访问系统

- 前端地址：http://localhost:3100
- 后端地址：http://localhost:8080
- 默认账号：admin / 123456

## 📚 详细文档

- [PostgreSQL 配置指南](BACKEND_POSTGRESQL_CONFIG.md)
- [数据库迁移说明](POSTGRESQL_MIGRATION.md)
- [快速参考](POSTGRESQL_QUICK_REFERENCE.md)
- [登录问题排查](LOGIN_TROUBLESHOOTING.md)
- [完整适配总结](ADAPTATION_SUMMARY.md)

## 🔧 辅助工具脚本

项目包含多个 Python 辅助脚本：

- `init_postgresql_db.py` - 数据库初始化
- `convert_mysql_to_postgresql.py` - MySQL 到 PostgreSQL 转换
- `check_tables.py` - 数据库表结构检查
- `test_full_login_flow.py` - 登录功能测试
- 更多脚本请查看项目根目录

## 🗂️ 项目结构

```
JeecgBoot/
├── jeecg-boot/                          # 后端代码
│   ├── jeecg-module-system/            # 系统模块
│   │   └── jeecg-system-start/         # 启动模块
│   │       └── src/main/resources/
│   │           ├── application-postgresql.yml
│   │           └── flyway/sql/postgresql/  # Flyway 迁移脚本
│   └── db/
│       └── jeecgboot-postgresql.sql    # 完整数据库脚本
├── jeecgboot-vue3/                      # 前端代码（Vue3）
├── *.py                                 # 辅助工具脚本
└── *.md                                 # 文档
```

## ✨ PostgreSQL 特性支持

- ✅ 序列（Sequence）管理
- ✅ JSONB 数据类型
- ✅ 数组类型
- ✅ 全文搜索
- ✅ 窗口函数
- ✅ CTE（公共表表达式）
- ✅ 事务隔离级别
- ✅ 并发控制

## 🔐 安全特性

- 密码加密存储（MD5 + Salt）
- JWT Token 认证
- 权限控制（RBAC）
- SQL 注入防护
- XSS 防护

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

Apache License 2.0

## 🙏 致谢

本项目基于 [JeecgBoot](https://github.com/jeecgboot/jeecg-boot) 进行 PostgreSQL 适配。

---

**注意**：本项目专注于 PostgreSQL 数据库支持，如需 MySQL 版本请访问 [官方仓库](https://github.com/jeecgboot/jeecg-boot)。
