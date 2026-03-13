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

# Create sys_user_position table
create_table_sql = """
CREATE TABLE IF NOT EXISTS sys_user_position  (
  id varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  position_id varchar(32) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);
"""

cursor.execute(create_table_sql)
conn.commit()

print("✓ sys_user_position table created successfully!")

cursor.close()
conn.close()
