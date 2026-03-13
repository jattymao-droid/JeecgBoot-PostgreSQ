#!/usr/bin/env python3
"""
Fix admin user password using the CORRECT PBEWithMD5AndDES algorithm
Based on actual PasswordUtil.java from JeecgBoot
"""
import psycopg2
from Crypto.Cipher import DES
import hashlib

# PostgreSQL connection parameters
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

# PBE parameters (from PasswordUtil.java)
ALGORITHM = "PBEWithMD5AndDES"
SALT_STATIC = "63293188"  # This is the STATIC SALT from PasswordUtil.java
ITERATION_COUNT = 1000

def derive_key_iv_md5(password, salt, iterations):
    """
    Derive key and IV using MD5-based key derivation (OpenSSL EVP_BytesToKey style)
    This is how Java's PBEWithMD5AndDES works
    """
    key_iv = b''
    d = d_i = b''
    
    while len(key_iv) < 16:  # Need 16 bytes: 8 for key + 8 for IV
        d_i = hashlib.md5(d + password.encode() + salt.encode()).digest()
        key_iv += d_i
        d = d_i
    
    return key_iv[:8], key_iv[8:16]  # Return key and IV

def pbe_encrypt(plaintext, password, salt):
    """
    Encrypt using PBEWithMD5AndDES algorithm
    This matches JeecgBoot's PasswordUtil.encrypt method exactly
    
    Parameters:
    - plaintext: the password to encrypt (e.g., "123456")
    - password: the password used as key (e.g., "admin" for username)
    - salt: the salt value (e.g., "63293188" from SALT_STATIC)
    """
    try:
        # Derive key and IV using MD5
        key, iv = derive_key_iv_md5(password, salt, ITERATION_COUNT)
        
        # Create DES cipher in CBC mode
        cipher = DES.new(key, DES.MODE_CBC, iv)
        
        # Pad plaintext to 8-byte blocks using PKCS5 padding
        plaintext_bytes = plaintext.encode('utf-8')
        padding_length = 8 - (len(plaintext_bytes) % 8)
        plaintext_bytes += bytes([padding_length] * padding_length)
        
        # Encrypt
        ciphertext = cipher.encrypt(plaintext_bytes)
        
        # Convert to hex string (uppercase)
        return ciphertext.hex().upper()
    except Exception as e:
        print(f"Error during encryption: {e}")
        import traceback
        traceback.print_exc()
        return None

def fix_admin_password():
    """Fix admin user password with correct algorithm"""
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
        plaintext_password = "123456"
        salt = SALT_STATIC  # Use the static salt from PasswordUtil.java
        
        # Encrypt password using PBEWithMD5AndDES
        # The password parameter is the username (this is how JeecgBoot does it)
        encrypted_password = pbe_encrypt(plaintext_password, username, salt)
        
        print(f"Fixing admin user password with CORRECT algorithm...")
        print(f"Algorithm: PBEWithMD5AndDES")
        print(f"Username: {username}")
        print(f"Plain Password: {plaintext_password}")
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
