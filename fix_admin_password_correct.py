#!/usr/bin/env python3
"""
Fix admin user password using the CORRECT PBEWithMD5AndDES algorithm
"""
import psycopg2
from Crypto.Cipher import DES
from Crypto.Protocol.KDF import PBKDF1
import hashlib

# PostgreSQL connection parameters
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

# PBE parameters (from PasswordUtil.java)
ALGORITHM = "PBEWithMD5AndDES"
SALT_STATIC = "63293188"
ITERATION_COUNT = 1000

def pbe_encrypt(plaintext, password, salt):
    """
    Encrypt using PBEWithMD5AndDES algorithm
    This matches JeecgBoot's PasswordUtil.encrypt method
    """
    try:
        # Use PBKDF1 with MD5 to derive key and IV
        # PBEWithMD5AndDES uses MD5 for key derivation
        key_iv = PBKDF1(password, salt.encode(), 16, count=ITERATION_COUNT, hashmod=hashlib.md5)
        
        # First 8 bytes are the key, next 8 bytes are the IV
        key = key_iv[:8]
        iv = key_iv[8:16]
        
        # Create DES cipher
        cipher = DES.new(key, DES.MODE_CBC, iv)
        
        # Pad plaintext to 8-byte blocks
        plaintext_bytes = plaintext.encode('utf-8')
        padding_length = 8 - (len(plaintext_bytes) % 8)
        plaintext_bytes += bytes([padding_length] * padding_length)
        
        # Encrypt
        ciphertext = cipher.encrypt(plaintext_bytes)
        
        # Convert to hex string
        return ciphertext.hex().upper()
    except Exception as e:
        print(f"Error during encryption: {e}")
        import traceback
        traceback.print_exc()
        return None

def fix_admin_password():
    """Fix admin user password"""
    try:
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
        
        # Encrypt password using PBEWithMD5AndDES
        encrypted_password = pbe_encrypt(password, username, salt)
        
        print(f"Fixing admin user password with correct algorithm...")
        print(f"Algorithm: PBEWithMD5AndDES")
        print(f"Username: {username}")
        print(f"Password: {password}")
        print(f"Salt: '{salt}'")
        print(f"Encrypted Password: {encrypted_password}")
        print()
        
        if not encrypted_password:
            print("✗ Encryption failed!")
            return False
        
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
    if fix_admin_password():
        print("\n✓ Password fix completed successfully!")
        print("You can now login with:")
        print("  Username: admin")
        print("  Password: 123456")
    else:
        print("\n✗ Password fix failed!")
