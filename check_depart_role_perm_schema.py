import psycopg2

conn = psycopg2.connect(host='127.0.0.1', port=5432, database='jeecgboot', user='postgres', password='mm5621528')
cur = conn.cursor()
cur.execute("SELECT column_name, data_type FROM information_schema.columns WHERE table_name = 'sys_depart_role_permission' ORDER BY ordinal_position")
for row in cur.fetchall():
    print(f'{row[0]}: {row[1]}')
