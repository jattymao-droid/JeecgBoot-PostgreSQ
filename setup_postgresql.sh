#!/bin/bash
# JeecgBoot PostgreSQL 快速设置脚本

set -e

echo "=========================================="
echo "JeecgBoot PostgreSQL 快速设置"
echo "=========================================="
echo ""

# 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "✗ 错误: 未找到 Python 3"
    echo "请先安装 Python 3.7 或更高版本"
    exit 1
fi

echo "✓ Python 版本: $(python3 --version)"
echo ""

# 安装依赖
echo "1. 安装 Python 依赖..."
pip install -r requirements.txt
echo "✓ 依赖安装完成"
echo ""

# 转换 SQL 文件
echo "2. 转换 SQL 文件..."
python3 convert_mysql_to_postgresql.py jeecg-boot/db/jeecgboot-mysql-5.7.sql jeecg-boot/db/jeecgboot-postgresql.sql
echo "✓ SQL 文件转换完成"
echo ""

# 初始化数据库
echo "3. 初始化 PostgreSQL 数据库..."
python3 init_postgresql_db.py
echo "✓ 数据库初始化完成"
echo ""

# 配置应用
echo "4. 配置应用..."
echo "   已更新 application-postgresql.yml 中的数据库连接信息"
echo ""

echo "=========================================="
echo "✓ 设置完成!"
echo "=========================================="
echo ""
echo "接下来的步骤:"
echo "1. 进入项目目录: cd jeecg-boot"
echo "2. 构建项目: mvn clean install -DskipTests"
echo "3. 运行应用: mvn spring-boot:run -Dspring-boot.run.arguments='--spring.profiles.active=postgresql'"
echo ""
echo "或者直接运行 JAR:"
echo "java -jar jeecg-boot/jeecg-module-system/jeecg-system-start/target/jeecg-system-start-3.9.1.jar --spring.profiles.active=postgresql"
echo ""
