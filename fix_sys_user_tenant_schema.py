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

# Drop the existing table
cursor.execute("DROP TABLE IF EXISTS sys_user_tenant")
conn.commit()

# Create sys_user_tenant table with correct schema
create_table_sql = """
CREATE TABLE sys_user_tenant  (
  id varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  status varchar(1) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);
"""

cursor.execute(create_table_sql)
conn.commit()

# Insert default admin user tenant mapping
insert_sql = """
INSERT INTO sys_user_tenant (id, user_id, tenant_id, status, create_by, create_time)
VALUES ('1', '1', '1000', '1', 'admin', NOW());
"""

cursor.execute(insert_sql)
conn.commit()

print("✓ sys_user_tenant table fixed successfully!")

# Verify
cursor.execute("SELECT COUNT(*) FROM sys_user_tenant")
count = cursor.fetchone()[0]
print(f"✓ Table contains {count} record(s)")

cursor.close()
conn.close()
