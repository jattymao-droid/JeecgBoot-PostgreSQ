#!/usr/bin/env python3
"""
Test full login flow including token validation
"""
import requests
import json
import time

BASE_URL = "http://localhost:8080/jeecg-boot"

def test_full_login_flow():
    print("=" * 70)
    print("  JEECGBOOT FULL LOGIN FLOW TEST")
    print("=" * 70)
    
    # Step 1: Login
    print("\n[STEP 1] Login with admin credentials")
    print("-" * 70)
    
    login_url = f"{BASE_URL}/sys/login"
    login_data = {
        "username": "admin",
        "password": "123456"
    }
    
    try:
        response = requests.post(login_url, json=login_data, timeout=10)
        print(f"Status: {response.status_code}")
        
        if response.status_code != 200:
            print(f"✗ Login failed with status {response.status_code}")
            return False
        
        result = response.json()
        
        if not result.get('success'):
            print(f"✗ Login failed: {result.get('message')}")
            return False
        
        token = result.get('result', {}).get('token')
        if not token:
            print("✗ No token in response")
            return False
        
        print(f"✓ Login successful")
        print(f"Token (first 50 chars): {token[:50]}...")
        
    except Exception as e:
        print(f"✗ Login request failed: {e}")
        return False
    
    # Step 2: Test token validation by accessing a protected endpoint
    print("\n[STEP 2] Test token validation - Get user info")
    print("-" * 70)
    
    time.sleep(1)  # Wait a moment
    
    userinfo_url = f"{BASE_URL}/sys/user/getUserInfo"
    headers = {
        "X-Access-Token": token,
        "Content-Type": "application/json"
    }
    
    try:
        response = requests.get(userinfo_url, headers=headers, timeout=10)
        print(f"Status: {response.status_code}")
        
        if response.status_code != 200:
            print(f"✗ Request failed with status {response.status_code}")
            print(f"Response: {response.text}")
            return False
        
        result = response.json()
        
        if not result.get('success'):
            print(f"✗ Request failed: {result.get('message')}")
            return False
        
        user_info = result.get('result')
        print(f"✓ Token validation successful")
        print(f"User: {user_info.get('username')} ({user_info.get('realname')})")
        
    except Exception as e:
        print(f"✗ Token validation request failed: {e}")
        return False
    
    # Step 3: Test another protected endpoint
    print("\n[STEP 3] Test another protected endpoint - Get permissions")
    print("-" * 70)
    
    permission_url = f"{BASE_URL}/sys/permission/getUserPermissionByToken"
    
    try:
        response = requests.get(permission_url, headers=headers, timeout=10)
        print(f"Status: {response.status_code}")
        
        if response.status_code != 200:
            print(f"✗ Request failed with status {response.status_code}")
            print(f"Response: {response.text}")
            return False
        
        result = response.json()
        
        if not result.get('success'):
            print(f"✗ Request failed: {result.get('message')}")
            return False
        
        print(f"✓ Permission check successful")
        
    except Exception as e:
        print(f"✗ Permission request failed: {e}")
        return False
    
    print("\n" + "=" * 70)
    print("  ✓✓✓ FULL LOGIN FLOW TEST PASSED ✓✓✓")
    print("=" * 70)
    return True

if __name__ == "__main__":
    success = test_full_login_flow()
    exit(0 if success else 1)
