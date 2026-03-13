#!/usr/bin/env python3
"""
直接在数据库中更新管理员密码为已知的正确哈希值
"""

import psycopg2
import sys

# 数据库配置
DB_HOST = "127.0.0.1"
DB_PORT = 5432
DB_NAME = "jeecgboot"
DB_USER = "postgres"
DB_PASSWORD = "mm5621528"

# 已验证的正确密码哈希
CORRECT_PASSWORD_HASH = "1E059DEED0A631FB"
CORRECT_SALT = "63293188"

try:
    # 连接到 PostgreSQL
    conn = psycopg2.connect(
        host=DB_HOST,
        port=DB_PORT,
        database=DB_NAME,
        user=DB_USER,
        password=DB_PASSWORD
    )
    
    cursor = conn.cursor()
    
    print("=" * 70)
    print("直接更新管理员密码")
    print("=" * 70)
    
    # 首先查询当前的管理员用户
    cursor.execute("""
        SELECT id, username, password, salt 
        FROM sys_user 
        WHERE username = 'admin'
    """)
    
    result = cursor.fetchone()
    
    if result:
        user_id, username, old_password, old_salt = result
        print(f"\n当前管理员用户:")
        print(f"  ID:       {user_id}")
        print(f"  用户名:   {username}")
        print(f"  旧密码:   {old_password}")
        print(f"  旧盐值:   {old_salt}")
        
        # 更新密码和盐值
        cursor.execute("""
            UPDATE sys_user 
            SET password = %s, salt = %s 
            WHERE username = 'admin'
        """, (CORRECT_PASSWORD_HASH, CORRECT_SALT))
        
        conn.commit()
        
        print(f"\n更新后的管理员用户:")
        print(f"  新密码:   {CORRECT_PASSWORD_HASH}")
        print(f"  新盐值:   {CORRECT_SALT}")
        
        # 验证更新
        cursor.execute("""
            SELECT id, username, password, salt 
            FROM sys_user 
            WHERE username = 'admin'
        """)
        
        result = cursor.fetchone()
        if result:
            user_id, username, new_password, new_salt = result
            print(f"\n验证更新:")
            print(f"  密码匹配: {new_password == CORRECT_PASSWORD_HASH}")
            print(f"  盐值匹配: {new_salt == CORRECT_SALT}")
            
            if new_password == CORRECT_PASSWORD_HASH and new_salt == CORRECT_SALT:
                print("\n✓ 密码更新成功!")
                print("\n现在可以使用以下凭证登录:")
                print(f"  用户名: admin")
                print(f"  密码:   123456")
            else:
                print("\n✗ 密码更新失败!")
                sys.exit(1)
        else:
            print("\n✗ 无法验证更新!")
            sys.exit(1)
    else:
        print("✗ 管理员用户不存在!")
        sys.exit(1)
    
    cursor.close()
    conn.close()
    
    print("\n" + "=" * 70)
    
except Exception as e:
    print(f"错误: {e}")
    sys.exit(1)
