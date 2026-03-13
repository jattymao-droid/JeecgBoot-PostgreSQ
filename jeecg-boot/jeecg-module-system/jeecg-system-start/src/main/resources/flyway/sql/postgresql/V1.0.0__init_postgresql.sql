-- PostgreSQL初始化脚本 - 创建基本表结构

-- 创建sys_user表
CREATE TABLE IF NOT EXISTS sys_user (
    id VARCHAR(32) PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    realname VARCHAR(100),
    password VARCHAR(255),
    salt VARCHAR(100),
    avatar VARCHAR(255),
    birthday DATE,
    sex VARCHAR(10),
    email VARCHAR(100),
    phone VARCHAR(20),
    org_code VARCHAR(100),
    login_tenant_id VARCHAR(32),
    status INTEGER DEFAULT 1,
    del_flag INTEGER DEFAULT 0,
    work_no VARCHAR(100),
    telephone VARCHAR(20),
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP,
    activiti_sync INTEGER,
    user_identity INTEGER,
    depart_ids TEXT,
    client_id VARCHAR(100),
    bpm_status VARCHAR(100),
    sign TEXT,
    sign_enable INTEGER,
    main_dep_post_id VARCHAR(32),
    position_type VARCHAR(100),
    last_pwd_update_time TIMESTAMP,
    sort INTEGER,
    iz_hide_contact INTEGER
);

-- 创建sys_role表
CREATE TABLE IF NOT EXISTS sys_role (
    id VARCHAR(32) PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    role_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0
);

-- 创建sys_permission表
CREATE TABLE IF NOT EXISTS sys_permission (
    id VARCHAR(32) PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL,
    permission_code VARCHAR(100) NOT NULL UNIQUE,
    url VARCHAR(255),
    component VARCHAR(255),
    icon VARCHAR(100),
    menu_type INTEGER,
    parent_id VARCHAR(32),
    sort_no INTEGER,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0
);

-- 创建sys_user_role表
CREATE TABLE IF NOT EXISTS sys_user_role (
    id VARCHAR(32) PRIMARY KEY,
    user_id VARCHAR(32) NOT NULL,
    role_id VARCHAR(32) NOT NULL,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES sys_user(id),
    FOREIGN KEY (role_id) REFERENCES sys_role(id)
);

-- 创建sys_role_permission表
CREATE TABLE IF NOT EXISTS sys_role_permission (
    id VARCHAR(32) PRIMARY KEY,
    role_id VARCHAR(32) NOT NULL,
    permission_id VARCHAR(32) NOT NULL,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES sys_role(id),
    FOREIGN KEY (permission_id) REFERENCES sys_permission(id)
);

-- 创建sys_log表
CREATE TABLE IF NOT EXISTS sys_log (
    id VARCHAR(32) PRIMARY KEY,
    log_type VARCHAR(50),
    log_content TEXT,
    method VARCHAR(255),
    operate_type VARCHAR(50),
    request_url VARCHAR(255),
    request_type VARCHAR(50),
    request_param TEXT,
    ip VARCHAR(50),
    userid VARCHAR(32),
    username VARCHAR(100),
    cost_time BIGINT,
    create_time TIMESTAMP,
    create_by VARCHAR(32),
    tenant_id VARCHAR(32),
    client_type VARCHAR(50)
);

-- 插入默认管理员用户
INSERT INTO sys_user (id, username, realname, password, salt, status, del_flag, create_time)
VALUES ('1', 'admin', '管理员', 'e10adc3949ba59abbe56e057f20f883e', '', 1, 0, NOW())
ON CONFLICT (id) DO NOTHING;

-- 插入默认管理员角色
INSERT INTO sys_role (id, role_name, role_code, description, create_time)
VALUES ('1', '管理员', 'admin', '系统管理员', NOW())
ON CONFLICT (id) DO NOTHING;

-- 关联管理员用户和角色
INSERT INTO sys_user_role (id, user_id, role_id, create_time)
VALUES ('1', '1', '1', NOW())
ON CONFLICT (id) DO NOTHING;
