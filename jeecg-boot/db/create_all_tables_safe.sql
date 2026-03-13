-- Auto-generated safe DDL: CREATE TABLE IF NOT EXISTS
CREATE TABLE IF NOT EXISTS aigc_word_template  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  name varchar(32) NULL DEFAULT NULL,
  code varchar(32) NULL DEFAULT NULL,
  header text NULL,
  footer text NULL,
  main text NULL,
  margins varchar(100) NULL DEFAULT NULL,
  width integer NULL DEFAULT NULL,
  height integer NULL DEFAULT NULL,
  paper_direction varchar(32) NULL DEFAULT NULL,
  watermark varchar(200) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_app  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  descr varchar(255) NULL DEFAULT NULL,
  icon varchar(255) NULL DEFAULT NULL,
  type varchar(50) NULL DEFAULT NULL,
  prologue text NULL,
  prompt text NULL,
  model_id varchar(36) NULL DEFAULT NULL,
  knowledge_ids varchar(255) NULL DEFAULT NULL,
  flow_id varchar(1000) NULL DEFAULT NULL,
  status varchar(20) NULL DEFAULT NULL,
  msg_num integer NULL DEFAULT NULL,
  metadata varchar(500) NULL DEFAULT NULL,
  preset_question text NULL,
  quick_command varchar(500) NULL DEFAULT NULL,
  plugins text NULL,
  memory_id varchar(32) NULL DEFAULT NULL,
  variables text NULL,
  iz_open_memory integer NULL DEFAULT NULL,
  memory_prompt text NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_ext_data  (
  id varchar(32) NOT NULL,
  biz_type varchar(100) NOT NULL,
  name varchar(200) NULL DEFAULT NULL,
  descr varchar(500) NULL DEFAULT NULL,
  tags varchar(255) NULL DEFAULT NULL,
  data_value text NULL,
  status varchar(20) NULL DEFAULT NULL,
  dataset_value text NULL,
  metadata text NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  version integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_flow  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  application_name varchar(50) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  descr varchar(200) NULL DEFAULT NULL,
  icon varchar(255) NULL DEFAULT NULL,
  chain text NULL,
  design text NULL,
  status varchar(20) NULL DEFAULT NULL,
  metadata text NULL,
  trigger_cron text NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_knowledge  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  descr varchar(500) NULL DEFAULT NULL,
  embed_id varchar(32) NULL DEFAULT NULL,
  status varchar(32) NULL DEFAULT NULL,
  type varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_knowledge_doc  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  knowledge_id varchar(32) NULL DEFAULT NULL,
  title varchar(100) NULL DEFAULT NULL,
  type varchar(32) NULL DEFAULT NULL,
  content text NULL,
  status varchar(32) NULL DEFAULT NULL,
  metadata text NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_mcp  (
  id varchar(36) NOT NULL,
  icon varchar(255) NULL DEFAULT NULL,
  name varchar(50) NULL DEFAULT NULL,
  descr varchar(200) NULL DEFAULT NULL,
  category varchar(20) NULL DEFAULT 'mcp',
  type varchar(255) NULL DEFAULT NULL,
  endpoint text NULL,
  headers text NULL,
  tools text NULL,
  status varchar(20) NULL DEFAULT NULL,
  synced integer NULL DEFAULT NULL,
  metadata text NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_model  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  provider varchar(50) NULL DEFAULT NULL,
  model_name varchar(100) NULL DEFAULT NULL,
  credential varchar(500) NULL DEFAULT NULL,
  base_url varchar(500) NULL DEFAULT NULL,
  model_type varchar(32) NULL DEFAULT NULL,
  model_params varchar(500) NULL DEFAULT NULL,
  activate_flag integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS airag_prompts  (
  id varchar(36) NOT NULL,
  name varchar(125) NOT NULL,
  prompt_key varchar(255) NULL DEFAULT NULL,
  description varchar(255) NULL DEFAULT NULL,
  content text NULL,
  category varchar(60) NULL DEFAULT NULL,
  tags varchar(255) NULL DEFAULT NULL,
  model_id varchar(100) NULL DEFAULT NULL,
  model_param varchar(500) NULL DEFAULT NULL,
  status varchar(25) NULL DEFAULT '0',
  version varchar(20) NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id varchar(32) NULL DEFAULT NULL,
  UNIQUE (prompt_key)
);

CREATE TABLE IF NOT EXISTS demo  (
  id varchar(50) NOT NULL,
  name varchar(30) NULL DEFAULT NULL,
  key_word varchar(255) NULL DEFAULT NULL,
  punch_time timestamp NULL DEFAULT NULL,
  salary_money decimal(10, 3) NULL DEFAULT NULL,
  bonus_money double(10, 2) NULL DEFAULT NULL,
  sex varchar(2) NULL DEFAULT NULL,
  age integer NULL DEFAULT NULL,
  birthday date NULL DEFAULT NULL,
  email varchar(50) NULL DEFAULT NULL,
  content varchar(1000) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  update_count integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS flyway_schema_history  (
  installed_rank integer NOT NULL,
  version varchar(50) NULL DEFAULT NULL,
  description varchar(200) NOT NULL,
  type varchar(20) NOT NULL,
  script varchar(1000) NOT NULL,
  checksum integer NULL DEFAULT NULL,
  installed_by varchar(100) NOT NULL,
  installed_on timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  execution_time integer NOT NULL,
  success smallint NOT NULL,
  PRIMARY KEY (installed_rank)
);

CREATE TABLE IF NOT EXISTS jeecg_order_customer  (
  id varchar(32) NOT NULL,
  name varchar(100) NOT NULL,
  sex varchar(4) NULL DEFAULT NULL,
  idcard varchar(18) NULL DEFAULT NULL,
  idcard_pic varchar(500) NULL DEFAULT NULL,
  telphone varchar(32) NULL DEFAULT NULL,
  order_id varchar(32) NOT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jeecg_order_main  (
  id varchar(32) NOT NULL,
  order_code varchar(50) NULL DEFAULT NULL,
  ctype varchar(500) NULL DEFAULT NULL,
  order_date timestamp NULL DEFAULT NULL,
  order_money double(10, 3) NULL DEFAULT NULL,
  content varchar(500) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  bpm_status varchar(3) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jeecg_order_ticket  (
  id varchar(32) NOT NULL,
  ticket_code varchar(100) NOT NULL,
  tickect_date timestamp NULL DEFAULT NULL,
  order_id varchar(32) NOT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_dict  (
  id varchar(32) NOT NULL,
  dict_name varchar(100) NOT NULL,
  dict_code varchar(100) NOT NULL,
  description varchar(255) NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  type integer UNSIGNED ZEROFILL NULL DEFAULT 0,
  tenant_id varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (dict_code)
);

CREATE TABLE IF NOT EXISTS jimu_dict_item  (
  id varchar(32) NOT NULL,
  dict_id varchar(32) NULL DEFAULT NULL,
  item_text varchar(100) NOT NULL,
  item_value varchar(100) NOT NULL,
  description varchar(255) NULL DEFAULT NULL,
  sort_order integer NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report  (
  id varchar(32) NOT NULL,
  code varchar(50) NULL DEFAULT NULL,
  name varchar(50) NULL DEFAULT NULL,
  note varchar(255) NULL DEFAULT NULL,
  status varchar(10) NULL DEFAULT NULL,
  type varchar(50) NULL DEFAULT NULL,
  json_str text NULL,
  api_url varchar(255) NULL DEFAULT NULL,
  thumb text NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  del_flag smallint NULL DEFAULT NULL,
  api_method varchar(255) NULL DEFAULT NULL,
  api_code varchar(255) NULL DEFAULT NULL,
  template smallint NULL DEFAULT NULL,
  view_count bigint NULL DEFAULT 0,
  css_str text NULL,
  js_str text NULL,
  py_str text NULL,
  tenant_id varchar(10) NULL DEFAULT NULL,
  update_count integer NULL DEFAULT 0,
  submit_form smallint NULL DEFAULT NULL,
  is_multi_sheet smallint NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (code)
);

CREATE TABLE IF NOT EXISTS jimu_report_category  (
  id varchar(32) NOT NULL,
  name varchar(100) NOT NULL,
  parent_id varchar(32) NULL DEFAULT NULL,
  iz_leaf integer NULL DEFAULT NULL,
  source_type varchar(10) NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id varchar(11) NULL DEFAULT NULL,
  sort_no integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_data_source  (
  id varchar(36) NOT NULL,
  name varchar(100) NULL DEFAULT NULL,
  report_id varchar(100) NULL DEFAULT NULL,
  code varchar(100) NULL DEFAULT NULL,
  remark varchar(200) NULL DEFAULT NULL,
  db_type varchar(10) NULL DEFAULT NULL,
  db_driver varchar(100) NULL DEFAULT NULL,
  db_url varchar(500) NULL DEFAULT NULL,
  db_username varchar(100) NULL DEFAULT NULL,
  db_password varchar(100) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  connect_times integer NULL DEFAULT 0,
  tenant_id varchar(10) NULL DEFAULT NULL,
  type varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_db  (
  id varchar(36) NOT NULL,
  jimu_report_id varchar(32) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  db_code varchar(32) NULL DEFAULT NULL,
  db_ch_name varchar(50) NULL DEFAULT NULL,
  db_type varchar(32) NULL DEFAULT NULL,
  db_table_name varchar(32) NULL DEFAULT NULL,
  db_dyn_sql text NULL,
  db_key varchar(32) NULL DEFAULT NULL,
  tb_db_key varchar(32) NULL DEFAULT NULL,
  tb_db_table_name varchar(32) NULL DEFAULT NULL,
  java_type varchar(32) NULL DEFAULT NULL,
  java_value varchar(255) NULL DEFAULT NULL,
  api_url varchar(255) NULL DEFAULT NULL,
  api_method varchar(255) NULL DEFAULT NULL,
  is_list varchar(10) NULL DEFAULT '0',
  is_page varchar(10) NULL DEFAULT NULL,
  db_source varchar(255) NULL DEFAULT NULL,
  db_source_type varchar(50) NULL DEFAULT NULL,
  json_data text NULL,
  api_convert varchar(255) NULL DEFAULT NULL,
  iz_shared_source integer NULL DEFAULT NULL,
  jimu_shared_source_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_db_field  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  jimu_report_db_id varchar(32) NULL DEFAULT NULL,
  field_name varchar(80) NULL DEFAULT NULL,
  field_name_physics varchar(200) NULL DEFAULT NULL,
  field_text varchar(50) NULL DEFAULT NULL,
  widget_type varchar(50) NULL DEFAULT NULL,
  widget_width integer NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  search_flag integer NULL DEFAULT 0,
  search_mode integer NULL DEFAULT NULL,
  dict_code varchar(255) NULL DEFAULT NULL,
  search_value varchar(100) NULL DEFAULT NULL,
  search_format varchar(50) NULL DEFAULT NULL,
  ext_json text NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_db_param  (
  id varchar(36) NOT NULL,
  jimu_report_head_id varchar(36) NOT NULL,
  param_name varchar(32) NOT NULL,
  param_txt varchar(32) NULL DEFAULT NULL,
  param_value varchar(1000) NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  search_flag integer NULL DEFAULT NULL,
  widget_type varchar(50) NULL DEFAULT NULL,
  search_mode integer NULL DEFAULT NULL,
  dict_code varchar(255) NULL DEFAULT NULL,
  search_format varchar(50) NULL DEFAULT NULL,
  ext_json text NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_export_job  (
  id varchar(32) NOT NULL,
  name varchar(100) NULL DEFAULT NULL,
  begin_time timestamp NULL DEFAULT NULL,
  end_time timestamp NULL DEFAULT NULL,
  exec_interval varchar(100) NULL DEFAULT NULL,
  report_conf text NULL,
  last_run_time timestamp NULL DEFAULT NULL,
  receiver_email text NULL,
  file_sync_path varchar(255) NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_export_log  (
  id varchar(32) NOT NULL,
  batch_no varchar(50) NULL DEFAULT NULL,
  export_channel varchar(20) NULL DEFAULT NULL,
  export_type varchar(10) NULL DEFAULT NULL,
  report_id text NULL,
  download_path varchar(255) NULL DEFAULT NULL,
  status varchar(15) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_ext_data  (
  id varchar(32) NOT NULL,
  biz_type varchar(100) NOT NULL,
  name varchar(200) NULL DEFAULT NULL,
  descr varchar(500) NULL DEFAULT NULL,
  tags varchar(255) NULL DEFAULT NULL,
  data_value text NULL,
  metadata varchar(500) NULL DEFAULT NULL,
  status smallint NULL DEFAULT 1,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_icon_lib  (
  id varchar(32) NOT NULL,
  name varchar(100) NULL DEFAULT NULL,
  type varchar(32) NULL DEFAULT NULL,
  image_url varchar(255) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_link  (
  id varchar(32) NOT NULL,
  report_id varchar(32) NULL DEFAULT NULL,
  parameter text NULL,
  eject_type varchar(1) NULL DEFAULT NULL,
  link_name varchar(255) NULL DEFAULT NULL,
  api_method varchar(1) NULL DEFAULT NULL,
  link_type varchar(1) NULL DEFAULT NULL,
  api_url varchar(1000) NULL DEFAULT NULL,
  link_chart_id varchar(50) NULL DEFAULT NULL,
  expression varchar(255) NULL DEFAULT NULL,
  requirement varchar(255) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS jimu_report_map  (
  id varchar(64) NOT NULL,
  label varchar(125) NULL DEFAULT NULL,
  name varchar(125) NULL DEFAULT NULL,
  data text NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  del_flag varchar(1) NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (name)
);

CREATE TABLE IF NOT EXISTS jimu_report_share  (
  id varchar(32) NOT NULL,
  report_id varchar(32) NULL DEFAULT NULL,
  preview_url varchar(1000) NULL DEFAULT NULL,
  preview_lock varchar(4) NULL DEFAULT NULL,
  last_update_time timestamp NULL DEFAULT NULL,
  term_of_validity varchar(1) NULL DEFAULT NULL,
  status varchar(1) NULL DEFAULT NULL,
  preview_lock_status varchar(1) NULL DEFAULT NULL,
  share_token varchar(50) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (report_id),
  UNIQUE (report_id)
);

CREATE TABLE IF NOT EXISTS jimu_report_sheet  (
  id varchar(64) NOT NULL,
  report_id varchar(64) NOT NULL,
  sheet_name varchar(255) NOT NULL,
  sheet_order integer NOT NULL,
  json_str text NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  create_by varchar(64) NULL DEFAULT NULL,
  update_by varchar(64) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS joa_demo  (
  id varchar(32) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  days integer NULL DEFAULT NULL,
  begin_date timestamp NULL DEFAULT NULL,
  end_date timestamp NULL DEFAULT NULL,
  reason varchar(500) NULL DEFAULT NULL,
  bpm_status varchar(50) NULL DEFAULT '1',
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS oauth2_registered_client  (
  id varchar(100) NOT NULL,
  client_id varchar(100) NOT NULL,
  client_id_issued_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  client_secret varchar(200) NULL DEFAULT NULL,
  client_secret_expires_at timestamp NULL DEFAULT NULL,
  client_name varchar(200) NOT NULL,
  client_authentication_methods varchar(1000) NOT NULL,
  authorization_grant_types varchar(1000) NOT NULL,
  redirect_uris varchar(1000) NULL DEFAULT NULL,
  post_logout_redirect_uris varchar(1000) NULL DEFAULT NULL,
  scopes varchar(1000) NOT NULL,
  client_settings varchar(2000) NOT NULL,
  token_settings varchar(2000) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_auth_data  (
  id varchar(32) NOT NULL,
  cgform_id varchar(32) NULL DEFAULT NULL,
  rule_name varchar(50) NULL DEFAULT NULL,
  rule_column varchar(50) NULL DEFAULT NULL,
  rule_operator varchar(50) NULL DEFAULT NULL,
  rule_value varchar(255) NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_auth_page  (
  id varchar(32) NOT NULL,
  cgform_id varchar(32) NULL DEFAULT NULL,
  code varchar(255) NULL DEFAULT NULL,
  type integer NULL DEFAULT NULL,
  control integer NULL DEFAULT NULL,
  page integer NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_auth_relation  (
  id varchar(32) NOT NULL,
  role_id varchar(32) NULL DEFAULT NULL,
  auth_id varchar(32) NULL DEFAULT NULL,
  type integer NULL DEFAULT NULL,
  cgform_id varchar(32) NULL DEFAULT NULL,
  auth_mode varchar(50) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_cgform_button  (
  ID varchar(32) NOT NULL,
  BUTTON_CODE varchar(50) NULL DEFAULT NULL,
  BUTTON_ICON varchar(50) NULL DEFAULT NULL,
  BUTTON_NAME varchar(50) NULL DEFAULT NULL,
  BUTTON_STATUS varchar(2) NULL DEFAULT NULL,
  BUTTON_STYLE varchar(20) NULL DEFAULT NULL,
  EXP varchar(255) NULL DEFAULT NULL,
  CGFORM_HEAD_ID varchar(32) NULL DEFAULT NULL,
  OPT_TYPE varchar(20) NULL DEFAULT NULL,
  ORDER_NUM integer NULL DEFAULT NULL,
  OPT_POSITION varchar(3) NULL DEFAULT NULL,
  PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS onl_cgform_enhance_java  (
  ID varchar(36) NOT NULL,
  BUTTON_CODE varchar(32) NULL DEFAULT NULL,
  CG_JAVA_TYPE varchar(32) NOT NULL,
  CG_JAVA_VALUE varchar(200) NOT NULL,
  CGFORM_HEAD_ID varchar(32) NOT NULL,
  ACTIVE_STATUS varchar(2) NULL DEFAULT '1',
  EVENT varchar(10) NOT NULL DEFAULT 'end',
  PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS onl_cgform_enhance_js  (
  ID varchar(32) NOT NULL,
  CG_JS text NULL,
  CG_JS_TYPE varchar(20) NULL DEFAULT NULL,
  CONTENT varchar(1000) NULL DEFAULT NULL,
  CGFORM_HEAD_ID varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS onl_cgform_enhance_sql  (
  ID varchar(32) NOT NULL,
  BUTTON_CODE varchar(50) NULL DEFAULT NULL,
  CGB_SQL text NULL,
  CGB_SQL_NAME varchar(50) NULL DEFAULT NULL,
  CONTENT varchar(1000) NULL DEFAULT NULL,
  CGFORM_HEAD_ID varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (ID)
);

CREATE TABLE IF NOT EXISTS onl_cgform_field  (
  id varchar(32) NOT NULL,
  cgform_head_id varchar(32) NOT NULL,
  db_field_name varchar(32) NOT NULL,
  db_field_txt varchar(200) NULL DEFAULT NULL,
  db_field_name_old varchar(32) NULL DEFAULT NULL,
  db_is_key smallint NULL DEFAULT NULL,
  db_is_null smallint NULL DEFAULT NULL,
  db_is_persist smallint NULL DEFAULT NULL,
  db_type varchar(32) NOT NULL,
  db_length integer NOT NULL,
  db_point_length integer NULL DEFAULT NULL,
  db_default_val varchar(20) NULL DEFAULT NULL,
  dict_field varchar(100) NULL DEFAULT NULL,
  dict_table varchar(255) NULL DEFAULT NULL,
  dict_text varchar(100) NULL DEFAULT NULL,
  field_show_type varchar(20) NULL DEFAULT NULL,
  field_href varchar(200) NULL DEFAULT NULL,
  field_length integer NULL DEFAULT NULL,
  field_valid_type varchar(300) NULL DEFAULT NULL,
  field_must_input varchar(2) NULL DEFAULT NULL,
  field_extend_json varchar(500) NULL DEFAULT NULL,
  field_default_value varchar(100) NULL DEFAULT NULL,
  is_query smallint NULL DEFAULT NULL,
  is_show_form smallint NULL DEFAULT NULL,
  is_show_list smallint NULL DEFAULT NULL,
  is_read_only smallint NULL DEFAULT 0,
  query_mode varchar(10) NULL DEFAULT NULL,
  main_table varchar(100) NULL DEFAULT NULL,
  main_field varchar(100) NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(255) NULL DEFAULT NULL,
  converter varchar(255) NULL DEFAULT NULL,
  query_def_val varchar(50) NULL DEFAULT NULL,
  query_dict_text varchar(100) NULL DEFAULT NULL,
  query_dict_field varchar(100) NULL DEFAULT NULL,
  query_dict_table varchar(500) NULL DEFAULT NULL,
  query_show_type varchar(50) NULL DEFAULT NULL,
  query_config_flag varchar(3) NULL DEFAULT NULL,
  query_valid_type varchar(50) NULL DEFAULT NULL,
  query_must_input varchar(3) NULL DEFAULT NULL,
  sort_flag varchar(3) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_cgform_head  (
  id varchar(32) NOT NULL,
  table_name varchar(50) NOT NULL,
  table_type integer NOT NULL,
  table_version integer NULL DEFAULT 1,
  table_txt varchar(200) NOT NULL,
  is_checkbox varchar(5) NOT NULL,
  is_db_synch varchar(20) NOT NULL DEFAULT 'N',
  is_page varchar(5) NOT NULL,
  is_tree varchar(5) NOT NULL,
  id_sequence varchar(200) NULL DEFAULT NULL,
  id_type varchar(100) NULL DEFAULT NULL,
  query_mode varchar(10) NULL DEFAULT NULL,
  relation_type integer NULL DEFAULT NULL,
  sub_table_str varchar(1000) NULL DEFAULT NULL,
  tab_order_num integer NULL DEFAULT NULL,
  tree_parent_id_field varchar(50) NULL DEFAULT NULL,
  tree_id_field varchar(50) NULL DEFAULT NULL,
  tree_fieldname varchar(50) NULL DEFAULT NULL,
  form_category varchar(50) NOT NULL DEFAULT 'bdfl_ptbd',
  form_template varchar(50) NULL DEFAULT NULL,
  form_template_mobile varchar(50) NULL DEFAULT NULL,
  scroll integer NULL DEFAULT 0,
  copy_version integer NULL DEFAULT NULL,
  copy_type integer NULL DEFAULT 0,
  physic_id varchar(32) NULL DEFAULT NULL,
  ext_config_json varchar(1000) NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  theme_template varchar(50) NULL DEFAULT NULL,
  is_des_form varchar(2) NULL DEFAULT NULL,
  des_form_code varchar(50) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  low_app_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_cgform_index  (
  id varchar(36) NOT NULL,
  cgform_head_id varchar(32) NULL DEFAULT NULL,
  index_name varchar(100) NULL DEFAULT NULL,
  index_name_old varchar(100) NULL DEFAULT NULL,
  index_field varchar(500) NULL DEFAULT NULL,
  index_type varchar(32) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  is_db_synch varchar(2) NULL DEFAULT 'N',
  del_flag integer NULL DEFAULT 0,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_cgreport_head  (
  id varchar(36) NOT NULL,
  code varchar(100) NOT NULL,
  name varchar(100) NOT NULL,
  cgr_sql varchar(1000) NOT NULL,
  return_val_field varchar(100) NULL DEFAULT NULL,
  return_txt_field varchar(100) NULL DEFAULT NULL,
  return_type varchar(2) NULL DEFAULT '1',
  db_source varchar(100) NULL DEFAULT NULL,
  content varchar(1000) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  low_app_id varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (code)
);

CREATE TABLE IF NOT EXISTS onl_cgreport_item  (
  id varchar(36) NOT NULL,
  cgrhead_id varchar(36) NOT NULL,
  field_name varchar(36) NOT NULL,
  field_txt varchar(300) NULL DEFAULT NULL,
  field_width integer NULL DEFAULT NULL,
  field_type varchar(10) NULL DEFAULT NULL,
  search_mode varchar(10) NULL DEFAULT NULL,
  is_order integer NULL DEFAULT 0,
  is_search integer NULL DEFAULT 0,
  dict_code varchar(500) NULL DEFAULT NULL,
  field_href varchar(120) NULL DEFAULT NULL,
  is_show integer NULL DEFAULT 1,
  order_num integer NULL DEFAULT NULL,
  replace_val varchar(200) NULL DEFAULT NULL,
  is_total varchar(2) NULL DEFAULT NULL,
  group_title varchar(50) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_cgreport_param  (
  id varchar(36) NOT NULL,
  cgrhead_id varchar(36) NOT NULL,
  param_name varchar(32) NOT NULL,
  param_txt varchar(32) NULL DEFAULT NULL,
  param_value varchar(32) NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_comp  (
  id varchar(32) NOT NULL,
  parent_id varchar(32) NULL DEFAULT NULL,
  comp_name varchar(50) NULL DEFAULT NULL,
  comp_type varchar(20) NULL DEFAULT NULL,
  icon varchar(50) NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  type_id integer NULL DEFAULT NULL,
  comp_config text NULL,
  status varchar(2) NULL DEFAULT '0',
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_dataset_head  (
  id varchar(32) NOT NULL,
  name varchar(100) NOT NULL,
  code varchar(36) NULL DEFAULT NULL,
  parent_id varchar(36) NULL DEFAULT NULL,
  db_source varchar(100) NULL DEFAULT NULL,
  query_sql varchar(5000) NULL DEFAULT '0',
  content varchar(1000) NULL DEFAULT NULL,
  iz_agent varchar(10) NULL DEFAULT '0',
  data_type varchar(50) NULL DEFAULT NULL,
  api_method varchar(10) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  low_app_id varchar(32) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_dataset_item  (
  id varchar(32) NOT NULL,
  head_id varchar(36) NOT NULL,
  field_name varchar(36) NULL DEFAULT NULL,
  field_txt varchar(1000) NULL DEFAULT NULL,
  field_type varchar(10) NULL DEFAULT NULL,
  widget_type varchar(30) NULL DEFAULT NULL,
  dict_code varchar(500) NULL DEFAULT NULL,
  dict_table varchar(125) NULL DEFAULT NULL,
  dict_text varchar(125) NULL DEFAULT NULL,
  iz_show varchar(5) NULL DEFAULT NULL,
  iz_search varchar(10) NULL DEFAULT NULL,
  iz_total varchar(5) NULL DEFAULT NULL,
  search_mode varchar(10) NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_dataset_param  (
  id varchar(36) NOT NULL,
  head_id varchar(36) NOT NULL,
  param_name varchar(32) NOT NULL,
  param_txt varchar(32) NULL DEFAULT NULL,
  param_value varchar(1000) NULL DEFAULT NULL,
  order_num integer NULL DEFAULT NULL,
  iz_search integer NULL DEFAULT NULL,
  widget_type varchar(50) NULL DEFAULT NULL,
  search_mode integer NULL DEFAULT NULL,
  dict_code varchar(255) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_page  (
  id varchar(50) NOT NULL,
  name varchar(100) NULL DEFAULT NULL,
  path varchar(100) NULL DEFAULT NULL,
  background_color varchar(10) NULL DEFAULT NULL,
  background_image varchar(255) NULL DEFAULT NULL,
  design_type integer NULL DEFAULT NULL,
  theme varchar(10) NULL DEFAULT NULL,
  style varchar(20) NULL DEFAULT NULL,
  cover_url varchar(500) NULL DEFAULT NULL,
  des_json varchar(1000) NULL DEFAULT NULL,
  template text NULL,
  protection_code varchar(32) NULL DEFAULT NULL,
  type varchar(64) NULL DEFAULT NULL,
  iz_template varchar(10) NULL DEFAULT '0',
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  low_app_id varchar(50) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  update_count integer NULL DEFAULT 1,
  visits_num integer NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_page_comp  (
  id varchar(32) NOT NULL,
  parent_id varchar(32) NULL DEFAULT NULL,
  page_Id varchar(50) NULL DEFAULT NULL,
  comp_id varchar(32) NULL DEFAULT NULL,
  component varchar(50) NULL DEFAULT NULL,
  config text NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS onl_drag_share  (
  id varchar(32) NOT NULL,
  drag_id varchar(32) NULL DEFAULT NULL,
  preview_url varchar(1000) NULL DEFAULT NULL,
  preview_lock varchar(4) NULL DEFAULT NULL,
  last_update_time timestamp NULL DEFAULT NULL,
  term_of_validity varchar(1) NULL DEFAULT NULL,
  status varchar(1) NULL DEFAULT NULL,
  preview_lock_status varchar(1) NULL DEFAULT NULL,
  share_token varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (drag_id)
);

CREATE TABLE IF NOT EXISTS onl_drag_table_relation  (
  id varchar(50) NOT NULL,
  aggregation_name varchar(100) NULL DEFAULT NULL,
  aggregation_desc varchar(100) NULL DEFAULT NULL,
  relation_forms text NULL,
  filter_condition text NULL,
  header_fields text NULL,
  calculate_fields text NULL,
  validate_info text NULL,
  del_flag smallint NULL DEFAULT NULL,
  low_app_id varchar(50) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS open_api  (
  id varchar(255) NOT NULL,
  name varchar(255) NULL DEFAULT NULL,
  request_method varchar(255) NULL DEFAULT NULL,
  request_url varchar(255) NULL DEFAULT NULL,
  black_list varchar(255) NULL DEFAULT NULL,
  body varchar(255) NULL DEFAULT NULL,
  origin_url varchar(255) NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  create_by varchar(255) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(255) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  headers_json jsonb NULL,
  params_json jsonb NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS open_api_auth  (
  id varchar(255) NOT NULL,
  name varchar(255) NULL DEFAULT NULL,
  ak varchar(255) NULL DEFAULT NULL,
  sk varchar(255) NULL DEFAULT NULL,
  create_by varchar(255) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(255) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  system_user_id varchar(255) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS open_api_log  (
  id varchar(255) NOT NULL,
  api_id varchar(255) NULL DEFAULT NULL,
  call_auth_id varchar(255) NULL DEFAULT NULL,
  call_time timestamp NULL DEFAULT NULL,
  used_time bigint NULL DEFAULT NULL,
  response_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS open_api_permission  (
  id varchar(255) NOT NULL,
  api_id varchar(255) NULL DEFAULT NULL,
  api_auth_id varchar(255) NULL DEFAULT NULL,
  create_by varchar(255) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(255) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS oss_file  (
  id varchar(32) NOT NULL,
  file_name varchar(255) NULL DEFAULT NULL,
  url varchar(1000) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS qrtz_blob_triggers  (
  SCHED_NAME varchar(120) NOT NULL,
  TRIGGER_NAME varchar(200) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  BLOB_DATA bytea NULL,
  PRIMARY KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP),
  CONSTRAINT qrtz_blob_triggers_ibfk_1 FOREIGN KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) REFERENCES qrtz_triggers (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE IF NOT EXISTS qrtz_calendars  (
  SCHED_NAME varchar(120) NOT NULL,
  CALENDAR_NAME varchar(200) NOT NULL,
  CALENDAR bytea NOT NULL,
  PRIMARY KEY (SCHED_NAME, CALENDAR_NAME)
);

CREATE TABLE IF NOT EXISTS qrtz_cron_triggers  (
  SCHED_NAME varchar(120) NOT NULL,
  TRIGGER_NAME varchar(200) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  CRON_EXPRESSION varchar(200) NOT NULL,
  TIME_ZONE_ID varchar(80) NULL DEFAULT NULL,
  PRIMARY KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP),
  CONSTRAINT qrtz_cron_triggers_ibfk_1 FOREIGN KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) REFERENCES qrtz_triggers (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE IF NOT EXISTS qrtz_fired_triggers  (
  SCHED_NAME varchar(120) NOT NULL,
  ENTRY_ID varchar(95) NOT NULL,
  TRIGGER_NAME varchar(200) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  INSTANCE_NAME varchar(200) NOT NULL,
  FIRED_TIME bigint NOT NULL,
  SCHED_TIME bigint NOT NULL,
  PRIORITY integer NOT NULL,
  STATE varchar(16) NOT NULL,
  JOB_NAME varchar(200) NULL DEFAULT NULL,
  JOB_GROUP varchar(200) NULL DEFAULT NULL,
  IS_NONCONCURRENT varchar(1) NULL DEFAULT NULL,
  REQUESTS_RECOVERY varchar(1) NULL DEFAULT NULL,
  PRIMARY KEY (SCHED_NAME, ENTRY_ID)
);

CREATE TABLE IF NOT EXISTS qrtz_job_details  (
  SCHED_NAME varchar(120) NOT NULL,
  JOB_NAME varchar(200) NOT NULL,
  JOB_GROUP varchar(200) NOT NULL,
  DESCRIPTION varchar(250) NULL DEFAULT NULL,
  JOB_CLASS_NAME varchar(250) NOT NULL,
  IS_DURABLE varchar(1) NOT NULL,
  IS_NONCONCURRENT varchar(1) NOT NULL,
  IS_UPDATE_DATA varchar(1) NOT NULL,
  REQUESTS_RECOVERY varchar(1) NOT NULL,
  JOB_DATA bytea NULL,
  PRIMARY KEY (SCHED_NAME, JOB_NAME, JOB_GROUP)
);

CREATE TABLE IF NOT EXISTS qrtz_locks  (
  SCHED_NAME varchar(120) NOT NULL,
  LOCK_NAME varchar(40) NOT NULL,
  PRIMARY KEY (SCHED_NAME, LOCK_NAME)
);

CREATE TABLE IF NOT EXISTS qrtz_paused_trigger_grps  (
  SCHED_NAME varchar(120) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  PRIMARY KEY (SCHED_NAME, TRIGGER_GROUP)
);

CREATE TABLE IF NOT EXISTS qrtz_scheduler_state  (
  SCHED_NAME varchar(120) NOT NULL,
  INSTANCE_NAME varchar(200) NOT NULL,
  LAST_CHECKIN_TIME bigint NOT NULL,
  CHECKIN_INTERVAL bigint NOT NULL,
  PRIMARY KEY (SCHED_NAME, INSTANCE_NAME)
);

CREATE TABLE IF NOT EXISTS qrtz_simple_triggers  (
  SCHED_NAME varchar(120) NOT NULL,
  TRIGGER_NAME varchar(200) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  REPEAT_COUNT bigint NOT NULL,
  REPEAT_INTERVAL bigint NOT NULL,
  TIMES_TRIGGERED bigint NOT NULL,
  PRIMARY KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP),
  CONSTRAINT qrtz_simple_triggers_ibfk_1 FOREIGN KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) REFERENCES qrtz_triggers (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE IF NOT EXISTS qrtz_simprop_triggers  (
  SCHED_NAME varchar(120) NOT NULL,
  TRIGGER_NAME varchar(200) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  STR_PROP_1 varchar(512) NULL DEFAULT NULL,
  STR_PROP_2 varchar(512) NULL DEFAULT NULL,
  STR_PROP_3 varchar(512) NULL DEFAULT NULL,
  INT_PROP_1 integer NULL DEFAULT NULL,
  INT_PROP_2 integer NULL DEFAULT NULL,
  LONG_PROP_1 bigint NULL DEFAULT NULL,
  LONG_PROP_2 bigint NULL DEFAULT NULL,
  DEC_PROP_1 decimal(13, 4) NULL DEFAULT NULL,
  DEC_PROP_2 decimal(13, 4) NULL DEFAULT NULL,
  BOOL_PROP_1 varchar(1) NULL DEFAULT NULL,
  BOOL_PROP_2 varchar(1) NULL DEFAULT NULL,
  PRIMARY KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP),
  CONSTRAINT qrtz_simprop_triggers_ibfk_1 FOREIGN KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) REFERENCES qrtz_triggers (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE IF NOT EXISTS qrtz_triggers  (
  SCHED_NAME varchar(120) NOT NULL,
  TRIGGER_NAME varchar(200) NOT NULL,
  TRIGGER_GROUP varchar(200) NOT NULL,
  JOB_NAME varchar(200) NOT NULL,
  JOB_GROUP varchar(200) NOT NULL,
  DESCRIPTION varchar(250) NULL DEFAULT NULL,
  NEXT_FIRE_TIME bigint NULL DEFAULT NULL,
  PREV_FIRE_TIME bigint NULL DEFAULT NULL,
  PRIORITY integer NULL DEFAULT NULL,
  TRIGGER_STATE varchar(16) NOT NULL,
  TRIGGER_TYPE varchar(8) NOT NULL,
  START_TIME bigint NOT NULL,
  END_TIME bigint NULL DEFAULT NULL,
  CALENDAR_NAME varchar(200) NULL DEFAULT NULL,
  MISFIRE_INSTR smallint NULL DEFAULT NULL,
  JOB_DATA bytea NULL,
  PRIMARY KEY (SCHED_NAME, TRIGGER_NAME, TRIGGER_GROUP),
  CONSTRAINT qrtz_triggers_ibfk_1 FOREIGN KEY (SCHED_NAME, JOB_NAME, JOB_GROUP) REFERENCES qrtz_job_details (SCHED_NAME, JOB_NAME, JOB_GROUP) ON DELETE RESTRICT ON UPDATE RESTRICT
);

CREATE TABLE IF NOT EXISTS rep_demo_dxtj  (
  id varchar(32) NOT NULL,
  name varchar(50) NULL DEFAULT NULL,
  gtime timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  jphone varchar(125) NULL DEFAULT NULL,
  birth timestamp NULL DEFAULT NULL,
  hukou varchar(32) NULL DEFAULT NULL,
  laddress varchar(125) NULL DEFAULT NULL,
  jperson varchar(32) NULL DEFAULT NULL,
  sex varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS rep_demo_employee  (
  id varchar(10) NOT NULL,
  num varchar(50) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  sex varchar(10) NULL DEFAULT NULL,
  birthday timestamp NULL DEFAULT NULL,
  nation varchar(30) NULL DEFAULT NULL,
  political varchar(30) NULL DEFAULT NULL,
  native_place varchar(30) NULL DEFAULT NULL,
  height varchar(30) NULL DEFAULT NULL,
  weight varchar(30) NULL DEFAULT NULL,
  health varchar(30) NULL DEFAULT NULL,
  id_card varchar(80) NULL DEFAULT NULL,
  education varchar(30) NULL DEFAULT NULL,
  school varchar(80) NULL DEFAULT NULL,
  major varchar(80) NULL DEFAULT NULL,
  address varchar(100) NULL DEFAULT NULL,
  zip_code varchar(30) NULL DEFAULT NULL,
  email varchar(30) NULL DEFAULT NULL,
  phone varchar(30) NULL DEFAULT NULL,
  foreign_language varchar(30) NULL DEFAULT NULL,
  foreign_language_level varchar(30) NULL DEFAULT NULL,
  computer_level varchar(30) NULL DEFAULT NULL,
  graduation_time timestamp NULL DEFAULT NULL,
  arrival_time timestamp NULL DEFAULT NULL,
  positional_titles varchar(30) NULL DEFAULT NULL,
  education_experience text NULL,
  work_experience text NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  del_flag smallint NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS rep_demo_gongsi  (
  id integer NOT NULL SERIAL,
  gname varchar(125) NOT NULL,
  gdata varchar(255) NOT NULL,
  tdata varchar(125) NOT NULL,
  didian varchar(255) NOT NULL,
  zhaiyao varchar(255) NOT NULL,
  num varchar(255) NOT NULL,
  PRIMARY KEY (id)
) SERIAL = 3;

-- ----------------------------
-- Records of rep_demo_gongsi
-- ----------------------------
INSERT INTO rep_demo_gongsi VALUES (1, '北京天山海世界', '2020-02-30 11:12:25', '2020-02-25', '天山大厦', '1', '2399845661');

CREATE TABLE IF NOT EXISTS rep_demo_jianpiao  (
  id integer NOT NULL SERIAL,
  bnum varchar(125) NOT NULL,
  ftime varchar(125) NOT NULL,
  sfkong varchar(125) NOT NULL,
  kaishi varchar(125) NOT NULL,
  jieshu varchar(125) NOT NULL,
  hezairen varchar(125) NOT NULL,
  jpnum varchar(125) NOT NULL,
  shihelv varchar(125) NOT NULL,
  s_id integer NOT NULL,
  PRIMARY KEY (id)
) SERIAL = 87;

-- ----------------------------
-- Records of rep_demo_jianpiao
-- ----------------------------
INSERT INTO rep_demo_jianpiao VALUES (1, 'K7725', '21:13', '否', '秦皇岛', '邯郸', '300', '258', '86', 1);

CREATE TABLE IF NOT EXISTS rep_demo_order_main  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  order_code varchar(32) NULL DEFAULT NULL,
  order_date timestamp NULL DEFAULT NULL,
  descc varchar(100) NULL DEFAULT NULL,
  xiala varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS rep_demo_order_product  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  product_name varchar(32) NULL DEFAULT NULL,
  price double(32, 0) NULL DEFAULT NULL,
  num integer NULL DEFAULT NULL,
  descc varchar(32) NULL DEFAULT NULL,
  order_fk_id varchar(32) NOT NULL,
  pro_type varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_announcement  (
  id varchar(32) NOT NULL,
  titile varchar(100) NULL DEFAULT NULL,
  msg_content text NULL,
  start_time timestamp NULL DEFAULT NULL,
  end_time timestamp NULL DEFAULT NULL,
  sender varchar(100) NULL DEFAULT NULL,
  priority varchar(255) NULL DEFAULT NULL,
  msg_category varchar(10) NOT NULL DEFAULT '2',
  msg_type varchar(10) NULL DEFAULT NULL,
  send_status varchar(10) NULL DEFAULT NULL,
  send_time timestamp NULL DEFAULT NULL,
  cancel_time timestamp NULL DEFAULT NULL,
  del_flag varchar(1) NULL DEFAULT NULL,
  bus_type varchar(20) NULL DEFAULT NULL,
  bus_id varchar(50) NULL DEFAULT NULL,
  open_type varchar(20) NULL DEFAULT NULL,
  open_page varchar(255) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  user_ids text NULL,
  msg_abstract text NULL,
  dt_task_id varchar(100) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  files text NULL,
  visits_num integer NULL DEFAULT NULL,
  iz_top integer NULL DEFAULT 0,
  iz_approval varchar(10) NULL DEFAULT NULL,
  bpm_status varchar(10) NULL DEFAULT NULL,
  msg_classify varchar(255) NULL DEFAULT NULL,
  notice_type varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_announcement_send  (
  id varchar(32) NOT NULL,
  annt_id varchar(32) NULL DEFAULT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  read_flag integer NULL DEFAULT NULL,
  read_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  star_flag varchar(10) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_category  (
  id varchar(36) NOT NULL,
  pid varchar(36) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  code varchar(100) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  has_child varchar(3) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  PRIMARY KEY (id),
  UNIQUE (code)
);

CREATE TABLE IF NOT EXISTS sys_check_rule  (
  id varchar(32) NOT NULL,
  rule_name varchar(100) NULL DEFAULT NULL,
  rule_code varchar(100) NULL DEFAULT NULL,
  rule_json varchar(1024) NULL DEFAULT NULL,
  rule_description varchar(200) NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (rule_code)
);

CREATE TABLE IF NOT EXISTS sys_comment  (
  id varchar(32) NOT NULL,
  table_name varchar(50) NOT NULL,
  table_data_id varchar(32) NOT NULL,
  from_user_id varchar(32) NOT NULL,
  to_user_id varchar(32) NULL DEFAULT NULL,
  comment_id varchar(32) NULL DEFAULT NULL,
  comment_content varchar(255) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_data_log  (
  id varchar(32) NOT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_name varchar(100) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  data_table varchar(200) NULL DEFAULT NULL,
  data_id varchar(32) NULL DEFAULT NULL,
  data_content text NULL,
  data_version integer NULL DEFAULT NULL,
  type varchar(20) NULL DEFAULT 'jsonb',
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_data_source  (
  id varchar(36) NOT NULL,
  code varchar(100) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  remark varchar(200) NULL DEFAULT NULL,
  db_type varchar(10) NULL DEFAULT NULL,
  db_driver varchar(100) NULL DEFAULT NULL,
  db_url varchar(500) NULL DEFAULT NULL,
  db_name varchar(100) NULL DEFAULT NULL,
  db_username varchar(100) NULL DEFAULT NULL,
  db_password varchar(100) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  PRIMARY KEY (id),
  UNIQUE (code)
);

CREATE TABLE IF NOT EXISTS sys_depart  (
  id varchar(32) NOT NULL,
  parent_id varchar(32) NULL DEFAULT NULL,
  depart_name varchar(100) NOT NULL,
  depart_name_en varchar(500) NULL DEFAULT NULL,
  depart_name_abbr varchar(500) NULL DEFAULT NULL,
  depart_order integer NULL DEFAULT 0,
  description varchar(500) NULL DEFAULT NULL,
  org_category varchar(10) NOT NULL DEFAULT '1',
  org_type varchar(10) NULL DEFAULT NULL,
  org_code varchar(64) NOT NULL,
  mobile varchar(32) NULL DEFAULT NULL,
  fax varchar(32) NULL DEFAULT NULL,
  address varchar(100) NULL DEFAULT NULL,
  memo varchar(500) NULL DEFAULT NULL,
  status varchar(1) NULL DEFAULT NULL,
  del_flag varchar(1) NULL DEFAULT NULL,
  qywx_identifier varchar(100) NULL DEFAULT NULL,
  ding_identifier varchar(100) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  iz_leaf smallint NULL DEFAULT 0,
  position_id varchar(32) NULL DEFAULT NULL,
  dep_post_parent_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (org_code)
);

CREATE TABLE IF NOT EXISTS sys_depart_permission  (
  id varchar(32) NOT NULL,
  depart_id varchar(32) NULL DEFAULT NULL,
  permission_id varchar(32) NULL DEFAULT NULL,
  data_rule_ids varchar(1000) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_depart_role  (
  id varchar(32) NOT NULL,
  depart_id varchar(32) NULL DEFAULT NULL,
  role_name varchar(200) NULL DEFAULT NULL,
  role_code varchar(100) NULL DEFAULT NULL,
  description varchar(255) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_depart_role_permission  (
  id varchar(32) NOT NULL,
  depart_id varchar(32) NULL DEFAULT NULL,
  role_id varchar(32) NULL DEFAULT NULL,
  permission_id varchar(32) NULL DEFAULT NULL,
  data_rule_ids varchar(1000) NULL DEFAULT NULL,
  operate_date timestamp NULL DEFAULT NULL,
  operate_ip varchar(20) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_depart_role_user  (
  id varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  drole_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_dict  (
  id varchar(32) NOT NULL,
  dict_name varchar(100) NOT NULL,
  dict_code varchar(100) NOT NULL,
  description varchar(255) NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  type integer UNSIGNED ZEROFILL NULL DEFAULT 0,
  tenant_id integer NULL DEFAULT 0,
  low_app_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (dict_code)
);

CREATE TABLE IF NOT EXISTS sys_dict_item  (
  id varchar(32) NOT NULL,
  dict_id varchar(32) NULL DEFAULT NULL,
  item_text varchar(100) NOT NULL,
  item_value varchar(100) NOT NULL,
  item_color varchar(10) NULL DEFAULT NULL,
  description varchar(255) NULL DEFAULT NULL,
  sort_order integer NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_files  (
  id varchar(32) NOT NULL,
  file_name varchar(255) NULL DEFAULT NULL,
  url varchar(1000) NULL DEFAULT NULL,
  file_type varchar(20) NULL DEFAULT NULL,
  store_type varchar(20) NULL DEFAULT NULL,
  parent_id varchar(32) NULL DEFAULT NULL,
  tenant_id varchar(100) NULL DEFAULT NULL,
  file_size double(13, 2) NULL DEFAULT NULL,
  iz_folder varchar(2) NULL DEFAULT NULL,
  iz_root_folder varchar(2) NULL DEFAULT NULL,
  iz_star varchar(2) NULL DEFAULT NULL,
  down_count integer NULL DEFAULT NULL,
  read_count integer NULL DEFAULT NULL,
  share_url varchar(255) NULL DEFAULT NULL,
  share_perms varchar(2) NULL DEFAULT NULL,
  enable_down varchar(2) NULL DEFAULT NULL,
  enable_updat varchar(2) NULL DEFAULT NULL,
  del_flag varchar(2) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_fill_rule  (
  id varchar(32) NOT NULL,
  rule_name varchar(100) NULL DEFAULT NULL,
  rule_code varchar(100) NULL DEFAULT NULL,
  rule_class varchar(100) NULL DEFAULT NULL,
  rule_params varchar(200) NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (rule_code)
);

CREATE TABLE IF NOT EXISTS sys_form_file  (
  id varchar(32) NOT NULL,
  table_name varchar(50) NOT NULL,
  table_data_id varchar(32) NOT NULL,
  file_id varchar(32) NULL DEFAULT NULL,
  file_type varchar(20) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_gateway_route  (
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

CREATE TABLE IF NOT EXISTS sys_log  (
  id varchar(32) NOT NULL,
  log_type integer NULL DEFAULT NULL,
  log_content text NULL,
  operate_type integer NULL DEFAULT NULL,
  userid varchar(32) NULL DEFAULT NULL,
  username varchar(100) NULL DEFAULT NULL,
  ip varchar(100) NULL DEFAULT NULL,
  method varchar(1000) NULL DEFAULT NULL,
  request_url varchar(255) NULL DEFAULT NULL,
  request_param text NULL,
  request_type varchar(10) NULL DEFAULT NULL,
  cost_time bigint NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  client_type varchar(5) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_permission  (
  id varchar(32) NOT NULL,
  parent_id varchar(32) NULL DEFAULT NULL,
  name varchar(255) NULL DEFAULT NULL,
  url varchar(255) NULL DEFAULT NULL,
  component varchar(255) NULL DEFAULT NULL,
  is_route smallint NULL DEFAULT 1,
  component_name varchar(255) NULL DEFAULT NULL,
  redirect varchar(255) NULL DEFAULT NULL,
  menu_type integer NULL DEFAULT NULL,
  perms varchar(255) NULL DEFAULT NULL,
  perms_type varchar(10) NULL DEFAULT '0',
  sort_no double(8, 2) NULL DEFAULT NULL,
  always_show smallint NULL DEFAULT NULL,
  icon varchar(255) NULL DEFAULT NULL,
  is_leaf smallint NULL DEFAULT NULL,
  keep_alive smallint NULL DEFAULT NULL,
  hidden smallint NULL DEFAULT 0,
  hide_tab smallint NULL DEFAULT NULL,
  description varchar(255) NULL DEFAULT NULL,
  create_by varchar(255) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(255) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  del_flag integer NULL DEFAULT 0,
  rule_flag integer NULL DEFAULT 0,
  status varchar(2) NULL DEFAULT NULL,
  internal_or_external smallint NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_permission_data_rule  (
  id varchar(32) NOT NULL,
  permission_id varchar(32) NULL DEFAULT NULL,
  rule_name varchar(50) NULL DEFAULT NULL,
  rule_column varchar(50) NULL DEFAULT NULL,
  rule_conditions varchar(50) NULL DEFAULT NULL,
  rule_value varchar(300) NULL DEFAULT NULL,
  status varchar(3) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_position  (
  id varchar(32) NOT NULL,
  code varchar(100) NULL DEFAULT NULL,
  name varchar(100) NULL DEFAULT NULL,
  post_level integer NULL DEFAULT NULL,
  company_id varchar(255) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(50) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  PRIMARY KEY (id),
  UNIQUE (code)
);

CREATE TABLE IF NOT EXISTS sys_quartz_job  (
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

CREATE TABLE IF NOT EXISTS sys_role  (
  id varchar(32) NOT NULL,
  role_name varchar(200) NULL DEFAULT NULL,
  role_code varchar(100) NOT NULL,
  description varchar(255) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  PRIMARY KEY (id),
  UNIQUE (role_code)
);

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

CREATE TABLE IF NOT EXISTS sys_role_permission  (
  id varchar(32) NOT NULL,
  role_id varchar(32) NULL DEFAULT NULL,
  permission_id varchar(32) NULL DEFAULT NULL,
  data_rule_ids varchar(1000) NULL DEFAULT NULL,
  operate_date timestamp NULL DEFAULT NULL,
  operate_ip varchar(100) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_sms  (
  id varchar(32) NOT NULL,
  es_title varchar(100) NULL DEFAULT NULL,
  es_type varchar(50) NULL DEFAULT NULL,
  es_receiver varchar(50) NULL DEFAULT NULL,
  es_param varchar(1000) NULL DEFAULT NULL,
  es_content text NULL,
  es_send_time timestamp NULL DEFAULT NULL,
  es_send_status varchar(1) NULL DEFAULT NULL,
  es_send_num integer NULL DEFAULT NULL,
  es_result varchar(255) NULL DEFAULT NULL,
  remark varchar(500) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_sms_template  (
  id varchar(32) NOT NULL,
  template_name varchar(50) NULL DEFAULT NULL,
  template_code varchar(32) NOT NULL,
  template_type varchar(1) NOT NULL,
  template_category varchar(10) NULL DEFAULT NULL,
  template_content varchar(1000) NOT NULL,
  template_test_json varchar(1000) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  use_status varchar(1) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (template_code)
);

CREATE TABLE IF NOT EXISTS sys_table_white_list  (
  id varchar(32) NOT NULL,
  table_name varchar(100) NULL DEFAULT NULL,
  field_name varchar(200) NULL DEFAULT NULL,
  status varchar(10) NULL DEFAULT '1',
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (table_name)
);

CREATE TABLE IF NOT EXISTS sys_tenant  (
  id integer NOT NULL,
  name varchar(100) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(100) NULL DEFAULT NULL,
  begin_date timestamp NULL DEFAULT NULL,
  end_date timestamp NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  trade varchar(10) NULL DEFAULT NULL,
  company_size varchar(10) NULL DEFAULT NULL,
  company_address varchar(100) NULL DEFAULT NULL,
  company_logo varchar(200) NULL DEFAULT NULL,
  house_number varchar(10) NULL DEFAULT NULL,
  work_place varchar(100) NULL DEFAULT NULL,
  secondary_domain varchar(50) NULL DEFAULT NULL,
  login_bkgd_img varchar(200) NULL DEFAULT NULL,
  position varchar(10) NULL DEFAULT NULL,
  department varchar(10) NULL DEFAULT NULL,
  del_flag smallint NULL DEFAULT 0,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  apply_status integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_tenant_pack  (
  id varchar(32) NOT NULL,
  tenant_id integer NULL DEFAULT NULL,
  pack_name varchar(20) NULL DEFAULT NULL,
  status varchar(1) NULL DEFAULT NULL,
  remarks varchar(100) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time date NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time date NULL DEFAULT NULL,
  pack_code varchar(50) NULL DEFAULT NULL,
  pack_type varchar(10) NULL DEFAULT 'custom',
  iz_sysn varchar(1) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_tenant_pack_perms  (
  id varchar(32) NOT NULL,
  pack_id varchar(32) NULL DEFAULT NULL,
  permission_id varchar(32) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time date NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time date NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_tenant_pack_user  (
  id varchar(32) NOT NULL,
  pack_id varchar(32) NULL DEFAULT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  status integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_third_account  (
  id varchar(32) NOT NULL,
  sys_user_id varchar(32) NULL DEFAULT NULL,
  avatar varchar(255) NULL DEFAULT NULL,
  status smallint NULL DEFAULT NULL,
  del_flag smallint NULL DEFAULT NULL,
  realname varchar(100) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  third_user_uuid varchar(100) NULL DEFAULT NULL,
  third_user_id varchar(100) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  third_type varchar(50) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (third_type, third_user_id),
  UNIQUE (third_user_id, third_type, tenant_id),
  UNIQUE (third_user_uuid, third_type, tenant_id)
);

CREATE TABLE IF NOT EXISTS sys_third_app_config  (
  id varchar(32) NOT NULL,
  tenant_id integer NOT NULL DEFAULT 0,
  agent_id varchar(20) NULL DEFAULT NULL,
  client_id varchar(50) NULL DEFAULT NULL,
  client_secret varchar(100) NULL DEFAULT NULL,
  corp_id varchar(100) NULL DEFAULT NULL,
  third_type varchar(20) NULL DEFAULT NULL,
  status integer NULL DEFAULT 1,
  create_time timestamp NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_user  (
  id varchar(32) NOT NULL,
  username varchar(100) NULL DEFAULT NULL,
  realname varchar(100) NULL DEFAULT NULL,
  password varchar(255) NULL DEFAULT NULL,
  salt varchar(45) NULL DEFAULT NULL,
  avatar varchar(255) NULL DEFAULT NULL,
  birthday date NULL DEFAULT NULL,
  sex smallint NULL DEFAULT NULL,
  email varchar(45) NULL DEFAULT NULL,
  phone varchar(45) NULL DEFAULT NULL,
  org_code varchar(64) NULL DEFAULT NULL,
  status smallint NULL DEFAULT NULL,
  del_flag smallint NULL DEFAULT NULL,
  third_id varchar(100) NULL DEFAULT NULL,
  third_type varchar(100) NULL DEFAULT NULL,
  activiti_sync smallint NULL DEFAULT NULL,
  work_no varchar(100) NULL DEFAULT NULL,
  telephone varchar(45) NULL DEFAULT NULL,
  create_by varchar(32) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(32) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  user_identity smallint NULL DEFAULT NULL,
  depart_ids varchar(1000) NULL DEFAULT NULL,
  client_id varchar(64) NULL DEFAULT NULL,
  login_tenant_id integer NULL DEFAULT NULL,
  bpm_status varchar(2) NULL DEFAULT NULL,
  sign_enable smallint NULL DEFAULT NULL,
  sign varchar(500) NULL DEFAULT NULL,
  main_dep_post_id varchar(32) NULL DEFAULT NULL,
  position_type varchar(32) NULL DEFAULT NULL,
  last_pwd_update_time timestamp NULL DEFAULT NULL,
  sort integer NULL DEFAULT NULL,
  iz_hide_contact varchar(1) NULL DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (work_no),
  UNIQUE (username),
  UNIQUE (phone),
  UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS sys_user_dep_post  (
  id varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  dep_id varchar(32) NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS sys_user_depart  (
  ID varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  dep_id varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (ID),
  UNIQUE (user_id, dep_id)
);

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

CREATE TABLE IF NOT EXISTS sys_user_role  (
  id varchar(32) NOT NULL,
  user_id varchar(32) NULL DEFAULT NULL,
  role_id varchar(32) NULL DEFAULT NULL,
  tenant_id integer NULL DEFAULT 0,
  PRIMARY KEY (id)
);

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

CREATE TABLE IF NOT EXISTS test_demo  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  name varchar(200) NULL DEFAULT NULL,
  sex varchar(32) NULL DEFAULT NULL,
  age integer NULL DEFAULT NULL,
  descc varchar(500) NULL DEFAULT NULL,
  birthday timestamp NULL DEFAULT NULL,
  user_code varchar(32) NULL DEFAULT NULL,
  file_kk varchar(500) NULL DEFAULT NULL,
  top_pic varchar(500) NULL DEFAULT NULL,
  chegnshi varchar(300) NULL DEFAULT NULL,
  ceck varchar(32) NULL DEFAULT NULL,
  xiamuti varchar(100) NULL DEFAULT NULL,
  search_sel varchar(100) NULL DEFAULT NULL,
  pop varchar(32) NULL DEFAULT NULL,
  sel_table varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_enhance_select  (
  id varchar(36) NOT NULL,
  province varchar(100) NULL DEFAULT NULL,
  city varchar(100) NULL DEFAULT NULL,
  area varchar(100) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_note  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  name varchar(32) NULL DEFAULT NULL,
  age integer NULL DEFAULT NULL,
  sex varchar(32) NULL DEFAULT NULL,
  birthday timestamp NULL DEFAULT NULL,
  contents varchar(500) NULL DEFAULT NULL,
  year date NULL DEFAULT NULL,
  sheng varchar(32) NULL DEFAULT NULL,
  month date NULL DEFAULT NULL,
  begin_time date NULL DEFAULT NULL,
  long_ids bigint NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_online_link  (
  id varchar(32) NOT NULL,
  pid varchar(32) NULL DEFAULT NULL,
  name varchar(255) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_order_customer  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  name varchar(32) NULL DEFAULT NULL,
  sex varchar(32) NULL DEFAULT NULL,
  age integer NULL DEFAULT NULL,
  birthday date NULL DEFAULT NULL,
  order_id varchar(32) NULL DEFAULT NULL,
  address varchar(300) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_order_main  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  order_code varchar(32) NULL DEFAULT NULL,
  order_date timestamp NULL DEFAULT NULL,
  descc varchar(100) NULL DEFAULT NULL,
  xiala varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_order_product  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  product_name varchar(32) NULL DEFAULT NULL,
  price double(32, 0) NULL DEFAULT NULL,
  num integer NULL DEFAULT NULL,
  descc varchar(32) NULL DEFAULT NULL,
  order_fk_id varchar(32) NOT NULL,
  pro_type varchar(32) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_person  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sex varchar(32) NULL DEFAULT NULL,
  name varchar(200) NULL DEFAULT NULL,
  content text NULL,
  be_date timestamp NULL DEFAULT NULL,
  qj_days integer NULL DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS test_shoptype_tree  (
  id varchar(36) NOT NULL,
  create_by varchar(50) NULL DEFAULT NULL,
  create_time timestamp NULL DEFAULT NULL,
  update_by varchar(50) NULL DEFAULT NULL,
  update_time timestamp NULL DEFAULT NULL,
  sys_org_code varchar(64) NULL DEFAULT NULL,
  type_name varchar(32) NULL DEFAULT NULL,
  pic varchar(500) NULL DEFAULT NULL,
  pid varchar(32) NULL DEFAULT NULL,
  has_child varchar(3) NULL DEFAULT NULL,
  PRIMARY KEY (id)
);


