#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
MySQL to PostgreSQL SQL 转换工具
用于将 JeecgBoot 项目的 MySQL SQL 脚本转换为 PostgreSQL 兼容格式
"""

import re
import sys
from pathlib import Path


class MySQLToPostgreSQLConverter:
    def __init__(self):
        self.conversions = []
    
    def convert(self, sql_content):
        """主转换方法"""
        # 1. 移除 MySQL 特定的语句
        sql_content = self._remove_mysql_specific(sql_content)
        
        # 2. 转换数据类型
        sql_content = self._convert_data_types(sql_content)
        
        # 3. 转换表和列定义
        sql_content = self._convert_table_definitions(sql_content)
        
        # 4. 转换函数和操作符
        sql_content = self._convert_functions(sql_content)
        
        # 5. 转换注释
        sql_content = self._convert_comments(sql_content)
        
        # 6. 添加 PostgreSQL 特定的设置
        sql_content = self._add_postgresql_settings(sql_content)
        
        return sql_content
    
    def _remove_mysql_specific(self, content):
        """移除 MySQL 特定的语句"""
        # 移除 CREATE DATABASE 语句
        content = re.sub(
            r"CREATE\s+DATABASE\s+.*?;",
            "",
            content,
            flags=re.IGNORECASE | re.DOTALL
        )
        
        # 移除 delimiter 语句
        content = re.sub(r"^delimiter\s+.*$", "", content, flags=re.IGNORECASE | re.MULTILINE)
        
        # 移除 SET NAMES
        content = re.sub(r"SET NAMES utf8mb4;?\n?", "", content, flags=re.IGNORECASE)
        
        # 移除 SET FOREIGN_KEY_CHECKS
        content = re.sub(r"SET FOREIGN_KEY_CHECKS\s*=\s*[01];?\n?", "", content, flags=re.IGNORECASE)
        
        # 移除 USE 语句，替换为 PostgreSQL 创建数据库语句
        use_match = re.search(r"USE\s+`?([^`;]+)`?;", content, flags=re.IGNORECASE)
        if use_match:
            db_name = use_match.group(1).strip('`')
            content = re.sub(
                r"USE\s+`?[^`;]+`?;",
                f"-- PostgreSQL database: {db_name}\n",
                content,
                flags=re.IGNORECASE
            )
        
        # 移除 CREATE PROCEDURE 和 CREATE FUNCTION（PostgreSQL 有不同的语法）
        # 简单的方法是移除整个 PROCEDURE/FUNCTION 块
        content = re.sub(
            r"CREATE\s+(PROCEDURE|FUNCTION)\s+[^;]*?END\s*(PROCEDURE|FUNCTION|;)",
            "",
            content,
            flags=re.IGNORECASE | re.DOTALL
        )
        
        return content
    
    def _convert_data_types(self, content):
        """转换数据类型"""
        # 大小写不敏感的替换
        replacements = [
            # 整数类型
            (r'\bint\((\d+)\)', 'integer', re.IGNORECASE),
            (r'\bbigint\((\d+)\)', 'bigint', re.IGNORECASE),
            (r'\bsmallint\((\d+)\)', 'smallint', re.IGNORECASE),
            (r'\btinyint\((\d+)\)', 'smallint', re.IGNORECASE),
            
            # 浮点类型
            (r'\bfloat\((\d+),(\d+)\)', 'real', re.IGNORECASE),
            (r'\bdouble\((\d+),(\d+)\)', 'double precision', re.IGNORECASE),
            (r'\bdecimal\((\d+),(\d+)\)', r'numeric(\1,\2)', re.IGNORECASE),
            
            # 字符串类型
            (r'\bvarchar\((\d+)\)', r'varchar(\1)', re.IGNORECASE),
            (r'\bchar\((\d+)\)', r'char(\1)', re.IGNORECASE),
            (r'\btext\b', 'text', re.IGNORECASE),
            (r'\blongtext\b', 'text', re.IGNORECASE),
            (r'\bmediumtext\b', 'text', re.IGNORECASE),
            
            # 日期时间类型
            (r'\bdatetime\b', 'timestamp', re.IGNORECASE),
            (r'\bdate\b', 'date', re.IGNORECASE),
            (r'\btime\b', 'time', re.IGNORECASE),
            (r'\btimestamp\b', 'timestamp', re.IGNORECASE),
            
            # 二进制类型
            (r'\bblob\b', 'bytea', re.IGNORECASE),
            (r'\blongblob\b', 'bytea', re.IGNORECASE),
            (r'\bmediumblob\b', 'bytea', re.IGNORECASE),
            
            # JSON 类型
            (r'\bjson\b', 'jsonb', re.IGNORECASE),
        ]
        
        for pattern, replacement, flags in replacements:
            content = re.sub(pattern, replacement, content, flags=flags)
        
        return content
    
    def _convert_table_definitions(self, content):
        """转换表定义"""
        # 移除表名和列名中的反引号
        content = re.sub(r'`([^`]+)`', r'\1', content)
        
        # 移除列定义中的 COMMENT（在列定义行中）
        # 匹配 COMMENT '...' 或 COMMENT "..."
        content = re.sub(
            r"\s+COMMENT\s+('[^']*'|\"[^\"]*\")",
            "",
            content,
            flags=re.IGNORECASE
        )
        
        # 移除表级别的 COMMENT
        content = re.sub(
            r"\s+COMMENT\s*=\s*'[^']*'",
            "",
            content,
            flags=re.IGNORECASE
        )
        
        # 转换 UNIQUE INDEX 为 UNIQUE 约束
        # UNIQUE INDEX idx_name(col1, col2) -> UNIQUE (col1, col2)
        content = re.sub(
            r"UNIQUE\s+INDEX\s+\w+\s*\(",
            "UNIQUE (",
            content,
            flags=re.IGNORECASE
        )
        
        # 移除普通 INDEX（转换为 CREATE INDEX 语句）
        # 简单处理：移除 INDEX 定义
        content = re.sub(
            r",?\s*INDEX\s+\w+\s*\([^)]+\)",
            "",
            content,
            flags=re.IGNORECASE
        )
        
        # 移除 ENGINE 和 CHARACTER SET 等 MySQL 特定选项
        content = re.sub(
            r"\s+ENGINE\s*=\s*\w+",
            "",
            content,
            flags=re.IGNORECASE
        )
        content = re.sub(
            r"\s+CHARACTER\s+SET\s*=?\s*\w+",
            "",
            content,
            flags=re.IGNORECASE
        )
        content = re.sub(
            r"\s+COLLATE\s*=?\s*[\w_]+",
            "",
            content,
            flags=re.IGNORECASE
        )
        content = re.sub(
            r"\s+ROW_FORMAT\s*=\s*\w+",
            "",
            content,
            flags=re.IGNORECASE
        )
        
        # 转换 AUTO_INCREMENT
        content = re.sub(
            r"AUTO_INCREMENT",
            "SERIAL",
            content,
            flags=re.IGNORECASE
        )
        
        # 转换 USING BTREE
        content = re.sub(
            r"\s+USING\s+BTREE",
            "",
            content,
            flags=re.IGNORECASE
        )
        
        # 转换 PRIMARY KEY 定义中的 USING BTREE
        content = re.sub(
            r"PRIMARY\s+KEY\s*\([^)]+\)\s+USING\s+BTREE",
            lambda m: m.group(0).replace(" USING BTREE", ""),
            content,
            flags=re.IGNORECASE
        )
        
        return content
    
    def _convert_functions(self, content):
        """转换函数和操作符"""
        # IFNULL -> COALESCE
        content = re.sub(
            r"\bIFNULL\s*\(",
            "COALESCE(",
            content,
            flags=re.IGNORECASE
        )
        
        # CONCAT -> ||
        content = re.sub(
            r"\bCONCAT\s*\(",
            "CONCAT(",
            content,
            flags=re.IGNORECASE
        )
        
        # NOW() 保持不变，PostgreSQL 也支持
        
        # UUID 函数
        content = re.sub(
            r"\bUUID\s*\(",
            "gen_random_uuid()",
            content,
            flags=re.IGNORECASE
        )
        
        return content
    
    def _convert_comments(self, content):
        """转换注释"""
        # MySQL 的 COMMENT 转换为 PostgreSQL 的 COMMENT ON
        # 这个比较复杂，暂时保留原样
        return content
    
    def _add_postgresql_settings(self, content):
        """添加 PostgreSQL 特定的设置"""
        # 在文件开头添加 PostgreSQL 设置
        header = """-- PostgreSQL SQL Script
