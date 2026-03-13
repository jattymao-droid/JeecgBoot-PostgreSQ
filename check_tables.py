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

# Check if sys_user_tenant table exists
cursor.execute("""
    SELECT EXISTS (
        SELECT 1 FROM information_schema.tables 
        WHERE table_name = 'sys_user_tenant'
    )
""")

exists = cursor.fetchone()[0]
print(f"sys_user_tenant table exists: {exists}")

# List all tables
cursor.execute("""
    SELECT table_name FROM information_schema.tables 
    WHERE table_schema = 'public'
    ORDER BY table_name
""")

tables = cursor.fetchall()
print(f"\nTotal tables: {len(tables)}")
print("Tables:")
for table in tables:
    print(f"  - {table[0]}")

cursor.close()
conn.close()
