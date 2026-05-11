# 🏭 智慧仓储管理系统 (Smart Warehousing)

[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?logo=mysql)](https://www.mysql.com/)
[![Database](https://img.shields.io/badge/Database-Design-orange?logo=databricks)](https://en.wikipedia.org/wiki/Database_design)
[![SQL](https://img.shields.io/badge/SQL-Standard-lightgrey?logo=amazondocumentdb)](https://en.wikipedia.org/wiki/SQL)

## 📖 项目简介

智慧仓储管理系统 —— 完整的仓储业务数据库设计，涵盖入库、出库、库存管理、盘点等核心业务流程，适用于中小型仓库的数字化管理需求。

## ✨ 核心业务

- 📦 **入库管理** - 采购入库、退货入库、调拨入库
- 🚚 **出库管理** - 销售出库、领料出库、调拨出库
- 📊 **库存管理** - 实时库存查询、库存预警、安全库存
- 🔍 **盘点管理** - 盘点计划、盘点执行、差异处理
- 🏗 **库位管理** - 仓库/库区/库位三级架构
- 📋 **报表统计** - 库存报表、出入库流水、周转率分析

## 🛠 技术栈

| 层级 | 技术 |
|------|------|
| **数据库** | MySQL 8.0 |
| **设计工具** | ER 图 (Markdown / Mermaid) |
| **远程工具** | 数据库远程管理 |

## 📁 项目结构

```
06-smartWarehousing/
├── dhwms.sql                  # 完整数据库脚本（含示例数据）
├── core_tables.sql            # 核心表结构
├── er_diagram.md              # ER 实体关系图
├── 远程应用地址.txt            # 远程连接配置
├── .gitignore
└── README.md
```

## 📊 数据表概览

核心表包括：
- 仓库信息表 (warehouse)
- 库区信息表 (area)
- 库位信息表 (location)
- 供应商信息表 (supplier)
- 客户信息表 (customer)
- 入库单/入库明细
- 出库单/出库明细
- 库存表 (inventory)
- 盘点单/盘点明细
- 调拨单/调拨明细

详细表结构见 `core_tables.sql`。

## 🚀 快速开始

```bash
# 1. 创建数据库
mysql -u root -p -e "CREATE DATABASE smart_warehousing DEFAULT CHARSET utf8mb4;"

# 2. 导入完整数据
mysql -u root -p smart_warehousing < dhwms.sql

# 3. 或仅导入表结构
mysql -u root -p smart_warehousing < core_tables.sql
```

## 📄 License

MIT © [putong1024](https://github.com/putong1024)
