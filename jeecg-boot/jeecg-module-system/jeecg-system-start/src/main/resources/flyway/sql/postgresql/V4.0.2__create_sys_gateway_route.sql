CREATE TABLE IF NOT EXISTS sys_gateway_route (
  id varchar(36) NOT NULL,
  router_id varchar(50) NULL DEFAULT NULL,
  name varchar(64) NULL DEFAULT NULL,
  uri varchar(32) NULL DEFAULT NULL,
  predicates text NULL,
  filters text NULL,
  retryable integer NULL DEFAULT NULL,
  strip_prefix integer NULL DEFAULT NULL,
  persistable integer NULL DEFAULT NULL,
  show_api integer NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

INSERT INTO sys_gateway_route (id, router_id, name, uri, predicates, filters, status, create_by, create_time, del_flag)
SELECT 'jeecg-system', 'jeecg-system', 'jeecg-system', 'lb://jeecg-system',
       '[{"args":["/sys/**","/online/**","/bigscreen/**","/jmreport/**","/druid/**","/generic/**","/actuator/**","/drag/**","/oauth2/**","/defa/**","/demo/**","/jimubi/**","/airag/**","/openapi/**"],"name":"Path"}]',
       '[]',
       1, 'admin', now(), 0
WHERE NOT EXISTS (SELECT 1 FROM sys_gateway_route WHERE id = 'jeecg-system');
