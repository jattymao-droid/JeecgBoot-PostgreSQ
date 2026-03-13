#!/usr/bin/env python3
"""
Test login API directly
"""
import requests
import json
import base64
from Crypto.Cipher import AES
from Crypto.Util.Padding import pad

# AES encryption parameters
AES_KEY = "1234567890adbcde"
AES_IV = "1234567890hjlkew"

def encrypt_aes_cbc(plaintext):
    """Frontend AES CBC encryption"""
    key = AES_KEY.encode('utf-8')
    iv = AES_IV.encode('utf-8')
    
    cipher = AES.new(key, AES.MODE_CBC, iv)
    padded_plaintext = pad(plaintext.encode('utf-8'), AES.block_size)
    ciphertext = cipher.encrypt(padded_plaintext)
    
    return base64.b64encode(ciphertext).decode('utf-8')

# Test login
backend_url = "http://localhost:8080/jeecg-boot/sys/login"

username = "admin"
password = "123456"

# Encrypt password
encrypted_password = encrypt_aes_cbc(password)

# Prepare login request
login_data = {
    "username": username,
    "password": encrypted_password,
    "captcha": "",
    "checkKey": "test"
}

print("Testing login API...")
print(f"URL: {backend_url}")
print(f"Username: {username}")
print(f"Password: {password}")
print(f"Encrypted Password: {encrypted_password}")
print()

try:
    response = requests.post(backend_url, json=login_data, timeout=10)
    print(f"Status Code: {response.status_code}")
    print(f"Response:")
    print(json.dumps(response.json(), indent=2, ensure_ascii=False))
except Exception as e:
    print(f"Error: {e}")
