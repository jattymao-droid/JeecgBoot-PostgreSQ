DO $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = current_schema()
      AND table_name = 'sys_role_index'
      AND column_name = 'relation_type'
  ) THEN
    ALTER TABLE sys_role_index
      ALTER COLUMN relation_type TYPE varchar(20)
      USING relation_type::varchar;
  END IF;
END $$;
