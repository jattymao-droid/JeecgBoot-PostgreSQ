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
cursor.execute("SELECT id, username, password, salt FROM sys_user WHERE username = 'admin'")
result = cursor.fetchone()

if result:
    print(f"ID: {result[0]}")
    print(f"Username: {result[1]}")
    print(f"Password (stored hash): {result[2]}")
    print(f"Salt: {result[3]}")
else:
    print("Admin user not found")

cursor.close()
conn.close()
