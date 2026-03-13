#!/usr/bin/env python3
"""
Comprehensive login test for JeecgBoot with PostgreSQL
Tests the complete login flow with the fixed checkUserIsEffective method
"""

import requests
import json
import time
from datetime import datetime

# Configuration
BACKEND_URL = "http://localhost:8080/jeecg-boot"
LOGIN_ENDPOINT = f"{BACKEND_URL}/sys/login"
DASHBOARD_ENDPOINT = f"{BACKEND_URL}/jeecy/queryFieldBySql"

# Test credentials
TEST_USERNAME = "admin"
TEST_PASSWORD = "123456"

def print_header(title):
    """Print a formatted header"""
    print("\n" + "="*70)
    print(f"  {title}")
    print("="*70)

def print_step(step_num, description):
    """Print a step description"""
    print(f"\n[STEP {step_num}] {description}")
    print("-" * 70)

def test_login():
    """Test the login endpoint"""
    print_header("JEECGBOOT LOGIN TEST - COMPREHENSIVE VERIFICATION")
    print(f"Timestamp: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print(f"Backend URL: {BACKEND_URL}")
    
    # Step 1: Verify backend is accessible
    print_step(1, "Verify backend is accessible")
    try:
        response = requests.get(f"{BACKEND_URL}/doc.html", timeout=5)
        if response.status_code == 200:
            print("✓ Backend is accessible")
        else:
            print(f"✗ Backend returned status code: {response.status_code}")
            return False
    except Exception as e:
        print(f"✗ Cannot reach backend: {e}")
        return False
    
    # Step 2: Prepare login request
    print_step(2, "Prepare login request")
    login_data = {
        "username": TEST_USERNAME,
        "password": TEST_PASSWORD
    }
    print(f"Username: {TEST_USERNAME}")
    print(f"Password: {TEST_PASSWORD}")
    print(f"Request URL: {LOGIN_ENDPOINT}")
    print(f"Request body: {json.dumps(login_data, indent=2)}")
    
    # Step 3: Send login request
    print_step(3, "Send login request")
    try:
        response = requests.post(
            LOGIN_ENDPOINT,
            json=login_data,
            timeout=10,
            headers={"Content-Type": "application/json"}
        )
        print(f"Response status code: {response.status_code}")
        print(f"Response headers: {dict(response.headers)}")
        
        response_data = response.json()
        print(f"Response body:\n{json.dumps(response_data, indent=2, ensure_ascii=False)}")
        
        # Step 4: Analyze response
        print_step(4, "Analyze login response")
        
        if response.status_code == 200:
            print("✓ HTTP 200 OK")
        else:
            print(f"✗ HTTP {response.status_code}")
            return False
        
        # Check for success indicators
        success = response_data.get("success", False)
        code = response_data.get("code", None)
        message = response_data.get("message", "")
        token = response_data.get("result", {}).get("token", None) if isinstance(response_data.get("result"), dict) else None
        
        print(f"Success flag: {success}")
        print(f"Code: {code}")
        print(f"Message: {message}")
        print(f"Token present: {bool(token)}")
        
        if success and code == 200:
            print("\n✓✓✓ LOGIN SUCCESSFUL ✓✓✓")
            if token:
                print(f"Token (first 50 chars): {token[:50]}...")
            return True
        else:
            print("\n✗✗✗ LOGIN FAILED ✗✗✗")
            print(f"Expected: success=true, code=200")
            print(f"Got: success={success}, code={code}")
            return False
            
    except requests.exceptions.ConnectionError as e:
        print(f"✗ Connection error: {e}")
        return False
    except requests.exceptions.Timeout as e:
        print(f"✗ Request timeout: {e}")
        return False
    except json.JSONDecodeError as e:
        print(f"✗ Invalid JSON response: {e}")
        print(f"Response text: {response.text}")
        return False
    except Exception as e:
        print(f"✗ Unexpected error: {e}")
        return False

def main():
    """Main test function"""
    print("\n" + "="*70)
    print("  JEECGBOOT LOGIN VERIFICATION TEST")
    print("="*70)
    
    # Wait a moment for backend to be ready
    print("\nWaiting for backend to be ready...")
    time.sleep(2)
    
    # Run login test
    success = test_login()
    
    # Print final summary
    print_header("TEST SUMMARY")
    if success:
        print("✓ Login test PASSED")
        print("\nNext steps:")
        print("1. Open http://localhost:3100 in your browser")
        print("2. Login with admin / 123456")
        print("3. Verify you can access the dashboard")
    else:
        print("✗ Login test FAILED")
        print("\nTroubleshooting steps:")
        print("1. Check backend logs for errors")
        print("2. Verify PostgreSQL database is running")
        print("3. Verify admin user exists in database")
        print("4. Check password hash and salt in database")
    
    print("\n" + "="*70 + "\n")
    return success

if __name__ == "__main__":
    success = main()
    exit(0 if success else 1)
