# 📊 Retail Sales Analysis (SQL Project)
A SQL portfolio project analyzing retail sales data to answer real business questions — built with SQLite, covering table design, joins, aggregations, subqueries, CTEs, and window functions.

## 🎯 Project Overview
This project simulates a small retail business database with customers, products, and sales transactions. It demonstrates the ability to design a relational schema, write clean SQL from basic to advanced level, and extract business insights such as revenue trends, top customers, and best-selling products.

## 🗂️ Folder Structure
sql-retail-sales-analysis/
├── schema/
│   └── create_tables.sql       # Table definitions (DDL)
├── data/
│   ├── insert_data.sql         # Sample data (DML)
│   └── retail_sales.db         # SQLite database file
├── sql/
│   ├── 01_basic_queries.sql
│   ├── 02_intermediate_queries.sql
│   └── 03_advanced_queries.sql
├── docs/
│   └── schema-design.md        # Schema design notes
├── screenshots/                # Query output screenshots
└── README.md

## 🧱 Database Schema
**customers** — customer_id (PK), customer_name, city, signup_date  
**products** — product_id (PK), product_name, category, price  
**sales** — sale_id (PK), customer_id (FK), product_id (FK), quantity, sale_date

See full schema notes: [`docs/schema-design.md`](docs/schema-design.md)

## 🛠️ Tools Used
- SQLite3
- SQL (DDL, DML, DQL)
- Git & GitHub

## 🔍 Key SQL Concepts Demonstrated
- Table creation with primary/foreign keys
- INNER JOINs across multiple tables
- Aggregate functions (SUM, COUNT, AVG)
- GROUP BY / HAVING
- Subqueries
- Common Table Expressions (CTEs)
- Window functions (RANK, running totals)

## 📈 Sample Insights
- Identified top-spending customers using window functions
- Calculated monthly revenue trends
- Found best-selling products by quantity and revenue
- Built a running total of daily revenue

## 🖼️ Screenshots

### Top Spending Customers
![Top Spenders](screenshots/top_spenders.png)

### Customer Ranking by Spend
![Customer Ranking](screenshots/customer_ranking.png)

### Running Revenue Total
![Running Total](screenshots/running_revenue_total.png)

## 🚀 How to Run This Project
```bash
# Clone the repo
git clone https://github.com/YOUR-USERNAME/sql-retail-sales-analysis.git
cd sql-retail-sales-analysis

# Create the database and tables
sqlite3 data/retail_sales.db < schema/create_tables.sql

# Insert sample data
sqlite3 data/retail_sales.db < data/insert_data.sql

# Run queries
sqlite3 -header -column data/retail_sales.db < sql/02_intermediate_queries.sql