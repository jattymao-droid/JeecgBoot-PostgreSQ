#!/usr/bin/env python3
"""
Clear login failure counter from Redis
"""

import redis

# Redis configuration
REDIS_HOST = "127.0.0.1"
REDIS_PORT = 6379
REDIS_DB = 0

try:
    # Connect to Redis
    r = redis.Redis(host=REDIS_HOST, port=REDIS_PORT, db=REDIS_DB, decode_responses=True)
    
    # Test connection
    r.ping()
    print("✓ Connected to Redis")
    
    # Clear login failure counter for admin
    key = "login_fail_admin"
    result = r.delete(key)
    
    if result:
        print(f"✓ Cleared login failure counter for admin")
    else:
        print(f"✓ No login failure counter found for admin (already cleared)")
    
    # List all keys related to login failures
    print("\nAll login failure keys in Redis:")
    keys = r.keys("login_fail_*")
    if keys:
        for key in keys:
            value = r.get(key)
            print(f"  {key}: {value}")
            r.delete(key)
            print(f"    → Deleted")
    else:
        print("  (none)")
    
    print("\n✓ Login failure counters cleared successfully!")
    
except Exception as e:
    print(f"Error: {e}")
    import sys
    sys.exit(1)
