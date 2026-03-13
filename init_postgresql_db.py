#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
PostgreSQL 数据库初始化脚本
用于创建 JeecgBoot 数据库并导入 SQL 脚本
"""

import psycopg2
from psycopg2 import sql
import sys
import os
from pathlib import Path

# 设置 UTF-8 编码
if sys.platform == 'win32':
    import io
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
    sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8')


class PostgreSQLInitializer:
    def __init__(self, host='127.0.0.1', port=5432, user='postgres', password=''):
        self.host = host
        self.port = port
        self.user = user
        self.password = password
        self.conn = None
        self.cursor = None
    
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
            print(f"✓ 已连接到 PostgreSQL ({self.host}:{self.port})")
            return True
        except psycopg2.Error as e:
            print(f"✗ 连接失败: {e}")
            return False
    
    def create_database(self, db_name='jeecg-boot'):
        """创建数据库"""
        try:
            # 关闭自动提交以检查数据库
            self.conn.autocommit = False
            
            # 检查数据库是否存在
            self.cursor.execute(
                "SELECT 1 FROM pg_database WHERE datname = %s",
                (db_name,)
            )
            
            if self.cursor.fetchone():
                print(f"✓ 数据库 '{db_name}' 已存在")
                return True
            
            # 创建数据库 - 需要关闭事务
            self.conn.commit()
            self.conn.autocommit = True
            self.cursor.execute(
                sql.SQL("CREATE DATABASE {} ENCODING 'UTF8'").format(
                    sql.Identifier(db_name)
                )
            )
            self.conn.autocommit = False
            print(f"✓ 数据库 '{db_name}' 创建成功")
            return True
        except psycopg2.Error as e:
            print(f"✗ 创建数据库失败: {e}")
            return False
    
    def execute_sql_file(self, sql_file, db_name='jeecg-boot'):
        """执行 SQL 文件"""
        try:
            # 连接到目标数据库
            db_conn = psycopg2.connect(
                host=self.host,
                port=self.port,
                user=self.user,
                password=self.password,
                database=db_name
            )
            db_cursor = db_conn.cursor()
            
            # 读取 SQL 文件
            with open(sql_file, 'r', encoding='utf-8') as f:
                sql_content = f.read()
            
            # 分割 SQL 语句（简单的分割方式）
            statements = sql_content.split(';')
            
            executed = 0
            for statement in statements:
                statement = statement.strip()
                if statement and not statement.startswith('--'):
                    try:
                        db_cursor.execute(statement)
                        executed += 1
                    except psycopg2.Error as e:
                        # 某些语句可能失败，继续执行
                        print(f"  ⚠ 语句执行失败: {str(e)[:100]}")
            
            db_conn.commit()
            db_cursor.close()
            db_conn.close()
            
            print(f"✓ SQL 文件执行成功 ({executed} 条语句)")
            return True
        except FileNotFoundError:
            print(f"✗ SQL 文件不存在: {sql_file}")
            return False
        except psycopg2.Error as e:
            print(f"✗ 执行 SQL 文件失败: {e}")
            return False
        except Exception as e:
            print(f"✗ 错误: {e}")
            return False
    
    def close(self):
        """关闭连接"""
        if self.cursor:
            self.cursor.close()
        if self.conn:
            self.conn.close()
        print("✓ 连接已关闭")


def main():
    print("=" * 60)
    print("JeecgBoot PostgreSQL 数据库初始化工具")
    print("=" * 60)
    
    # 参数
    host = '127.0.0.1'
    port = 5432
    user = 'postgres'
    password = 'mm5621528'
    db_name = 'jeecg-boot'
    sql_file = 'jeecg-boot/db/jeecgboot-postgresql.sql'
    
    # 检查 SQL 文件是否存在
    if not Path(sql_file).exists():
        print(f"✗ SQL 文件不存在: {sql_file}")
        print("请先运行转换脚本: python convert_mysql_to_postgresql.py")
        sys.exit(1)
    
    # 初始化
    initializer = PostgreSQLInitializer(host, port, user, password)
    
    # 连接
    if not initializer.connect():
        sys.exit(1)
    
    # 创建数据库
    if not initializer.create_database(db_name):
        initializer.close()
        sys.exit(1)
    
    # 执行 SQL 文件
    if not initializer.execute_sql_file(sql_file, db_name):
        initializer.close()
        sys.exit(1)
    
    # 关闭连接
    initializer.close()
    
    print("\n" + "=" * 60)
    print("✓ 数据库初始化完成!")
    print("=" * 60)
    print(f"数据库名称: {db_name}")
    print(f"用户名: {user}")
    print(f"主机: {host}:{port}")
    print("\n接下来的步骤:")
    print("1. 启动 JeecgBoot 应用")
    print("2. 使用 -Dspring.profiles.active=postgresql 参数")
    print("   或在 application.yml 中设置 spring.profiles.active: postgresql")


if __name__ == '__main__':
    main()
