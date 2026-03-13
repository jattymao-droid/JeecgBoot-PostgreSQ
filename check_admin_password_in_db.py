#!/usr/bin/env python3
"""
Check admin user password in PostgreSQL database
"""

import psycopg2
import sys

# Database configuration
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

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
    
    # Query admin user
    cursor.execute("""
        SELECT id, username, password, salt, status, del_flag 
        FROM sys_user 
        WHERE username = 'admin'
    """)
    
    result = cursor.fetchone()
    
    if result:
        user_id, username, password_hash, salt, status, del_flag = result
        print("=" * 70)
        print("ADMIN USER IN DATABASE")
        print("=" * 70)
        print(f"ID:           {user_id}")
        print(f"Username:     {username}")
        print(f"Password:     {password_hash}")
        print(f"Salt:         {salt}")
        print(f"Status:       {status}")
        print(f"Del Flag:     {del_flag}")
        print("=" * 70)
    else:
        print("Admin user not found in database!")
        sys.exit(1)
    
    cursor.close()
    conn.close()
    
except Exception as e:
    print(f"Error: {e}")
    sys.exit(1)
