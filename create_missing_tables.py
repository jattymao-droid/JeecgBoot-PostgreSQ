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

# Create sys_user_depart table
create_table_sql = """
CREATE TABLE IF NOT EXISTS sys_user_depart  (
  ID varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  dep_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (ID),
  UNIQUE (user_id, dep_id)
);
"""

cursor.execute(create_table_sql)
conn.commit()

print("✓ sys_user_depart table created successfully!")

# Insert default admin user depart mapping (admin user with default depart)
insert_sql = """
INSERT INTO sys_user_depart (ID, user_id, dep_id)
VALUES ('1', '1', '1')
ON CONFLICT (ID) DO NOTHING;
"""

cursor.execute(insert_sql)
conn.commit()

print("✓ Default admin user depart mapping inserted!")

# Verify
cursor.execute("SELECT COUNT(*) FROM sys_user_depart")
count = cursor.fetchone()[0]
print(f"✓ Table contains {count} record(s)")

cursor.close()
conn.close()
