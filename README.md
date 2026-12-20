# ecommerce-Sql-data-warehouse
My SQL star-schema e-commerce analytics project with KPIs CTEs, views and stored procedures
# E-Commerce Data Warehouse (`ecommerce_dw`)

A MySQL 8.0+ star-schema analytics project covering product KPIs, seller rankings, customer orders, and stored procedures.

## Schema Overview
- **Fact Table:** `fact_orders`
- **Dimension Tables:** `dim_products`, `dim_customers`, `dim_sellers`, `dim_payment_methods`, `dim_date`

## Files in This Repository
- `01_schema_and_data.sql` — Database creation, tables, and sample data
- `02_beginner_queries.sql` — 20 foundational SQL queries (joins, CTEs, subqueries, stored procedures)
- `03_product_kpis_and_views.sql` — Product-wise KPI query using CTEs and reusable `vw_product_kpis` view

## Key Skills Demonstrated
- Star Schema Design & ER Diagramming
- Joins, `GROUP BY`, `HAVING`, `UNION ALL`
- Subqueries, CTEs (`WITH`), and `RANK()` Window Functions
- MySQL Views & Parameterized Stored Procedures
