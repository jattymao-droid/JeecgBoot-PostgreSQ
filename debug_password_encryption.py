#!/usr/bin/env python3
from Crypto.Cipher import DES
from Crypto.Protocol.KDF import PBKDF1
from Crypto.Random import get_random_bytes
import hashlib
import binascii

def pbe_with_md5_and_des_encrypt(plaintext, password, salt, iterations=1000):
    """
    Implements PBEWithMD5AndDES encryption
    """
    # Derive key and IV using MD5
    # The key derivation follows: MD5(password + salt) repeated
    key_iv = b''
    while len(key_iv) < 24:  # Need 8 bytes for key + 8 bytes for IV
        key_iv += hashlib.md5(key_iv + password.encode('utf-8') + salt.encode('utf-8')).digest()
    
    key = key_iv[:8]
    iv = key_iv[8:16]
    
    # Encrypt using DES in CBC mode
    cipher = DES.new(key, DES.MODE_CBC, iv)
    
    # Pad plaintext to 8-byte blocks
    plaintext_bytes = plaintext.encode('utf-8')
    pad_len = 8 - (len(plaintext_bytes) % 8)
    plaintext_bytes += bytes([pad_len] * pad_len)
    
    ciphertext = cipher.encrypt(plaintext_bytes)
    return binascii.hexlify(ciphertext).decode('utf-8').upper()

# Test parameters
username = "admin"
password = "123456"
salt = "63293188"
stored_hash = "1E059DEED0A631FB"

# Test 1: encrypt(username, password, salt)
result1 = pbe_with_md5_and_des_encrypt(username, password, salt)
print(f"Test 1 - encrypt(username, password, salt):")
print(f"  Input: plaintext='{username}', password='{password}', salt='{salt}'")
print(f"  Result: {result1}")
print(f"  Stored: {stored_hash}")
print(f"  Match: {result1 == stored_hash}")
print()

# Test 2: encrypt(password, username, salt)
result2 = pbe_with_md5_and_des_encrypt(password, username, salt)
print(f"Test 2 - encrypt(password, username, salt):")
print(f"  Input: plaintext='{password}', password='{username}', salt='{salt}'")
print(f"  Result: {result2}")
print(f"  Stored: {stored_hash}")
print(f"  Match: {result2 == stored_hash}")
print()

# Test 3: encrypt(password, password, salt)
result3 = pbe_with_md5_and_des_encrypt(password, password, salt)
print(f"Test 3 - encrypt(password, password, salt):")
print(f"  Input: plaintext='{password}', password='{password}', salt='{salt}'")
print(f"  Result: {result3}")
print(f"  Stored: {stored_hash}")
print(f"  Match: {result3 == stored_hash}")
print()

# Test 4: encrypt(username, username, salt)
result4 = pbe_with_md5_and_des_encrypt(username, username, salt)
print(f"Test 4 - encrypt(username, username, salt):")
print(f"  Input: plaintext='{username}', password='{username}', salt='{salt}'")
print(f"  Result: {result4}")
print(f"  Stored: {stored_hash}")
print(f"  Match: {result4 == stored_hash}")
