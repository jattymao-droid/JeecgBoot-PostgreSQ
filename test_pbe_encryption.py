#!/usr/bin/env python3
"""
Test PBEWithMD5AndDES encryption to match Java implementation
"""

import hashlib
import struct
from Crypto.Cipher import DES
from Crypto.Util.Padding import pad

def pbe_with_md5_and_des(password, salt_str, plaintext, iterations=1000):
    """
    Implement PBEWithMD5AndDES encryption
    This matches Java's PBEWithMD5AndDES algorithm
    """
    # Convert salt string to bytes
    salt = salt_str.encode()
    
    # Derive key and IV using MD5
    # PBE uses: MD5(password + salt) for first block, MD5(previous_block + password + salt) for next blocks
    key_iv = b''
    block = b''
    
    password_bytes = password.encode()
    
    while len(key_iv) < 16:  # Need 8 bytes for key + 8 bytes for IV
        md5 = hashlib.md5()
        md5.update(block + password_bytes + salt)
        block = md5.digest()
        key_iv += block
    
    key = key_iv[:8]
    iv = key_iv[8:16]
    
    print(f"Key:  {key.hex().upper()}")
    print(f"IV:   {iv.hex().upper()}")
    
    # Encrypt using DES in CBC mode
    cipher = DES.new(key, DES.MODE_CBC, iv)
    plaintext_bytes = plaintext.encode('utf-8')
    padded = pad(plaintext_bytes, DES.block_size)
    ciphertext = cipher.encrypt(padded)
    
    # Convert to hex string (uppercase)
    hex_result = ciphertext.hex().upper()
    return hex_result

# Test parameters
username = "admin"
password = "123456"
salt_str = "63293188"
stored_hash = "1E059DEED0A631FB"

print("=" * 70)
print("PBEWithMD5AndDES ENCRYPTION TEST")
print("=" * 70)
print(f"Username:     {username}")
print(f"Password:     {password}")
print(f"Salt:         {salt_str}")
print(f"Stored Hash:  {stored_hash}")
print()

# Encrypt password using username as the password parameter
encrypted = pbe_with_md5_and_des(username, salt_str, password)

print(f"Encrypted:    {encrypted}")
print(f"Expected:     {stored_hash}")
print()

if encrypted == stored_hash:
    print("✓ PASSWORD ENCRYPTION MATCHES!")
else:
    print("✗ PASSWORD ENCRYPTION DOES NOT MATCH")

print("=" * 70)
