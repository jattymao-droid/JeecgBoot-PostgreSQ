#!/usr/bin/env python3
"""
Create a test user with a simple password
"""
import psycopg2
import hashlib
import uuid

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
    """Encrypt password using JeecgBoot's algorithm"""
    password_md5 = md5_hash(password)
    combined = password_md5 + salt
    encrypted = md5_hash(combined)
    return encrypted

def create_test_user():
    """Create a test user"""
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD
        )
        cursor = conn.cursor()
        
        # Test user credentials
        user_id = str(uuid.uuid4())[:32]
        username = "test"
        password = "test"
        salt = ""
        
        # Encrypt password
        encrypted_password = encrypt_password(username, password, salt)
        
        print(f"Creating test user...")
        print(f"  ID: {user_id}")
        print(f"  Username: {username}")
        print(f"  Password: {password}")
        print(f"  Encrypted: {encrypted_password}")
        print()
        
        # Insert test user
        insert_sql = """
            INSERT INTO sys_user (id, username, realname, password, salt, status, del_flag, create_time)
            VALUES (%s, %s, %s, %s, %s, 1, 0, NOW())
            ON CONFLICT (id) DO NOTHING
        """
        
        cursor.execute(insert_sql, (user_id, username, "Test User", encrypted_password, salt))
        conn.commit()
        
        # Verify
        cursor.execute("SELECT id, username, password FROM sys_user WHERE username=%s", (username,))
        result = cursor.fetchone()
        
        if result:
            print(f"✓ Test user created successfully!")
            print(f"  ID: {result[0]}")
            print(f"  Username: {result[1]}")
            print(f"  Password Hash: {result[2]}")
            print()
            print(f"You can now login with:")
            print(f"  Username: {username}")
            print(f"  Password: {password}")
        else:
            print(f"✗ Failed to create test user!")
            return False
        
        cursor.close()
        conn.close()
        return True
        
    except Exception as e:
        print(f"✗ Error: {e}")
        return False

if __name__ == "__main__":
    create_test_user()
