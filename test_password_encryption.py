#!/usr/bin/env python3
"""
Test password encryption to understand the correct parameter order
"""
import subprocess
import sys

# Test 1: Encrypt with username as plaintext, password as key
print("=" * 70)
print("TEST 1: PasswordUtil.encrypt(username, password, salt)")
print("=" * 70)
print("Parameters: plaintext='admin', password='123456', salt='63293188'")
print()

# Create a simple Java test program
java_code = '''
import org.jeecg.common.util.PasswordUtil;

public class TestPasswordEncryption {
    public static void main(String[] args) {
        String username = "admin";
        String password = "123456";
        String salt = "63293188";
        
        // Test 1: encrypt(username, password, salt)
        String result1 = PasswordUtil.encrypt(username, password, salt);
        System.out.println("encrypt('" + username + "', '" + password + "', '" + salt + "') = " + result1);
        
        // Test 2: encrypt(password, username, salt)
        String result2 = PasswordUtil.encrypt(password, username, salt);
        System.out.println("encrypt('" + password + "', '" + username + "', '" + salt + "') = " + result2);
    }
}
'''

print("Expected hash from database: 1E059DEED0A631FB")
print()
print("This test would require compiling Java code with JeecgBoot dependencies.")
print("Instead, let's check the login logs to see what's being computed...")
