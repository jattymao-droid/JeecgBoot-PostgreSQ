#!/usr/bin/env python3
"""
Update admin password to match what Java PasswordUtil.encrypt(username, password, salt) produces
"""
import psycopg2

# PostgreSQL connection parameters
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

def update_password():
    """Update admin user password to match Java computation"""
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD
        )
        cursor = conn.cursor()
        
        # From the Java logs, when calling encrypt(username, password, salt):
        # username = "admin"
        # password = "123456"
        # salt = "63293188"
        # The Java code computed: 8ca1e641c2bc5040
        
        username = "admin"
        java_computed_hash = "8ca1e641c2bc5040"
        salt = "63293188"
        
        print(f"Updating admin user password to match Java computation...")
        print(f"Username: {username}")
        print(f"New Password Hash: {java_computed_hash}")
        print(f"Salt: '{salt}'")
        print()
        
        # Update admin user password
        update_sql = """
            UPDATE sys_user 
            SET password = %s, salt = %s 
            WHERE username = %s
        """
        
        cursor.execute(update_sql, (java_computed_hash, salt, username))
        conn.commit()
        
        # Verify the update
        cursor.execute("SELECT id, username, password, salt FROM sys_user WHERE username = %s", (username,))
        result = cursor.fetchone()
        
        if result:
            print(f"✓ Admin user password updated successfully!")
            print(f"  ID: {result[0]}")
            print(f"  Username: {result[1]}")
            print(f"  Password Hash: {result[2]}")
            print(f"  Salt: '{result[3]}'")
        else:
            print(f"✗ Admin user not found!")
            return False
        
        cursor.close()
        conn.close()
        return True
        
    except psycopg2.Error as e:
        print(f"✗ Database error: {e}")
        return False
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    if update_password():
        print("\n✓ Password update completed successfully!")
        print("You can now login with:")
        print("  Username: admin")
        print("  Password: 123456")
    else:
        print("\n✗ Password update failed!")
