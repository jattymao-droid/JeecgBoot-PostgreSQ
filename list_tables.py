import psycopg2

conn = psycopg2.connect(host='127.0.0.1', port=5432, database='jeecgboot', user='postgres', password='mm5621528')
cur = conn.cursor()
cur.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name")
for row in cur.fetchall():
    print(row[0])
