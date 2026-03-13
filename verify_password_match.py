#!/usr/bin/env python3
"""
Verify password matches between Python and Java implementation
"""

import hashlib
from Crypto.Cipher import DES
from Crypto.Util.Padding import pad

def pbe_with_md5_and_des(password, salt_str, plaintext, iterations=1000):
    """
    Implement PBEWithMD5AndDES encryption
    """
    salt = salt_str.encode()
    key_iv = b''
    block = b''
    password_bytes = password.encode()
    
    while len(key_iv) < 16:
        md5 = hashlib.md5()
        md5.update(block + password_bytes + salt)
        block = md5.digest()
        key_iv += block
    
    key = key_iv[:8]
    iv = key_iv[8:16]
    
    cipher = DES.new(key, DES.MODE_CBC, iv)
    plaintext_bytes = plaintext.encode('utf-8')
    padded = pad(plaintext_bytes, DES.block_size)
    ciphertext = cipher.encrypt(padded)
    
    hex_result = ciphertext.hex().upper()
    return hex_result

# Test with database values
username = "admin"
password = "123456"
salt_from_db = "63293188"
stored_hash_from_db = "1E059DEED0A631FB"

print("=" * 70)
print("PASSWORD VERIFICATION TEST")
print("=" * 70)
print(f"Username:     {username}")
print(f"Password:     {password}")
print(f"Salt (from DB): {salt_from_db}")
print(f"Stored Hash (from DB): {stored_hash_from_db}")
print()

# Encrypt using the salt from database
encrypted = pbe_with_md5_and_des(username, salt_from_db, password)

print(f"Computed Hash: {encrypted}")
print(f"Stored Hash:   {stored_hash_from_db}")
print()

if encrypted == stored_hash_from_db:
    print("✓ PASSWORD MATCHES - Login should succeed!")
else:
    print("✗ PASSWORD DOES NOT MATCH - Login will fail!")
    print()
    print("Debugging info:")
    print(f"  Computed length: {len(encrypted)}")
    print(f"  Stored length:   {len(stored_hash_from_db)}")
    print(f"  Computed (hex):  {encrypted}")
    print(f"  Stored (hex):    {stored_hash_from_db}")

print("=" * 70)
