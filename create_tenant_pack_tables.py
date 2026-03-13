import psycopg2

conn = psycopg2.connect(host='127.0.0.1', port=5432, database='jeecgboot', user='postgres', password='mm5621528')
cur = conn.cursor()

# Create sys_tenant_pack table
cur.execute('''
CREATE TABLE IF NOT EXISTS sys_tenant_pack (
    id VARCHAR(32) PRIMARY KEY,
    tenant_id VARCHAR(32) NOT NULL,
    pack_name VARCHAR(100) NOT NULL,
    pack_code VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    status VARCHAR(10) DEFAULT '1',
    sort_no INTEGER DEFAULT 1,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0,
    CONSTRAINT fk_tenant_pack_tenant FOREIGN KEY (tenant_id) REFERENCES sys_tenant(id)
)
''')
print('Created sys_tenant_pack table')

# Create sys_tenant_pack_perms table
cur.execute('''
CREATE TABLE IF NOT EXISTS sys_tenant_pack_perms (
    id VARCHAR(32) PRIMARY KEY,
    pack_id VARCHAR(32) NOT NULL,
    permission_id VARCHAR(32) NOT NULL,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0,
    CONSTRAINT fk_tenant_pack_perms_pack FOREIGN KEY (pack_id) REFERENCES sys_tenant_pack(id),
    CONSTRAINT fk_tenant_pack_perms_permission FOREIGN KEY (permission_id) REFERENCES sys_permission(id)
)
''')
print('Created sys_tenant_pack_perms table')

# Create sys_tenant_pack_user table
cur.execute('''
CREATE TABLE IF NOT EXISTS sys_tenant_pack_user (
    id VARCHAR(32) PRIMARY KEY,
    pack_id VARCHAR(32) NOT NULL,
    user_id VARCHAR(32) NOT NULL,
    status VARCHAR(10) DEFAULT '1',
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0,
    CONSTRAINT fk_tenant_pack_user_pack FOREIGN KEY (pack_id) REFERENCES sys_tenant_pack(id),
    CONSTRAINT fk_tenant_pack_user_user FOREIGN KEY (user_id) REFERENCES sys_user(id)
)
''')
print('Created sys_tenant_pack_user table')

conn.commit()
conn.close()
print('Done!')
