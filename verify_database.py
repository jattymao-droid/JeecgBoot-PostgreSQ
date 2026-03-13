#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
验证 PostgreSQL 数据库导入结果
"""

import psycopg2

try:
    conn = psycopg2.connect(
        host='127.0.0.1',
        port=5432,
        user='postgres',
        password='mm5621528',
        database='jeecg-boot'
    )
    cursor = conn.cursor()
    
    # 获取表数量
    cursor.execute("""
        SELECT COUNT(*) FROM information_schema.tables 
        WHERE table_schema = 'public'
    """)
    table_count = cursor.fetchone()[0]
    print(f"[OK] Total tables: {table_count}")
    
    # 列出所有表
    cursor.execute("""
        SELECT table_name FROM information_schema.tables 
        WHERE table_schema = 'public'
        ORDER BY table_name
    """)
    tables = cursor.fetchall()
    print(f"\n[OK] Tables created:")
    for table in tables[:20]:
        print(f"  - {table[0]}")
    
    if len(tables) > 20:
        print(f"  ... and {len(tables) - 20} more tables")
    
    # 检查关键表
    key_tables = ['sys_user', 'sys_role', 'sys_permission', 'sys_department']
    print(f"\n[CHECK] Key tables:")
    for table in key_tables:
        cursor.execute(f"""
            SELECT COUNT(*) FROM information_schema.tables 
            WHERE table_schema = 'public' AND table_name = '{table}'
        """)
        exists = cursor.fetchone()[0]
        if exists:
            cursor.execute(f"SELECT COUNT(*) FROM {table}")
            count = cursor.fetchone()[0]
            print(f"  - {table}: EXISTS ({count} rows)")
        else:
            print(f"  - {table}: NOT FOUND")
    
    cursor.close()
    conn.close()
    print("\n[OK] Database verification completed!")
    
except Exception as e:
    print(f"[ERROR] {e}")
