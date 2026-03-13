-- Create sys_role_index table
CREATE TABLE IF NOT EXISTS sys_role_index  (
  id varchar(32) NOT NULL,
  role_code varchar(50) NULL DEFAULT NULL,
  url varchar(100) NULL DEFAULT NULL,
  component varchar(255) NULL DEFAULT NULL,
  is_route smallint NULL DEFAULT 1,
  priority integer NULL DEFAULT 0,
  status varchar(2) NULL DEFAULT '0',
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  relation_type varchar(20) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

-- Add index
CREATE INDEX IF NOT EXISTS idx_sys_role_index_role_code ON sys_role_index(role_code);
