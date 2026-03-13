#!/usr/bin/env python3
"""
Execute PostgreSQL initialization SQL to create all required tables
"""
import psycopg2
import sys

# PostgreSQL connection parameters
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

def execute_sql_file(sql_file_path):
    """Execute SQL file against PostgreSQL database"""
    try:
        # Connect to PostgreSQL
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD
        )
        cursor = conn.cursor()
        
        # Read SQL file
        with open(sql_file_path, 'r', encoding='utf-8') as f:
            sql_content = f.read()
        
        # Execute SQL
        print(f"Executing SQL from {sql_file_path}...")
        cursor.execute(sql_content)
        conn.commit()
        
        print("✓ SQL execution completed successfully!")
        print(f"✓ Tables created and data inserted")
        
        # Verify tables were created
        cursor.execute("""
            SELECT table_name FROM information_schema.tables 
            WHERE table_schema = 'public' AND table_name LIKE 'sys_%'
            ORDER BY table_name
        """)
        tables = cursor.fetchall()
        print(f"\n✓ Created {len(tables)} system tables:")
        for table in tables:
            print(f"  - {table[0]}")
        
        # Verify admin user exists
        cursor.execute("SELECT COUNT(*) FROM sys_user WHERE username = 'admin'")
        admin_count = cursor.fetchone()[0]
        if admin_count > 0:
            print(f"\n✓ Admin user created successfully")
            print(f"  Username: admin")
            print(f"  Password: 123456 (MD5: e10adc3949ba59abbe56e057f20f883e)")
        
        cursor.close()
        conn.close()
        return True
        
    except psycopg2.Error as e:
        print(f"✗ Database error: {e}")
        return False
    except FileNotFoundError:
        print(f"✗ SQL file not found: {sql_file_path}")
        return False
    except Exception as e:
        print(f"✗ Error: {e}")
        return False

if __name__ == "__main__":
    # Use the Flyway migration script
    sql_file = "JeecgBoot/jeecg-boot/jeecg-module-system/jeecg-system-start/src/main/resources/flyway/sql/postgresql/V2.0.0__create_all_tables.sql"
    
    if execute_sql_file(sql_file):
        print("\n✓ Database initialization completed successfully!")
        sys.exit(0)
    else:
        print("\n✗ Database initialization failed!")
        sys.exit(1)
