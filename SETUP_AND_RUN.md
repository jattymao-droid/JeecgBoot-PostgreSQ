# JeecgBoot 前后端完整安装和启动指南

## 📋 环境要求

### 后端要求
- Java 17+
- Maven 3.6+
- PostgreSQL 12+

### 前端要求
- Node.js 16+
- npm 8+ 或 yarn 1.22+

## 🔍 检查环境

### 检查 Java
```bash
java -version
# 应该显示 Java 17 或更高版本
```

### 检查 Maven
```bash
mvn -version
# 应该显示 Maven 3.6 或更高版本
```

### 检查 Node.js
```bash
node -v
npm -v
# 应该显示 Node 16+ 和 npm 8+
```

### 检查 PostgreSQL
```bash
psql --version
# 应该显示 PostgreSQL 12 或更高版本
```

## 📦 安装步骤

### 第 1 步: 准备数据库 (5 分钟)

```bash
cd JeecgBoot

# 1. 启动 PostgreSQL 服务
# macOS
brew services start postgresql

# Linux
sudo systemctl start postgresql

# Windows
# 在服务管理器中启动 PostgreSQL

# 2. 创建数据库
python import_postgresql_db.py

# 3. 验证数据库
python verify_database.py
```

### 第 2 步: 安装后端依赖 (10-15 分钟)

```bash
cd JeecgBoot/jeecg-boot

# 清理旧的构建
mvn clean

# 下载依赖并编译
mvn install -DskipTests

# 或者只下载依赖（不编译）
mvn dependency:resolve
```

### 第 3 步: 安装前端依赖 (5-10 分钟)

```bash
cd JeecgBoot/jeecgboot-vue3

# 使用 npm
npm install

# 或使用 yarn
yarn install

# 或使用 pnpm
pnpm install
```

## 🚀 启动应用

### 方式 1: 分别启动后端和前端 (推荐开发)

#### 启动后端

```bash
cd JeecgBoot/jeecg-boot

# 方式 1: 使用 Maven
mvn spring-boot:run

# 方式 2: 编译后运行 JAR
mvn clean package -DskipTests
java -jar jeecg-boot/jeecg-module-system/jeecg-system-start/target/jeecg-system-start-*.jar

# 方式 3: 使用 IDE (IntelliJ IDEA / Eclipse)
# 右键项目 → Run As → Spring Boot App
```

后端启动成功标志:
```
Started JeecgSystemStartApplication in X seconds
```

访问后端: `http://localhost:8080/jeecg-boot`

#### 启动前端

```bash
cd JeecgBoot/jeecgboot-vue3

# 使用 npm
npm run dev

# 或使用 yarn
yarn dev

# 或使用 pnpm
pnpm dev
```

前端启动成功标志:
```
VITE v4.x.x ready in XXX ms
```

访问前端: `http://localhost:5173` (或显示的端口)

### 方式 2: 使用 Docker Compose (推荐生产)

```bash
cd JeecgBoot

# 启动所有服务 (PostgreSQL, Redis, 后端, 前端)
docker-compose up -d

# 查看日志
docker-compose logs -f

# 停止所有服务
docker-compose down
```

### 方式 3: 使用启动脚本

#### Linux/Mac
```bash
cd JeecgBoot

# 启动 Docker Compose
./start-docker-compose.sh

# 或启动云版本
./start-docker-compose-cloud.sh
```

#### Windows
```bash
cd JeecgBoot

# 启动 Docker Compose
start-docker-compose.bat

# 或启动云版本
start-docker-compose-cloud.bat
```

## 📊 完整启动流程

### 快速启动 (所有步骤)

```bash
# 1. 进入项目目录
cd JeecgBoot

# 2. 创建数据库
python import_postgresql_db.py

# 3. 启动后端 (在新终端)
cd jeecg-boot
mvn spring-boot:run

# 4. 启动前端 (在另一个新终端)
cd jeecgboot-vue3
npm run dev

# 5. 访问应用
# 前端: http://localhost:5173
# 后端: http://localhost:8080/jeecg-boot
```

### 分步启动脚本

