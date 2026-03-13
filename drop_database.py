#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import psycopg2

try:
    conn = psycopg2.connect(
        host='127.0.0.1',
        port=5432,
        user='postgres',
        password='mm5621528',
        database='postgres'
    )
    conn.autocommit = True
    cursor = conn.cursor()
    cursor.execute('DROP DATABASE IF EXISTS "jeecg-boot"')
    cursor.close()
    conn.close()
    print("✓ Database dropped successfully")
except Exception as e:
    print(f"✗ Error: {e}")
