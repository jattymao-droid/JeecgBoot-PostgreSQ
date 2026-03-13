import psycopg2

conn = psycopg2.connect(host='127.0.0.1', port=5432, database='jeecgboot', user='postgres', password='mm5621528')
cur = conn.cursor()

# Add missing columns to sys_permission table
columns_to_add = [
    ('is_route', 'integer DEFAULT 0'),
    ('component_name', 'character varying(100)'),
    ('redirect', 'character varying(200)'),
    ('perms', 'character varying(100)'),
    ('perms_type', 'character varying(10)'),
    ('always_show', 'integer DEFAULT 0'),
    ('keep_alive', 'integer DEFAULT 0'),
    ('hidden', 'integer DEFAULT 0'),
    ('hide_tab', 'integer DEFAULT 0'),
    ('rule_flag', 'integer DEFAULT 0'),
    ('status', 'character varying(10)'),
    ('internal_or_external', 'integer DEFAULT 0'),
]

for col_name, col_def in columns_to_add:
    try:
        cur.execute(f"ALTER TABLE sys_permission ADD COLUMN {col_name} {col_def}")
        print(f"Added column: {col_name}")
    except psycopg2.errors.DuplicateColumn:
        print(f"Column already exists: {col_name}")

conn.commit()
conn.close()
print("Done!")