创建 `start-all.sh` (Linux/Mac):
```bash
#!/bin/bash

echo "=== JeecgBoot 启动脚本 ==="

# 1. 创建数据库
echo "1. 创建数据库..."
python import_postgresql_db.py

# 2. 启动后端
echo "2. 启动后端..."
cd jeecg-boot
mvn spring-boot:run &
BACKEND_PID=$!

# 3. 启动前端
echo "3. 启动前端..."
cd ../jeecgboot-vue3
npm run dev &
FRONTEND_PID=$!

echo "后端 PID: $BACKEND_PID"
echo "前端 PID: $FRONTEND_PID"
echo ""
echo "前端: http://localhost:5173"
echo "后端: http://localhost:8080/jeecg-boot"
echo ""
echo "按 Ctrl+C 停止所有服务"

wait
```

使用:
```bash
chmod +x start-all.sh
./start-all.sh
```

## 🔧 常见问题

### 后端启动问题

#### 问题 1: Maven 下载依赖缓慢
**解决方案**:
```bash
# 使用阿里云镜像
mvn install -DskipTests -Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true
```

#### 问题 2: 端口 8080 已被占用
**解决方案**:
```bash
# 修改端口
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=8081"
```

#### 问题 3: 数据库连接失败
**解决方案**:
```bash
# 检查 PostgreSQL 是否运行
psql -U postgres -h 127.0.0.1 -c "SELECT 1"

# 检查配置文件
cat jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml | grep -A 5 "datasource"
```

### 前端启动问题

#### 问题 1: npm 安装缓慢
**解决方案**:
```bash
# 使用淘宝镜像
npm config set registry https://registry.npmmirror.com

# 或使用 yarn
yarn config set registry https://registry.npmmirror.com
```

#### 问题 2: 端口 5173 已被占用
**解决方案**:
```bash
# 使用不同的端口
npm run dev -- --port 5174
```

#### 问题 3: 依赖冲突
**解决方案**:
```bash
# 清理缓存
rm -rf node_modules package-lock.json
npm install
```

## 📈 验证安装

### 后端验证

```bash
# 检查后端是否运行
curl http://localhost:8080/jeecg-boot/actuator/health

# 应该返回:
# {"status":"UP"}
```

### 前端验证

```bash
# 检查前端是否运行
curl http://localhost:5173

# 应该返回 HTML 内容
```

### 数据库验证

```bash
# 检查数据库连接
python verify_database.py

# 应该显示表数量和关键表状态
```

## 🛑 停止应用

### 停止后端

```bash
# 如果使用 Maven
# 在终端按 Ctrl+C

# 如果使用 JAR
kill <PID>
```

### 停止前端

```bash
# 在终端按 Ctrl+C
```

### 停止 Docker Compose

```bash
docker-compose down
```

## 📝 构建生产版本

### 后端构建

```bash
cd JeecgBoot/jeecg-boot

# 构建 JAR
mvn clean package -DskipTests

# JAR 位置
# jeecg-boot/jeecg-module-system/jeecg-system-start/target/jeecg-system-start-*.jar

# 运行 JAR
java -jar jeecg-boot/jeecg-module-system/jeecg-system-start/target/jeecg-system-start-*.jar
```

### 前端构建

```bash
cd JeecgBoot/jeecgboot-vue3

# 构建生产版本
npm run build

# 输出目录
# dist/

# 使用 Web 服务器提供静态文件
# 例如: nginx, Apache, 或 Python http.server
python -m http.server 8000 --directory dist
```

## 🐳 Docker 部署

### 构建 Docker 镜像

```bash
# 后端镜像
cd JeecgBoot/jeecg-boot
docker build -t jeecg-boot:latest .

# 前端镜像
cd JeecgBoot/jeecgboot-vue3
docker build -t jeecgboot-vue3:latest .
```

### 运行 Docker 容器

```bash
# 后端
docker run -d -p 8080:8080 --name jeecg-boot jeecg-boot:latest

# 前端
docker run -d -p 5173:5173 --name jeecgboot-vue3 jeecgboot-vue3:latest
```

## 📚 相关文档

- [后端配置指南](BACKEND_POSTGRESQL_CONFIG.md)
- [前端项目说明](jeecgboot-vue3/README.md)
- [Docker 部署](docker-compose.yml)
- [快速参考](POSTGRESQL_QUICK_REFERENCE.md)

## 🎯 下一步

1. ✅ 安装依赖
2. ✅ 启动应用
3. 📝 登录应用 (默认用户: admin, 密码: admin)
4. 🔧 配置系统
5. 🚀 开发功能

## 📞 获取帮助

遇到问题？

1. 查看本文档的常见问题部分
2. 查看应用日志
3. 查看相关文档
4. 检查 GitHub Issues

---

**最后更新**: 2026-03-11
**版本**: 1.0
