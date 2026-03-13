#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
直接从MySQL SQL文件导入到PostgreSQL，实时转换
"""

import re
import sys
import psycopg2
from psycopg2 import sql

def convert_mysql_to_postgresql(sql_content):
    """将MySQL SQL转换为PostgreSQL SQL"""
    
    # 移除MySQL特定的语句
    sql_content = re.sub(r'SET NAMES.*?;', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'SET FOREIGN_KEY_CHECKS.*?;', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'SET SQL_MODE.*?;', '', sql_content, flags=re.IGNORECASE)
    
    # 移除MySQL的USE语句
    sql_content = re.sub(r'USE\s+`[^`]+`;', '', sql_content, flags=re.IGNORECASE)
    
    # 移除MySQL的CREATE DATABASE语句
    sql_content = re.sub(r'CREATE\s+DATABASE.*?;', '', sql_content, flags=re.IGNORECASE | re.DOTALL)
    
    # 转换数据类型
    type_mapping = {
        r'\bINT\b': 'INTEGER',
        r'\bBIGINT\b': 'BIGINT',
        r'\bSMALLINT\b': 'SMALLINT',
        r'\bTINYINT\b': 'SMALLINT',
        r'\bDOUBLE\b': 'DOUBLE PRECISION',
        r'\bFLOAT\b': 'REAL',
        r'\bDECIMAL\b': 'NUMERIC',
        r'\bDATETIME\b': 'TIMESTAMP',
        r'\bDATE\b': 'DATE',
        r'\bTIME\b': 'TIME',
        r'\bTEXT\b': 'TEXT',
        r'\bLONGTEXT\b': 'TEXT',
        r'\bBLOB\b': 'BYTEA',
        r'\bLONGBLOB\b': 'BYTEA',
        r'\bVARCHAR\b': 'VARCHAR',
        r'\bCHAR\b': 'CHAR',
        r'\bBOOLEAN\b': 'BOOLEAN',
        r'\bJSON\b': 'JSONB',
    }
    
    for mysql_type, pg_type in type_mapping.items():
        sql_content = re.sub(mysql_type, pg_type, sql_content, flags=re.IGNORECASE)
    
    # 移除MySQL表选项
    sql_content = re.sub(r'\s+ENGINE\s*=\s*\w+', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'\s+DEFAULT\s+CHARSET\s*=\s*\w+', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'\s+COLLATE\s*=\s*\w+', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'\s+ROW_FORMAT\s*=\s*\w+', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'\s+AUTO_INCREMENT\s*=\s*\d+', '', sql_content, flags=re.IGNORECASE)
    sql_content = re.sub(r'\s+COMMENT\s*=\s*\'[^\']*\'', '', sql_content, flags=re.IGNORECASE)
    
    # 移除反引号
    sql_content = sql_content.replace('`', '"')
    
    # 转换AUTO_INCREMENT为SERIAL
    sql_content = re.sub(
        r'(\w+)\s+INT\s+NOT\s+NULL\s+AUTO_INCREMENT',
        r'\1 SERIAL',
        sql_content,
        flags=re.IGNORECASE
    )
    
    # 移除PRIMARY KEY中的AUTO_INCREMENT
    sql_content = re.sub(r'\s+AUTO_INCREMENT', '', sql_content, flags=re.IGNORECASE)
    
    return sql_content

def import_to_postgresql(mysql_sql_file, db_host, db_user, db_password, db_name):
    """从MySQL SQL文件导入到PostgreSQL"""
    
    print(f"读取MySQL SQL文件: {mysql_sql_file}")
    with open(mysql_sql_file, 'r', encoding='utf-8') as f:
        sql_content = f.read()
    
    print("转换SQL语句...")
    sql_content = convert_mysql_to_postgresql(sql_content)
    
    # 分割SQL语句
    statements = []
    current_statement = ""
    in_string = False
    string_char = None
    
    for char in sql_content:
        if char in ('"', "'") and (not current_statement or current_statement[-1] != '\\'):
            if not in_string:
                in_string = True
                string_char = char
            elif char == string_char:
                in_string = False
        
        current_statement += char
        
        if char == ';' and not in_string:
            if current_statement.strip():
                statements.append(current_statement.strip())
            current_statement = ""
    
    if current_statement.strip():
        statements.append(current_statement.strip())
    
    print(f"找到 {len(statements)} 个SQL语句")
    
    # 连接到PostgreSQL
    print(f"连接到PostgreSQL: {db_host}:{db_name}")
    try:
        conn = psycopg2.connect(
            host=db_host,
            user=db_user,
            password=db_password,
            database=db_name
        )
        cursor = conn.cursor()
        
        # 执行SQL语句
        success_count = 0
        error_count = 0
        
        for i, statement in enumerate(statements, 1):
            if not statement.strip():
                continue
            
            try:
                cursor.execute(statement)
                success_count += 1
                if i % 50 == 0:
                    print(f"已执行 {i}/{len(statements)} 个语句...")
            except Exception as e:
                error_count += 1
                print(f"错误 (语句 {i}): {str(e)[:100]}")
                # 继续执行下一个语句
        
        conn.commit()
        cursor.close()
        conn.close()
        
        print(f"\n导入完成!")
        print(f"成功: {success_count}")
        print(f"失败: {error_count}")
        
    except Exception as e:
        print(f"连接失败: {e}")
        sys.exit(1)

if __name__ == '__main__':
    import_to_postgresql(
        'JeecgBoot/jeecg-boot/db/jeecgboot-mysql-5.7.sql',
        '127.0.0.1',
        'postgres',
        'mm5621528',
        'jeecgboot'
    )
