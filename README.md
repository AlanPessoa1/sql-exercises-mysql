# sql-exercises-mysql
# SQL Practice (MySQL) — Database Modeling & Queries

This repository contains two MySQL practice scripts focused on:
- Relational database modeling (tables, PK/FK constraints, normalization)
- Writing SQL queries using joins, filtering, subqueries, grouping, and ordering
- Applying constraints (PRIMARY KEY, FOREIGN KEY, UNIQUE) and basic schema evolution (ALTER TABLE)

## Contents

### 1) Orders & Products (Schema + Constraints)
File: `exercises/pedidos-schema.sql`

**What it covers**
- Creating a database schema for orders/customers/products
- Defining keys and relationships (PK/FK)
- Applying constraints such as UNIQUE and cascading behavior with `ALTER TABLE`

**Skills demonstrated**
- Relational modeling and integrity constraints
- Understanding of PK/FK design and constraint enforcement

---

### 2) Suppliers, Parts & Shipments (Schema + Sample Data + Queries)
File: `exercises/fornecedores-remessas.sql`

**What it covers**
- Creating tables for suppliers, parts, and shipments
- Inserting sample data
- Query exercises including:
  - `JOIN` with conditions
  - `DISTINCT`
  - `IN` / `NOT IN`
  - subqueries (e.g., comparisons against `AVG`)
  - `LIKE` pattern matching
  - `GROUP BY` + aggregate functions (`COUNT`, etc.)
  - `ORDER BY`

**Skills demonstrated**
- Querying relational data with joins and aggregation
- Subqueries and filtering patterns
- Practical SQL problem solving

## How to run (MySQL)

1. Open MySQL Workbench (or any MySQL client).
2. Create a new SQL tab and paste the contents of the file you want to run.
3. Execute the script.

> Tip: These scripts may include `CREATE DATABASE` / `USE` statements. If you don't want to create a new database, you can remove those lines and run the table definitions inside your existing schema.

## Notes
These files were created as part of academic practice and later organized here as a portfolio artifact.  
If you spot an inconsistency (e.g., duplicate primary keys in seed inserts), feel free to open an issue — I’m happy to refine the scripts as I continue improving.
