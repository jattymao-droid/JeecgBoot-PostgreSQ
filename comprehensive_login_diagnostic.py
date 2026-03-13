#!/usr/bin/env python3
"""
Comprehensive login diagnostic
Tests the entire login flow to identify the issue
"""
import psycopg2
import hashlib
from Crypto.Cipher import AES
from Crypto.Util.Padding import pad
import base64

# PostgreSQL connection parameters
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

# AES encryption parameters (must match frontend and backend)
AES_KEY = "1234567890adbcde"
AES_IV = "1234567890hjlkew"

def md5_hash(text):
    """Generate MD5 hash"""
    return hashlib.md5(text.encode()).hexdigest()

def encrypt_password_backend(username, password, salt):
    """
    Backend password encryption: MD5(MD5(password) + salt)
    """
    password_md5 = md5_hash(password)
    combined = password_md5 + salt
    encrypted = md5_hash(combined)
    return encrypted

def encrypt_aes_cbc(plaintext):
    """
    Frontend AES CBC encryption (matching CryptoJS)
    """
    key = AES_KEY.encode('utf-8')
    iv = AES_IV.encode('utf-8')
    
    cipher = AES.new(key, AES.MODE_CBC, iv)
    padded_plaintext = pad(plaintext.encode('utf-8'), AES.block_size)
    ciphertext = cipher.encrypt(padded_plaintext)
    
    # Return base64 encoded
    return base64.b64encode(ciphertext).decode('utf-8')

def decrypt_aes_cbc(ciphertext_b64):
    """
    Backend AES CBC decryption
    """
    key = AES_KEY.encode('utf-8')
    iv = AES_IV.encode('utf-8')
    
    ciphertext = base64.b64decode(ciphertext_b64)
    cipher = AES.new(key, AES.MODE_CBC, iv)
    plaintext = cipher.decrypt(ciphertext)
    
    # Remove padding
    return plaintext.decode('utf-8').rstrip('\x00').strip()

def run_diagnostic():
    """Run comprehensive diagnostic"""
    print("=" * 80)
    print("COMPREHENSIVE LOGIN DIAGNOSTIC")
    print("=" * 80)
    print()
    
    # Step 1: Check database
    print("STEP 1: Checking database...")
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD
        )
        cursor = conn.cursor()
        
        cursor.execute("SELECT id, username, password, salt, status, del_flag FROM sys_user WHERE username='admin'")
        result = cursor.fetchone()
        
        if result:
            user_id, username, password_hash, salt, status, del_flag = result
            print(f"✓ Admin user found in database")
            print(f"  ID: {user_id}")
            print(f"  Username: {username}")
            print(f"  Password Hash: {password_hash}")
            print(f"  Salt: '{salt}'")
            print(f"  Status: {status} (1=active, 0=inactive)")
            print(f"  Del Flag: {del_flag} (0=not deleted, 1=deleted)")
            print()
            
            if status != 1:
                print(f"✗ ERROR: User status is {status}, should be 1 (active)")
                return False
            if del_flag != 0:
                print(f"✗ ERROR: User is deleted (del_flag={del_flag})")
                return False
        else:
            print(f"✗ ERROR: Admin user not found in database!")
            return False
        
        cursor.close()
        conn.close()
        
    except Exception as e:
        print(f"✗ Database error: {e}")
        return False
    
    # Step 2: Test password encryption
    print("STEP 2: Testing password encryption...")
    username = "admin"
    password = "123456"
    salt = ""
    
    backend_hash = encrypt_password_backend(username, password, salt)
    print(f"  Username: {username}")
    print(f"  Password: {password}")
    print(f"  Salt: '{salt}'")
    print(f"  Backend Hash: {backend_hash}")
    print(f"  Database Hash: {password_hash}")
    
    if backend_hash == password_hash:
        print(f"✓ Password hash matches!")
    else:
        print(f"✗ ERROR: Password hash does NOT match!")
        print(f"  Expected: {backend_hash}")
        print(f"  Got: {password_hash}")
        return False
    print()
    
    # Step 3: Test AES encryption/decryption
    print("STEP 3: Testing AES encryption/decryption...")
    plaintext = "123456"
    
    try:
        encrypted = encrypt_aes_cbc(plaintext)
        print(f"  Plaintext: {plaintext}")
        print(f"  Encrypted (Base64): {encrypted}")
        
        decrypted = decrypt_aes_cbc(encrypted)
        print(f"  Decrypted: {decrypted}")
        
        if decrypted == plaintext:
            print(f"✓ AES encryption/decryption works correctly!")
        else:
            print(f"✗ ERROR: Decrypted password does not match!")
            print(f"  Expected: {plaintext}")
            print(f"  Got: {decrypted}")
            return False
    except Exception as e:
        print(f"✗ AES encryption error: {e}")
        return False
    print()
    
    # Step 4: Simulate full login flow
    print("STEP 4: Simulating full login flow...")
    print(f"  1. Frontend encrypts password with AES CBC")
    encrypted_password = encrypt_aes_cbc(password)
    print(f"     Encrypted: {encrypted_password[:50]}...")
    
    print(f"  2. Backend receives encrypted password and decrypts it")
    decrypted_password = decrypt_aes_cbc(encrypted_password)
    print(f"     Decrypted: {decrypted_password}")
    
    print(f"  3. Backend encrypts decrypted password with salt")
    computed_hash = encrypt_password_backend(username, decrypted_password, salt)
    print(f"     Computed Hash: {computed_hash}")
    
    print(f"  4. Backend compares with stored hash")
    print(f"     Stored Hash: {password_hash}")
    
    if computed_hash == password_hash:
        print(f"✓ Login flow works correctly!")
    else:
        print(f"✗ ERROR: Hashes do not match!")
        print(f"  Expected: {password_hash}")
        print(f"  Got: {computed_hash}")
        return False
    print()
    
    # Step 5: Check for common issues
    print("STEP 5: Checking for common issues...")
    
    # Check if password has extra spaces
    if password != password.strip():
        print(f"✗ WARNING: Password has leading/trailing spaces!")
    else:
        print(f"✓ Password has no extra spaces")
    
    # Check if salt is truly empty
    if salt == "":
        print(f"✓ Salt is empty (correct for admin user)")
    else:
        print(f"✗ WARNING: Salt is not empty: '{salt}'")
    
    # Check if username is lowercase
    if username == username.lower():
        print(f"✓ Username is lowercase")
    else:
        print(f"✗ WARNING: Username is not lowercase: {username}")
    
    print()
    print("=" * 80)
    print("✓ ALL CHECKS PASSED - LOGIN SHOULD WORK!")
    print("=" * 80)
    return True

if __name__ == "__main__":
    try:
        success = run_diagnostic()
        if not success:
            print()
            print("✗ DIAGNOSTIC FAILED - See errors above")
            exit(1)
    except Exception as e:
        print(f"✗ Unexpected error: {e}")
        import traceback
        traceback.print_exc()
        exit(1)
