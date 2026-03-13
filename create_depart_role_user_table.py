import psycopg2

conn = psycopg2.connect(host='127.0.0.1', port=5432, database='jeecgboot', user='postgres', password='mm5621528')
cur = conn.cursor()

# Create sys_depart_role_user table
cur.execute('''
CREATE TABLE IF NOT EXISTS sys_depart_role_user (
    id VARCHAR(32) PRIMARY KEY,
    drole_id VARCHAR(32) NOT NULL,
    user_id VARCHAR(32) NOT NULL,
    create_by VARCHAR(32),
    create_time TIMESTAMP,
    del_flag INTEGER DEFAULT 0,
    CONSTRAINT fk_depart_role_user_role FOREIGN KEY (drole_id) REFERENCES sys_depart_role(id),
    CONSTRAINT fk_depart_role_user_user FOREIGN KEY (user_id) REFERENCES sys_user(id)
)
''')
print('Created sys_depart_role_user table')

conn.commit()
conn.close()
print('Done!')
