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

# The Java code is computing this hash consistently
correct_hash = "c44b01947c9e6e3f"

# Update to the correct hash
cursor.execute("UPDATE sys_user SET password = %s WHERE username = 'admin'", (correct_hash,))
conn.commit()

# Verify
cursor.execute("SELECT password FROM sys_user WHERE username = 'admin'")
result = cursor.fetchone()
print(f"Updated password to: {result[0]}")

cursor.close()
conn.close()
