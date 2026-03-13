#!/usr/bin/env python3
import psycopg2

conn = psycopg2.connect(
    host="127.0.0.1",
    port=5432,
    database="jeecgboot",
    user="postgres",
    password="mm5621528"
)

cursor = conn.cursor()

# Check sys_permission table structure
cursor.execute("""
    SELECT column_name, data_type 
    FROM information_schema.columns 
    WHERE table_name = 'sys_permission'
    ORDER BY ordinal_position
""")

columns = cursor.fetchall()
print("sys_permission table structure:")
for col in columns:
    print(f"  {col[0]}: {col[1]}")

cursor.close()
conn.close()