-- Converted from MySQL
-- Created for JeecgBoot PostgreSQL Adaptation

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

"""
        return header + content
    
    def log_conversion(self, original, converted):
        """记录转换"""
        self.conversions.append({
            'original': original,
            'converted': converted
        })


def main():
    if len(sys.argv) < 2:
        print("用法: python convert_mysql_to_postgresql.py <input_file> [output_file]")
        print("示例: python convert_mysql_to_postgresql.py jeecgboot-mysql-5.7.sql jeecgboot-postgresql.sql")
        sys.exit(1)
    
    input_file = sys.argv[1]
    output_file = sys.argv[2] if len(sys.argv) > 2 else input_file.replace('.sql', '_postgresql.sql')
    
    # 读取输入文件
    try:
        with open(input_file, 'r', encoding='utf-8') as f:
            content = f.read()
    except FileNotFoundError:
        print(f"错误: 文件 {input_file} 不存在")
        sys.exit(1)
    except Exception as e:
        print(f"错误: 读取文件失败 - {e}")
        sys.exit(1)
    
    # 转换
    converter = MySQLToPostgreSQLConverter()
    converted_content = converter.convert(content)
    
    # 写入输出文件
    try:
        with open(output_file, 'w', encoding='utf-8') as f:
            f.write(converted_content)
        print(f"✓ 转换成功!")
        print(f"  输入文件: {input_file}")
        print(f"  输出文件: {output_file}")
        print(f"  转换项数: {len(converter.conversions)}")
    except Exception as e:
        print(f"错误: 写入文件失败 - {e}")
        sys.exit(1)


if __name__ == '__main__':
    main()
