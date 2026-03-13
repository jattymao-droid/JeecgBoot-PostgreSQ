#!/usr/bin/env python3
"""
Test login with the correct password
"""
import requests
import json

# Backend URL
BACKEND_URL = "http://localhost:8080/jeecg-boot"

def test_login():
    """Test login with admin/123456"""
    
    # Login endpoint
    login_url = f"{BACKEND_URL}/sys/login"
    
    # Login credentials
    login_data = {
        "username": "admin",
        "password": "123456"
    }
    
    print("Testing login with correct password...")
    print(f"URL: {login_url}")
    print(f"Username: {login_data['username']}")
    print(f"Password: {login_data['password']}")
    print()
    
    try:
        # Send login request
        response = requests.post(login_url, json=login_data, timeout=10)
        
        print(f"Status Code: {response.status_code}")
        print(f"Response Headers: {dict(response.headers)}")
        print()
        
        # Parse response
        try:
            response_json = response.json()
            print(f"Response JSON:")
            print(json.dumps(response_json, indent=2, ensure_ascii=False))
            
            # Check if login was successful
            if response.status_code == 200:
                if 'success' in response_json and response_json['success']:
                    print("\n✓ Login successful!")
                    return True
                elif 'code' in response_json and response_json['code'] == 0:
                    print("\n✓ Login successful!")
                    return True
                else:
                    print(f"\n✗ Login failed: {response_json.get('message', 'Unknown error')}")
                    return False
            else:
                print(f"\n✗ Login failed with status code {response.status_code}")
                return False
        except json.JSONDecodeError:
            print(f"Response Text: {response.text}")
            print(f"\n✗ Failed to parse response as JSON")
            return False
            
    except requests.exceptions.ConnectionError as e:
        print(f"✗ Connection error: {e}")
        print("Backend may not be running on http://localhost:8080")
        return False
    except requests.exceptions.Timeout as e:
        print(f"✗ Request timeout: {e}")
        return False
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    if test_login():
        print("\n✓ Login test passed!")
    else:
        print("\n✗ Login test failed!")
