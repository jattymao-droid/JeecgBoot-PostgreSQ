#!/usr/bin/env python3
"""
Test password hash by calling a test endpoint
"""

import requests
import json

BACKEND_URL = "http://localhost:8080/jeecg-boot"

# Test data
username = "admin"
password = "123456"
salt = "63293188"

print("=" * 70)
print("PASSWORD HASH TEST")
print("=" * 70)
print(f"Username: {username}")
print(f"Password: {password}")
print(f"Salt: {salt}")
print()

# Try to get password hash from backend
# We'll use a simple approach: try to login and see what error we get
login_data = {
    "username": username,
    "password": password
}

response = requests.post(
    f"{BACKEND_URL}/sys/login",
    json=login_data,
    headers={"Content-Type": "application/json"}
)

print(f"Response: {response.status_code}")
print(f"Body: {json.dumps(response.json(), indent=2, ensure_ascii=False)}")

# Check if we can see the password hash in the logs
print("\nTo see the password hash, check the backend logs for:")
print("  【DEBUG】Password verification - username: admin, ...")

print("=" * 70)
