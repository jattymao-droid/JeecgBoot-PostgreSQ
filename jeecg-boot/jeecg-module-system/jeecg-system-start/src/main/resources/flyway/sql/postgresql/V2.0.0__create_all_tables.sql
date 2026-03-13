-- PostgreSQL完整初始化脚本 - 创建所有必要的系统表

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
    create_time TIMESTAMP
);

-- 创建sys_role_permission表
CREATE TABLE IF NOT EXISTS sys_role_permission (
    id VARCHAR(32) PRIMARY KEY,
    role_id VARCHAR(32) NOT NULL,
    permission_id VARCHAR(32) NOT NULL,
    create_by VARCHAR(32),
    create_time TIMESTAMP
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

-- 创建sys_dict表
CREATE TABLE IF NOT EXISTS sys_dict (
    id VARCHAR(32) PRIMARY KEY,
    dict_name VARCHAR(100) NOT NULL,
    dict_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    del_flag INTEGER DEFAULT 0,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP
);

-- 创建sys_dict_item表
CREATE TABLE IF NOT EXISTS sys_dict_item (
    id VARCHAR(32) PRIMARY KEY,
    dict_id VARCHAR(32) NOT NULL,
    item_text VARCHAR(100),
    item_value VARCHAR(100),
    description TEXT,
    sort_order INTEGER,
    status INTEGER DEFAULT 1,
    del_flag INTEGER DEFAULT 0,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP
);

-- 创建sys_depart表
CREATE TABLE IF NOT EXISTS sys_depart (
    id VARCHAR(32) PRIMARY KEY,
    depart_name VARCHAR(100) NOT NULL,
    depart_code VARCHAR(100) NOT NULL UNIQUE,
    parent_id VARCHAR(32),
    org_code VARCHAR(100),
    description TEXT,
    del_flag INTEGER DEFAULT 0,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP
);

-- 创建sys_tenant表
CREATE TABLE IF NOT EXISTS sys_tenant (
    id VARCHAR(32) PRIMARY KEY,
    tenant_name VARCHAR(100) NOT NULL,
    tenant_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    status INTEGER DEFAULT 1,
    del_flag INTEGER DEFAULT 0,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP
);

-- 创建sys_config表
CREATE TABLE IF NOT EXISTS sys_config (
    id VARCHAR(32) PRIMARY KEY,
    config_key VARCHAR(100) NOT NULL UNIQUE,
    config_value TEXT,
    config_type VARCHAR(50),
    description TEXT,
    del_flag INTEGER DEFAULT 0,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP
);

-- 创建sys_file表
CREATE TABLE IF NOT EXISTS sys_file (
    id VARCHAR(32) PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(255),
    file_size BIGINT,
    file_type VARCHAR(50),
    upload_by VARCHAR(32),
    upload_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_sys_user_username ON sys_user(username);
CREATE INDEX IF NOT EXISTS idx_sys_user_del_flag ON sys_user(del_flag);
CREATE INDEX IF NOT EXISTS idx_sys_role_code ON sys_role(role_code);
CREATE INDEX IF NOT EXISTS idx_sys_permission_code ON sys_permission(permission_code);
CREATE INDEX IF NOT EXISTS idx_sys_log_create_time ON sys_log(create_time);
CREATE INDEX IF NOT EXISTS idx_sys_dict_code ON sys_dict(dict_code);
CREATE INDEX IF NOT EXISTS idx_sys_depart_code ON sys_depart(depart_code);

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

-- 插入默认租户
INSERT INTO sys_tenant (id, tenant_name, tenant_code, status, create_time)
VALUES ('1', '默认租户', 'default', 1, NOW())
ON CONFLICT (id) DO NOTHING;

-- 插入默认部门
INSERT INTO sys_depart (id, depart_name, depart_code, org_code, create_time)
VALUES ('1', '总公司', 'company', '1', NOW())
ON CONFLICT (id) DO NOTHING;
