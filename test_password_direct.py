#!/usr/bin/env python3
"""
Test password encryption using the same algorithm as JeecgBoot
"""
from Crypto.Cipher import DES
from Crypto.Protocol.KDF import PBKDF2
import hashlib
import binascii

def encrypt_password(plaintext, password, salt):
    """
    Encrypt password using PBEWithMD5AndDES algorithm
    This mimics the Java PasswordUtil.encrypt method
    """
    # Parameters
    iterations = 1000
    
    # Derive key using MD5-based EVP_BytesToKey style
    # This is how Java's PBEWithMD5AndDES works
    md5 = hashlib.md5()
    md5.update(password.encode('utf-8') + salt.encode('utf-8'))
    key_and_iv = md5.digest()
    
    # For PBEWithMD5AndDES, we need 8 bytes key + 8 bytes IV
    key = key_and_iv[:8]
    iv = key_and_iv[8:16]
    
    # Encrypt using DES in CBC mode
    cipher = DES.new(key, DES.MODE_CBC, iv)
    
    # Pad plaintext to 8-byte boundary
    plaintext_bytes = plaintext.encode('utf-8')
    padding_length = 8 - (len(plaintext_bytes) % 8)
    plaintext_bytes += bytes([padding_length] * padding_length)
    
    # Encrypt
    ciphertext = cipher.encrypt(plaintext_bytes)
    
    # Convert to hex string
    return binascii.hexlify(ciphertext).decode('utf-8').upper()

# Test parameters
username = "admin"
password = "123456"
salt = "63293188"

# Expected hash from database
expected_hash = "1E059DEED0A631FB"

# Test 1: encrypt(password, username, salt)
result1 = encrypt_password(password, username, salt)
print(f"encrypt('{password}', '{username}', '{salt}') = {result1}")
print(f"Expected: {expected_hash}")
print(f"Match: {result1 == expected_hash}")
print()

# Test 2: encrypt(username, password, salt)
result2 = encrypt_password(username, password, salt)
print(f"encrypt('{username}', '{password}', '{salt}') = {result2}")
print(f"Expected: {expected_hash}")
print(f"Match: {result2 == expected_hash}")
