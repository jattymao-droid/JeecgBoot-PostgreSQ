DO $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = current_schema()
      AND table_name = 'sys_log'
      AND column_name = 'log_type'
      AND data_type ILIKE '%character%'
  ) THEN
    EXECUTE '
      ALTER TABLE sys_log
        ALTER COLUMN log_type TYPE integer
        USING CASE
                WHEN log_type IS NULL THEN NULL
                WHEN log_type ~ ''^[0-9]+$'' THEN log_type::integer
                ELSE NULL
              END
    ';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = current_schema()
      AND table_name = 'sys_log'
      AND column_name = 'operate_type'
      AND data_type ILIKE '%character%'
  ) THEN
    EXECUTE '
      ALTER TABLE sys_log
        ALTER COLUMN operate_type TYPE integer
        USING CASE
                WHEN operate_type IS NULL THEN NULL
                WHEN operate_type ~ ''^[0-9]+$'' THEN operate_type::integer
                ELSE NULL
              END
    ';
  END IF;

  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = current_schema()
      AND table_name = 'sys_log'
      AND column_name = 'tenant_id'
      AND data_type ILIKE '%character%'
  ) THEN
    EXECUTE '
      ALTER TABLE sys_log
        ALTER COLUMN tenant_id TYPE integer
        USING CASE
                WHEN tenant_id IS NULL THEN NULL
                WHEN tenant_id ~ ''^[0-9]+$'' THEN tenant_id::integer
                ELSE NULL
              END
    ';
  END IF;

  EXECUTE 'ALTER TABLE sys_log ADD COLUMN IF NOT EXISTS update_by varchar(32) NULL';
  EXECUTE 'ALTER TABLE sys_log ADD COLUMN IF NOT EXISTS update_time timestamp NULL';
END $$;
