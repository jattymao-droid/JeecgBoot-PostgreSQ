#!/usr/bin/env python3
"""
Fix admin user password in PostgreSQL database
JeecgBoot uses salted password encryption, not plain MD5
"""
import psycopg2
import hashlib
import sys

# PostgreSQL connection parameters
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

def md5_hash(text):
    """Generate MD5 hash"""
    return hashlib.md5(text.encode()).hexdigest()

def encrypt_password(username, password, salt):
    """
    Encrypt password using JeecgBoot's PasswordUtil logic
    PasswordUtil.encrypt(username, password, salt)
    Formula: MD5(MD5(password) + salt)
    """
    # Step 1: MD5 hash the password
    password_md5 = md5_hash(password)
    # Step 2: Concatenate with salt and MD5 again
    combined = password_md5 + salt
    encrypted = md5_hash(combined)
    return encrypted

def fix_admin_password():
    """Fix admin user password"""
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
        
        # Admin credentials
        username = "admin"
        password = "123456"
        salt = ""  # Empty salt for admin user
        
        # Encrypt password
        encrypted_password = encrypt_password(username, password, salt)
        
        print(f"Fixing admin user password...")
        print(f"Username: {username}")
        print(f"Password: {password}")
        print(f"Salt: '{salt}'")
        print(f"Encrypted Password: {encrypted_password}")
        
        # Update admin user password
        update_sql = """
            UPDATE sys_user 
            SET password = %s, salt = %s 
            WHERE username = %s
        """
        
        cursor.execute(update_sql, (encrypted_password, salt, username))
        conn.commit()
        
        # Verify the update
        cursor.execute("SELECT id, username, password, salt FROM sys_user WHERE username = %s", (username,))
        result = cursor.fetchone()
        
        if result:
            print(f"\n✓ Admin user password updated successfully!")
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
        return False

if __name__ == "__main__":
    if fix_admin_password():
        print("\n✓ Password fix completed successfully!")
        print("You can now login with:")
        print("  Username: admin")
        print("  Password: 123456")
        sys.exit(0)
    else:
        print("\n✗ Password fix failed!")
        sys.exit(1)
