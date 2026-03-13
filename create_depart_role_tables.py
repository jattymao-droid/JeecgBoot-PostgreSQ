import psycopg2

conn = psycopg2.connect(host='127.0.0.1', port=5432, database='jeecgboot', user='postgres', password='mm5621528')
cur = conn.cursor()

# Create sys_depart_role table
cur.execute('''
CREATE TABLE IF NOT EXISTS sys_depart_role (
    id VARCHAR(32) PRIMARY KEY,
    depart_id VARCHAR(32) NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    role_code VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    sort_no INTEGER DEFAULT 1,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    update_by VARCHAR(32),
    update_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0,
    CONSTRAINT fk_depart_role_depart FOREIGN KEY (depart_id) REFERENCES sys_depart(id)
)
''')
print('Created sys_depart_role table')

# Create sys_depart_role_permission table
cur.execute('''
CREATE TABLE IF NOT EXISTS sys_depart_role_permission (
    id VARCHAR(32) PRIMARY KEY,
    depart_role_id VARCHAR(32) NOT NULL,
    permission_id VARCHAR(32) NOT NULL,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0,
    CONSTRAINT fk_depart_role_perm_role FOREIGN KEY (depart_role_id) REFERENCES sys_depart_role(id),
    CONSTRAINT fk_depart_role_perm_permission FOREIGN KEY (permission_id) REFERENCES sys_permission(id)
)
''')
print('Created sys_depart_role_permission table')

conn.commit()
conn.close()
print('Done!')
