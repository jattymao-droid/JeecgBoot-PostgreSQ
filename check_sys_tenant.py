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

# Check sys_tenant table structure
cursor.execute("""
    SELECT column_name, data_type 
    FROM information_schema.columns 
    WHERE table_name = 'sys_tenant'
    ORDER BY ordinal_position
""")

columns = cursor.fetchall()
print("sys_tenant table structure:")
for col in columns:
    print(f"  {col[0]}: {col[1]}")

# Check sys_user_tenant table structure
cursor.execute("""
    SELECT column_name, data_type 
    FROM information_schema.columns 
    WHERE table_name = 'sys_user_tenant'
    ORDER BY ordinal_position
""")

columns = cursor.fetchall()
print("\nsys_user_tenant table structure:")
for col in columns:
    print(f"  {col[0]}: {col[1]}")

# Check data in sys_tenant
cursor.execute("SELECT id, name FROM sys_tenant LIMIT 5")
results = cursor.fetchall()
print("\nsys_tenant data:")
for row in results:
    print(f"  ID: {row[0]} (type: {type(row[0]).__name__}), Name: {row[1]}")

cursor.close()
conn.close()
