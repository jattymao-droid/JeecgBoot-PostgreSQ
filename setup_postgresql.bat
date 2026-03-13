@echo off
REM JeecgBoot PostgreSQL 快速设置脚本 (Windows)

setlocal enabledelayedexpansion

echo ==========================================
echo JeecgBoot PostgreSQL 快速设置
echo ==========================================
echo.

REM 检查 Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ✗ 错误: 未找到 Python
    echo 请先安装 Python 3.7 或更高版本
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('python --version') do set PYTHON_VERSION=%%i
echo ✓ Python 版本: %PYTHON_VERSION%
echo.

REM 安装依赖
echo 1. 安装 Python 依赖...
pip install -r requirements.txt
if errorlevel 1 (
    echo ✗ 依赖安装失败
    pause
    exit /b 1
)
echo ✓ 依赖安装完成
echo.

REM 转换 SQL 文件
echo 2. 转换 SQL 文件...
python convert_mysql_to_postgresql.py jeecg-boot\db\jeecgboot-mysql-5.7.sql jeecg-boot\db\jeecgboot-postgresql.sql
if errorlevel 1 (
    echo ✗ SQL 文件转换失败
    pause
    exit /b 1
)
echo ✓ SQL 文件转换完成
echo.

REM 初始化数据库
echo 3. 初始化 PostgreSQL 数据库...
python init_postgresql_db.py
if errorlevel 1 (
    echo ✗ 数据库初始化失败
    pause
    exit /b 1
)
echo ✓ 数据库初始化完成
echo.

REM 配置应用
echo 4. 配置应用...
echo    已更新 application-postgresql.yml 中的数据库连接信息
echo.

echo ==========================================
echo ✓ 设置完成!
echo ==========================================
echo.
echo 接下来的步骤:
echo 1. 进入项目目录: cd jeecg-boot
echo 2. 构建项目: mvn clean install -DskipTests
echo 3. 运行应用: mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
echo.
echo 或者直接运行 JAR:
echo java -jar jeecg-boot\jeecg-module-system\jeecg-system-start\target\jeecg-system-start-3.9.1.jar --spring.profiles.active=postgresql
echo.

pause
