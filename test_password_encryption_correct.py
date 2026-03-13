#!/usr/bin/env python3
"""
Test password encryption with correct parameters
"""
from Crypto.Cipher import DES
import hashlib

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
    """
    try:
        # Derive key and IV using MD5
        key, iv = derive_key_iv_md5(password, salt, 1000)
        
        print(f"Key (hex): {key.hex()}")
        print(f"IV (hex): {iv.hex()}")
        
        # Create DES cipher in CBC mode
        cipher = DES.new(key, DES.MODE_CBC, iv)
        
        # Pad plaintext to 8-byte blocks using PKCS5 padding
        plaintext_bytes = plaintext.encode('utf-8')
        padding_length = 8 - (len(plaintext_bytes) % 8)
        plaintext_bytes += bytes([padding_length] * padding_length)
        
        print(f"Plaintext: {plaintext}")
        print(f"Plaintext bytes: {plaintext_bytes.hex()}")
        print(f"Padding length: {padding_length}")
        
        # Encrypt
        ciphertext = cipher.encrypt(plaintext_bytes)
        
        # Convert to hex string (uppercase)
        return ciphertext.hex().upper()
    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()
        return None

# Test with admin user
username = "admin"
plaintext_password = "123456"
salt = "63293188"

print(f"Testing password encryption:")
print(f"Username (key): {username}")
print(f"Plain password: {plaintext_password}")
print(f"Salt: {salt}")
print()

encrypted = pbe_encrypt(plaintext_password, username, salt)
print(f"Encrypted password: {encrypted}")
