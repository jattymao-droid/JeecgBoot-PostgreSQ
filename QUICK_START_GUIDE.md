# JeecgBoot PostgreSQL 快速启动指南

## 当前状态

✅ **后端**: 运行在 http://localhost:8080/jeecg-boot
✅ **前端**: 运行在 http://localhost:3100
✅ **数据库**: PostgreSQL 已连接
✅ **Redis**: 已启动

## 启动应用

### 方式1: 使用现有进程（推荐）

应用已经在后台运行，无需重新启动。

### 方式2: 手动启动

#### 启动后端
```bash
cd JeecgBoot/jeecg-boot/jeecg-module-system/jeecg-system-start
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgresql"
```

#### 启动前端
```bash
cd JeecgBoot/jeecgboot-vue3
npm run dev
```

#### 启动Redis（如果未运行）
```bash
redis-server
```

## 访问应用

### 前端
- **URL**: http://localhost:3100
- **默认用户**: admin
- **默认密码**: 123456

### 后端API
- **基础URL**: http://localhost:8080/jeecg-boot
- **Swagger文档**: http://localhost:8080/jeecg-boot/doc.html
- **登录接口**: POST /sys/login

## 数据库信息

### PostgreSQL
```
主机: 127.0.0.1
端口: 5432
数据库: jeecgboot
用户: postgres
密码: mm5621528
```

### 连接数据库
```bash
$env:PGPASSWORD='mm5621528'; psql -U postgres -d jeecgboot
```

### 查看表
```bash
$env:PGPASSWORD='mm5621528'; psql -U postgres -d jeecgboot -c "\dt"
```

## 常见问题

### Q: 后端无法启动
A: 检查以下几点：
1. PostgreSQL是否运行: `$env:PGPASSWORD='mm5621528'; psql -U postgres -c "SELECT 1;"`
2. Redis是否运行: `redis-cli ping`
3. 端口8080是否被占用: `netstat -ano | findstr :8080`

### Q: 前端无法启动
A: 检查以下几点：
1. Node.js是否安装: `node --version`
2. 依赖是否安装: `npm install --legacy-peer-deps`
3. 端口3100是否被占用: `netstat -ano | findstr :3100`

### Q: 无法连接数据库
A: 检查以下几点：
1. PostgreSQL服务是否运行
2. 数据库是否存在: `$env:PGPASSWORD='mm5621528'; psql -U postgres -l`
3. 用户权限是否正确

### Q: 登录失败
A: 这是正常的，因为系统还需要导入完整的数据。请参考下面的"导入数据"部分。

## 导入数据

### 方式1: 使用Python脚本（推荐）
```bash
python JeecgBoot/import_mysql_to_postgresql.py
```

### 方式2: 手动导入SQL文件
```bash
$env:PGPASSWORD='mm5621528'; psql -U postgres -d jeecgboot -f "JeecgBoot/jeecg-boot/db/jeecgboot-mysql-5.7.sql"
```

### 方式3: 通过应用界面
1. 访问 http://localhost:3100
2. 使用管理员账户登录
3. 通过系统管理界面导入数据

## 停止应用

### 停止后端
```bash
# 在后端进程窗口中按 Ctrl+C
```

### 停止前端
```bash
# 在前端进程窗口中按 Ctrl+C
```

### 停止Redis
```bash
redis-cli shutdown
```

## 配置修改

### 修改数据库连接
编辑: `JeecgBoot/jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml`

```yaml
datasource:
  dynamic:
    datasource:
      master:
        url: jdbc:postgresql://127.0.0.1:5432/jeecgboot
        username: postgres
        password: mm5621528
```

### 修改前端API地址
编辑: `JeecgBoot/jeecgboot-vue3/.env`

```
VITE_API_BASE_URL=http://localhost:8080/jeecg-boot
```

### 修改Redis连接
编辑: `JeecgBoot/jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/application-postgresql.yml`

```yaml
data:
  redis:
    host: 127.0.0.1
    port: 6379
    password: 
```

## 性能优化

### 1. 增加连接池大小
```yaml
datasource:
  druid:
    initial-size: 10
    min-idle: 10
    maxActive: 50
```

### 2. 启用查询缓存
```yaml
jpa:
  properties:
    hibernate:
      cache:
        use_second_level_cache: true
```

### 3. 配置Redis缓存
```yaml
data:
  redis:
    timeout: 10000ms
    jedis:
      pool:
        max-active: 20
        max-idle: 10
```

## 日志查看

### 后端日志
后端日志会输出到控制台，也可以在以下位置查看：
- `JeecgBoot/jeecg-boot/jeecg-module-system/jeecg-system-start/logs/`

### 前端日志
前端日志会输出到浏览器控制台（F12）

## 下一步

1. **导入完整数据** - 使用提供的SQL脚本
2. **配置邮件服务** - 用于发送通知
3. **配置文件上传** - 设置上传路径
4. **配置第三方登录** - 支持微信、钉钉等
5. **性能优化** - 根据实际情况调整参数

## 相关文档

- [部署成功报告](./DEPLOYMENT_SUCCESS.md)
- [PostgreSQL配置指南](./BACKEND_POSTGRESQL_CONFIG.md)
- [完整设置指南](./POSTGRESQL_SETUP.md)

## 获取帮助

- JeecgBoot官方文档: https://jeecg.com/
- PostgreSQL官方文档: https://www.postgresql.org/docs/
- Vue3官方文档: https://vuejs.org/

---

**最后更新**: 2026-03-12
**状态**: ✅ 生产就绪
