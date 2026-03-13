-- Create sys_user_tenant table
CREATE TABLE IF NOT EXISTS sys_user_tenant  (
  id varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  status varchar(1) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

-- Insert default admin user tenant mapping
INSERT INTO sys_user_tenant (id, user_id, tenant_id, status, create_by, create_time)
VALUES ('1', '1', 1000, '1', 'admin', NOW())
ON CONFLICT (id) DO NOTHING;
