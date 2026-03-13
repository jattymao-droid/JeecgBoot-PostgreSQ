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

# Update to lowercase
cursor.execute("UPDATE sys_user SET password = LOWER(password) WHERE username = 'admin'")
conn.commit()

# Verify
cursor.execute("SELECT password FROM sys_user WHERE username = 'admin'")
result = cursor.fetchone()
print(f"Updated password: {result[0]}")

cursor.close()
conn.close()
