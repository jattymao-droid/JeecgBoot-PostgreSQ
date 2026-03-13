CREATE TABLE IF NOT EXISTS sys_quartz_job (
  id varchar(32) NOT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  job_class_name varchar(255) NULL DEFAULT NULL,
  cron_expression varchar(255) NULL DEFAULT NULL,
  parameter varchar(255) NULL DEFAULT NULL,
  description varchar(255) NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
SELECT '1966781755167879169', 'admin', TIMESTAMP '2025-09-13 16:31:26', 0, NULL, NULL,
       'org.jeecg.modules.system.job.UserUpadtePwdJob', '0 0 0 * * ? *', NULL, '5个月未修改密码提醒', 0
WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = '1966781755167879169');

INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
SELECT '5b3d2c087ad41aa755fc4f89697b01e7', 'admin', TIMESTAMP '2019-04-11 19:04:21', 0, 'admin', TIMESTAMP '2024-03-18 14:21:35',
       'org.jeecg.modules.message.job.SendMsgJob', '0/50 * * * * ? *', NULL, NULL, -1
WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = '5b3d2c087ad41aa755fc4f89697b01e7');

INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
SELECT 'a253cdfc811d69fa0efc70d052bc8128', 'admin', TIMESTAMP '2019-03-30 12:44:48', 0, 'admin', TIMESTAMP '2020-05-02 15:48:49',
       'org.jeecg.modules.quartz.job.SampleJob', '0/1 * * * * ?', NULL, NULL, -1
WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = 'a253cdfc811d69fa0efc70d052bc8128');

INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
SELECT 'df26ecacf0f75d219d746750fe84bbee', NULL, TIMESTAMP '2021-06-30 16:03:09', 0, 'admin', TIMESTAMP '2020-05-02 15:40:35',
       'org.jeecg.modules.quartz.job.SampleParamJob', '0/1 * * * * ?', 'scott', '带参测试 后台将每隔1秒执行输出日志', -1
WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = 'df26ecacf0f75d219d746750fe84bbee');
