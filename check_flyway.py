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

# Check flyway_schema_history
cursor.execute("SELECT version, description, success FROM flyway_schema_history ORDER BY version")
results = cursor.fetchall()

print("Flyway migrations:")
for row in results:
    print(f"  V{row[0]}: {row[1]} - {'Success' if row[2] else 'Failed'}")

cursor.close()
conn.close()
