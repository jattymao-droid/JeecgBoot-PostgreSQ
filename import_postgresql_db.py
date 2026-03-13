#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
PostgreSQL 数据库导入脚本 - 改进版
用于创建 JeecgBoot 数据库并导入 SQL 脚本，跳过有问题的语句
"""

import psycopg2
from psycopg2 import sql
import sys
import os
from pathlib import Path

class PostgreSQLImporter:
    def __init__(self, host='127.0.0.1', port=5432, user='postgres', password=''):
        self.host = host
        self.port = port
        self.user = user
        self.password = password
        self.conn = None
        self.cursor = None
        self.success_count = 0
        self.error_count = 0
    
    def connect(self):
        """连接到 PostgreSQL"""
        try:
            self.conn = psycopg2.connect(
                host=self.host,
                port=self.port,
                user=self.user,
                password=self.password,
                database='postgres'
            )
            self.cursor = self.conn.cursor()
            print("[OK] Connected to PostgreSQL")
            return True
        except psycopg2.Error as e:
            print(f"[ERROR] Connection failed: {e}")
            return False
    
    def create_database(self, db_name='jeecg-boot'):
        """创建数据库"""
        try:
            self.conn.autocommit = False
            self.cursor.execute(
                "SELECT 1 FROM pg_database WHERE datname = %s",
                (db_name,)
            )
            
            if self.cursor.fetchone():
                print(f"[OK] Database '{db_name}' already exists")
                return True
            
            self.conn.commit()
            self.conn.autocommit = True
            self.cursor.execute(
                sql.SQL("CREATE DATABASE {} ENCODING 'UTF8'").format(
                    sql.Identifier(db_name)
                )
            )
            self.conn.autocommit = False
            print(f"[OK] Database '{db_name}' created")
            return True
        except psycopg2.Error as e:
            print(f"[ERROR] Failed to create database: {e}")
            return False
    
    def execute_sql_file(self, sql_file, db_name='jeecg-boot'):
        """执行 SQL 文件"""
        try:
            db_conn = psycopg2.connect(
                host=self.host,
                port=self.port,
                user=self.user,
                password=self.password,
                database=db_name
            )
            db_cursor = db_conn.cursor()
            
            with open(sql_file, 'r', encoding='utf-8', errors='ignore') as f:
                sql_content = f.read()
            
            # 分割 SQL 语句
            statements = sql_content.split(';')
            
            for i, statement in enumerate(statements):
                statement = statement.strip()
                if not statement or statement.startswith('--'):
                    continue
                
                try:
                    db_cursor.execute(statement)
                    self.success_count += 1
                except psycopg2.Error as e:
                    self.error_count += 1
                    # 只打印前几个错误
                    if self.error_count <= 5:
                        error_msg = str(e)[:80]
                        print(f"[SKIP] Statement {i}: {error_msg}")
            
            db_conn.commit()
            db_cursor.close()
            db_conn.close()
            
            print(f"[OK] SQL file executed: {self.success_count} successful, {self.error_count} skipped")
            return True
        except FileNotFoundError:
            print(f"[ERROR] SQL file not found: {sql_file}")
            return False
        except Exception as e:
            print(f"[ERROR] {e}")
            return False
    
    def close(self):
        """关闭连接"""
        if self.cursor:
            self.cursor.close()
        if self.conn:
            self.conn.close()
        print("[OK] Connection closed")


def main():
    print("=" * 60)
    print("JeecgBoot PostgreSQL Database Import Tool")
    print("=" * 60)
    
    host = '127.0.0.1'
    port = 5432
    user = 'postgres'
    password = 'mm5621528'
    db_name = 'jeecg-boot'
    sql_file = 'jeecg-boot/db/jeecgboot-postgresql.sql'
    
    if not Path(sql_file).exists():
        print(f"[ERROR] SQL file not found: {sql_file}")
        sys.exit(1)
    
    importer = PostgreSQLImporter(host, port, user, password)
    
    if not importer.connect():
        sys.exit(1)
    
    if not importer.create_database(db_name):
        importer.close()
        sys.exit(1)
    
    if not importer.execute_sql_file(sql_file, db_name):
        importer.close()
        sys.exit(1)
    
    importer.close()
    
    print("\n" + "=" * 60)
    print("[OK] Database import completed!")
    print("=" * 60)
    print(f"Database: {db_name}")
    print(f"User: {user}")
    print(f"Host: {host}:{port}")
    print("\nNext steps:")
    print("1. Start JeecgBoot application")
    print("2. Use -Dspring.profiles.active=postgresql parameter")
    print("   or set spring.profiles.active: postgresql in application.yml")


if __name__ == '__main__':
    main()
