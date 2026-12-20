CREATE DATABASE IF NOT EXISTS ecommerce_dw;
USE ecommerce_dw;

/* =========================================
   1. CREATE DIMENSION & FACT TABLES
   ========================================= */

CREATE TABLE IF NOT EXISTS dim_customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    loyalty_tier VARCHAR(20),
    signup_date DATE
);

CREATE TABLE IF NOT EXISTS dim_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    brand VARCHAR(50),
    unit_cost DECIMAL(10, 2),
    list_price DECIMAL(10, 2)
);

CREATE TABLE IF NOT EXISTS dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE,
    day_of_week VARCHAR(15),
    is_weekend BOOLEAN,
    month_num INT,
    month_name VARCHAR(15),
    quarter INT,
    year INT
);

CREATE TABLE IF NOT EXISTS dim_sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100),
    seller_region VARCHAR(50),
    seller_rating DECIMAL(3, 2),
    fulfillment_type VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS dim_payment_methods (
    payment_method_id INT PRIMARY KEY,
    payment_type VARCHAR(30),
    provider VARCHAR(50),
    is_installment BOOLEAN
);

CREATE TABLE IF NOT EXISTS fact_orders (
    order_item_id INT PRIMARY KEY,
    order_id VARCHAR(20),
    customer_id INT,
    product_id INT,
    order_date_id INT,
    seller_id INT,
    payment_method_id INT,
    quantity INT,
    unit_selling_price DECIMAL(10, 2),
    discount_amount DECIMAL(10, 2),
    shipping_fee DECIMAL(10, 2),
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES dim_customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_products(product_id),
    FOREIGN KEY (order_date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (seller_id) REFERENCES dim_sellers(seller_id),
    FOREIGN KEY (payment_method_id) REFERENCES dim_payment_methods(payment_method_id)
);

/* =========================================
   2. INSERT DATA INTO DIMENSIONS
   ========================================= */

INSERT INTO dim_customers VALUES
(101, 'Aarav Sharma', 'aarav.s@example.com', 'Chennai', 'Tamil Nadu', 'India', 'Platinum', '2026-01-05'),
(102, 'Priya Nair', 'priya.n@example.com', 'Bengaluru', 'Karnataka', 'India', 'Gold', '2026-01-12'),
(103, 'Rohan Verma', 'rohan.v@example.com', 'Mumbai', 'Maharashtra', 'India', 'Silver', '2026-01-20'),
(104, 'Ananya Iyer', 'ananya.i@example.com', 'Coimbatore', 'Tamil Nadu', 'India', 'Bronze', '2026-02-02'),
(105, 'Vikram Patel', 'vikram.p@example.com', 'Ahmedabad', 'Gujarat', 'India', 'Gold', '2026-02-10'),
(106, 'Meera Krishnan', 'meera.k@example.com', 'Hyderabad', 'Telangana', 'India', 'Silver', '2026-02-18'),
(107, 'Karthik Subramanian', 'karthik.s@example.com', 'Madurai', 'Tamil Nadu', 'India', 'Platinum', '2026-03-04'),
(108, 'Sneha Reddy', 'sneha.r@example.com', 'Hyderabad', 'Telangana', 'India', 'Silver', '2026-03-19'),
(109, 'Dev Malhotra', 'dev.m@example.com', 'Delhi', 'Delhi', 'India', 'Bronze', '2026-04-08'),
(110, 'Divya Menon', 'divya.m@example.com', 'Kochi', 'Kerala', 'India', 'Gold', '2026-04-21'),
(111, 'Siddharth Joshi', 'sid.j@example.com', 'Pune', 'Maharashtra', 'India', 'Silver', '2026-05-11'),
(112, 'Nandini Rao', 'nandini.r@example.com', 'Bengaluru', 'Karnataka', 'India', 'Bronze', '2026-06-03');

INSERT INTO dim_products VALUES
(201, 'Noise-Cancelling Headphones', 'Electronics', 'Audio', 'SoundMax', 45.00, 89.99),
(202, 'Mechanical Gaming Keyboard', 'Electronics', 'Peripherals', 'KeyForge', 35.00, 74.99),
(203, 'Ergonomic Mesh Office Chair', 'Furniture', 'Office', 'ComfortPro', 110.00, 219.99),
(204, 'Stainless Steel Water Bottle', 'Home & Kitchen', 'Drinkware', 'HydroPure', 8.00, 19.99),
(205, 'Running Shoes AirLite', 'Apparel', 'Footwear', 'StrideX', 32.00, 69.99),
(206, 'Smart Fitness Watch', 'Electronics', 'Wearables', 'PulseTech', 55.00, 119.99),
(207, 'Ceramic Coffee Pour-Over Set', 'Home & Kitchen', 'Kitchenware', 'BrewCraft', 14.00, 34.99),
(208, 'Cotton Oversized Hoodie', 'Apparel', 'Outerwear', 'UrbanThread', 18.00, 44.99);

INSERT INTO dim_date VALUES
(20260108, '2026-01-08', 'Thursday', FALSE, 1, 'January', 1, 2026),
(20260115, '2026-01-15', 'Thursday', FALSE, 1, 'January', 1, 2026),
(20260124, '2026-01-24', 'Saturday', TRUE, 1, 'January', 1, 2026),
(20260130, '2026-01-30', 'Friday', FALSE, 1, 'January', 1, 2026),
(20260205, '2026-02-05', 'Thursday', FALSE, 2, 'February', 1, 2026),
(20260214, '2026-02-14', 'Saturday', TRUE, 2, 'February', 1, 2026),
(20260220, '2026-02-20', 'Friday', FALSE, 2, 'February', 1, 2026),
(20260227, '2026-02-27', 'Friday', FALSE, 2, 'February', 1, 2026),
(20260306, '2026-03-06', 'Friday', FALSE, 3, 'March', 1, 2026),
(20260314, '2026-03-14', 'Saturday', TRUE, 3, 'March', 1, 2026),
(20260322, '2026-03-22', 'Sunday', TRUE, 3, 'March', 1, 2026),
(20260329, '2026-03-29', 'Sunday', TRUE, 3, 'March', 1, 2026),
(20260404, '2026-04-04', 'Saturday', TRUE, 4, 'April', 2, 2026),
(20260412, '2026-04-12', 'Sunday', TRUE, 4, 'April', 2, 2026),
(20260419, '2026-04-19', 'Sunday', TRUE, 4, 'April', 2, 2026),
(20260426, '2026-04-26', 'Sunday', TRUE, 4, 'April', 2, 2026),
(20260503, '2026-05-03', 'Sunday', TRUE, 5, 'May', 2, 2026),
(20260514, '2026-05-14', 'Thursday', FALSE, 5, 'May', 2, 2026),
(20260521, '2026-05-21', 'Thursday', FALSE, 5, 'May', 2, 2026),
(20260530, '2026-05-30', 'Saturday', TRUE, 5, 'May', 2, 2026),
(20260605, '2026-06-05', 'Friday', FALSE, 6, 'June', 2, 2026),
(20260612, '2026-06-12', 'Friday', FALSE, 6, 'June', 2, 2026),
(20260619, '2026-06-19', 'Friday', FALSE, 6, 'June', 2, 2026),
(20260627, '2026-06-27', 'Saturday', TRUE, 6, 'June', 2, 2026);

INSERT INTO dim_sellers VALUES
(301, 'ElectroHub Direct', 'South', 4.80, 'Platform Fulfilled'),
(302, 'UrbanLiving Store', 'West', 4.45, 'Merchant Fulfilled'),
(303, 'ActiveGear India', 'South', 4.65, 'Platform Fulfilled'),
(304, 'GadgetWorld Retail', 'North', 4.10, 'Merchant Fulfilled'),
(305, 'StyleCraft Apparel', 'West', 4.55, 'Platform Fulfilled');

INSERT INTO dim_payment_methods VALUES
(401, 'UPI', 'GPay', FALSE),
(402, 'Credit Card', 'HDFC Bank', TRUE),
(403, 'Debit Card', 'ICICI Bank', FALSE),
(404, 'Wallet', 'Amazon Pay', FALSE),
(405, 'BNPL', 'Simpl', TRUE);

/* =========================================
   3. INSERT DATA INTO FACT TABLE (50 ROWS)
   ========================================= */

INSERT INTO fact_orders VALUES
(1,  'ORD-1001', 101, 201, 20260108, 301, 401, 1, 89.99,  10.00, 0.00,  'Delivered'),
(2,  'ORD-1001', 101, 204, 20260108, 302, 401, 2, 19.99,  0.00,  0.00,  'Delivered'),
(3,  'ORD-1002', 102, 203, 20260115, 302, 402, 1, 219.99, 25.00, 15.00, 'Delivered'),
(4,  'ORD-1003', 103, 205, 20260124, 303, 403, 1, 69.99,  5.00,  5.00,  'Delivered'),
(5,  'ORD-1004', 101, 207, 20260130, 302, 401, 1, 34.99,  0.00,  0.00,  'Delivered'),
(6,  'ORD-1005', 104, 202, 20260205, 304, 405, 1, 74.99,  0.00,  5.00,  'Delivered'),
(7,  'ORD-1006', 101, 206, 20260214, 301, 402, 1, 119.99, 15.00, 0.00,  'Delivered'),
(8,  'ORD-1007', 105, 201, 20260214, 301, 404, 2, 89.99,  20.00, 0.00,  'Delivered'),
(9,  'ORD-1008', 102, 208, 20260220, 305, 401, 2, 44.99,  5.00,  0.00,  'Delivered'),
(10, 'ORD-1009', 106, 204, 20260220, 302, 401, 3, 19.99,  3.00,  4.00,  'Delivered'),
(11, 'ORD-1010', 103, 208, 20260227, 305, 403, 1, 44.99,  0.00,  5.00,  'Returned'),
(12, 'ORD-1011', 105, 205, 20260227, 303, 402, 1, 69.99,  0.00,  0.00,  'Delivered'),
(13, 'ORD-1012', 107, 203, 20260306, 302, 402, 1, 219.99, 20.00, 15.00, 'Delivered'),
(14, 'ORD-1012', 107, 202, 20260306, 301, 402, 1, 74.99,  5.00,  0.00,  'Delivered'),
(15, 'ORD-1013', 101, 205, 20260314, 303, 401, 1, 69.99,  10.00, 0.00,  'Delivered'),
(16, 'ORD-1014', 104, 204, 20260314, 302, 401, 2, 19.99,  0.00,  4.00,  'Cancelled'),
(17, 'ORD-1015', 108, 206, 20260322, 301, 405, 1, 119.99, 10.00, 0.00,  'Delivered'),
(18, 'ORD-1016', 102, 207, 20260322, 302, 401, 2, 34.99,  5.00,  0.00,  'Delivered'),
(19, 'ORD-1017', 105, 206, 20260329, 301, 402, 1, 119.99, 15.00, 0.00,  'Delivered'),
(20, 'ORD-1018', 107, 201, 20260329, 301, 402, 1, 89.99,  0.00,  0.00,  'Delivered'),
(21, 'ORD-1019', 101, 203, 20260404, 302, 402, 1, 219.99, 30.00, 0.00,  'Delivered'),
(22, 'ORD-1020', 109, 202, 20260412, 304, 403, 1, 74.99,  5.00,  5.00,  'Delivered'),
(23, 'ORD-1021', 106, 208, 20260412, 305, 401, 1, 44.99,  0.00,  4.00,  'Delivered'),
(24, 'ORD-1022', 107, 206, 20260419, 301, 402, 2, 119.99, 25.00, 0.00,  'Delivered'),
(25, 'ORD-1023', 110, 205, 20260426, 303, 401, 2, 69.99,  10.00, 0.00,  'Delivered'),
(26, 'ORD-1023', 110, 204, 20260426, 302, 401, 1, 19.99,  0.00,  0.00,  'Delivered'),
(27, 'ORD-1024', 108, 207, 20260426, 302, 404, 1, 34.99,  0.00,  4.00,  'Returned'),
(28, 'ORD-1025', 105, 202, 20260426, 301, 402, 1, 74.99,  5.00,  0.00,  'Delivered'),
(29, 'ORD-1026', 101, 208, 20260503, 305, 401, 2, 44.99,  10.00, 0.00,  'Delivered'),
(30, 'ORD-1027', 102, 201, 20260503, 301, 402, 1, 89.99,  10.00, 0.00,  'Delivered'),
(31, 'ORD-1028', 111, 206, 20260514, 301, 405, 1, 119.99, 10.00, 0.00,  'Delivered'),
(32, 'ORD-1029', 107, 205, 20260514, 303, 402, 2, 69.99,  15.00, 0.00,  'Delivered'),
(33, 'ORD-1030', 110, 203, 20260521, 302, 402, 1, 219.99, 20.00, 15.00, 'Delivered'),
(34, 'ORD-1031', 109, 204, 20260521, 302, 401, 2, 19.99,  0.00,  4.00,  'Cancelled'),
(35, 'ORD-1032', 105, 208, 20260530, 305, 404, 2, 44.99,  8.00,  0.00,  'Delivered'),
(36, 'ORD-1033', 108, 201, 20260530, 304, 403, 1, 89.99,  5.00,  5.00,  'Delivered'),
(37, 'ORD-1034', 111, 207, 20260530, 302, 401, 1, 34.99,  0.00,  4.00,  'Delivered'),
(38, 'ORD-1035', 101, 202, 20260605, 301, 402, 1, 74.99,  10.00, 0.00,  'Delivered'),
(39, 'ORD-1035', 101, 204, 20260605, 302, 402, 1, 19.99,  0.00,  0.00,  'Delivered'),
(40, 'ORD-1036', 112, 205, 20260605, 303, 401, 1, 69.99,  5.00,  5.00,  'Delivered'),
(41, 'ORD-1037', 107, 208, 20260612, 305, 402, 3, 44.99,  15.00, 0.00,  'Delivered'),
(42, 'ORD-1038', 110, 201, 20260612, 301, 401, 1, 89.99,  10.00, 0.00,  'Delivered'),
(43, 'ORD-1039', 102, 206, 20260619, 301, 402, 1, 119.99, 15.00, 0.00,  'Delivered'),
(44, 'ORD-1040', 111, 202, 20260619, 301, 405, 1, 74.99,  5.00,  0.00,  'Delivered'),
(45, 'ORD-1041', 105, 207, 20260619, 302, 401, 2, 34.99,  5.00,  0.00,  'Delivered'),
(46, 'ORD-1042', 112, 208, 20260627, 305, 401, 1, 44.99,  0.00,  4.00,  'Delivered'),
(47, 'ORD-1043', 107, 204, 20260627, 302, 402, 4, 19.99,  8.00,  0.00,  'Delivered'),
(48, 'ORD-1044', 110, 206, 20260627, 301, 402, 1, 119.99, 10.00, 0.00,  'Delivered'),
(49, 'ORD-1045', 108, 205, 20260627, 303, 404, 1, 69.99,  5.00,  5.00,  'Shipped'),
(50, 'ORD-1046', 101, 201, 20260627, 301, 401, 1, 89.99,  15.00, 0.00,  'Delivered');

/* =========================================
                21 SQL QUERIES
   ========================================= */

use ecommerce_dw;

-- 1. All products with name, category, and list price
SELECT product_name, category, list_price
FROM dim_products;

-- 2. Returned order rows
SELECT *
FROM fact_orders
WHERE order_status = 'Returned';

-- 3. Customers from a specific city
SELECT full_name, city, loyalty_tier
FROM dim_customers
WHERE city = 'Chennai';

-- 4. Top 10 most expensive products
SELECT product_id, product_name, list_price
FROM dim_products
ORDER BY list_price DESC
LIMIT 10;

-- 5. Order items with a discount greater than 0
SELECT order_item_id, order_id, product_id, discount_amount
FROM fact_orders
WHERE discount_amount > 0;
-- 6. Total rows in fact_orders
SELECT COUNT(*) AS total_rows
FROM fact_orders;

-- 7. Total unique orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM fact_orders;

-- 8. Product count per category
SELECT category, COUNT(*) AS product_count
FROM dim_products
GROUP BY category;

-- 9. Total quantity sold per product_id
SELECT product_id, SUM(quantity) AS total_units_sold
FROM fact_orders
GROUP BY product_id;

-- 10. Order row count per status
SELECT order_status, COUNT(*) AS row_count
FROM fact_orders
GROUP BY order_status;

-- 11. Order items with product details
SELECT f.order_id, p.product_name, p.category, f.quantity
FROM fact_orders f
JOIN dim_products p
    ON f.product_id = p.product_id;

-- 12. Seller name and fulfilled item count
SELECT s.seller_name, COUNT(f.order_item_id) AS items_fulfilled
FROM dim_sellers s
LEFT JOIN fact_orders f
    ON s.seller_id = f.seller_id
GROUP BY s.seller_id, s.seller_name;

-- 13. Categories with more than 5 products
SELECT category, COUNT(*) AS product_count
FROM dim_products
GROUP BY category
HAVING COUNT(*) > 5;

-- 14. Combined Returned and Cancelled order IDs
SELECT 'Returned' AS status_label, order_id
FROM fact_orders
WHERE order_status = 'Returned'
UNION ALL
SELECT 'Cancelled' AS status_label, order_id
FROM fact_orders
WHERE order_status = 'Cancelled';

-- 15. Subquery (WHERE IN): Products that have at least one Returned row
SELECT product_id, product_name, category
FROM dim_products
WHERE product_id IN (
    SELECT DISTINCT product_id
    FROM fact_orders
    WHERE order_status = 'Returned'
);

-- 16. Scalar subquery: Product price vs. overall average list price
SELECT
    product_name,
    list_price,
    list_price - (SELECT AVG(list_price) FROM dim_products) AS diff_from_avg_price
FROM dim_products;

-- 17. Simple CTE: Total quantity per product joined to dim_products
WITH product_qty AS (
    SELECT product_id, SUM(quantity) AS total_units_sold
    FROM fact_orders
    GROUP BY product_id
)
SELECT p.product_id, p.product_name, q.total_units_sold
FROM dim_products p
LEFT JOIN product_qty q
    ON p.product_id = q.product_id;

-- 18. CTE + RANK(): Rank sellers by gross line value
WITH seller_sales AS (
    SELECT
        seller_id,
        SUM(quantity * unit_selling_price) AS gross_sales
    FROM fact_orders
    GROUP BY seller_id
)
SELECT
    seller_id,
    gross_sales,
    RANK() OVER (ORDER BY gross_sales DESC) AS sales_rank
FROM seller_sales;

-- 19. Stored Procedure: Orders by status
DELIMITER //
CREATE PROCEDURE sp_orders_by_status(IN p_status VARCHAR(20))
BEGIN
    SELECT order_id, product_id, quantity, order_status
    FROM fact_orders
    WHERE order_status = p_status;
END //
DELIMITER ;
 CALL sp_orders_by_status('Returned');

-- 20. Stored Procedure: All orders and dates for one customer
DELIMITER //
CREATE PROCEDURE sp_customer_orders(IN p_customer_id INT)
BEGIN
    SELECT DISTINCT
        f.order_id,
        d.full_date,
        f.order_status
    FROM fact_orders f
    JOIN dim_date d
        ON f.order_date_id = d.date_id
    WHERE f.customer_id = d.customer_id
    ORDER BY d.full_date DESC, f.order_id;
END //
DELIMITER ;
CALL sp_customer_orders(3);

-- 20. Which customers placed at least 2 non-cancelled orders and generated more than 5,000 in gross line value (after discounts)?
USE ecommerce_dw;

SELECT
    c.customer_id,
    c.full_name,
    c.city,
    c.loyalty_tier,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity * f.unit_selling_price - IF(f.discount_amount IS NULL, 0, f.discount_amount)) AS net_spend
FROM dim_customers c
JOIN fact_orders f
    ON c.customer_id = f.customer_id
WHERE f.order_status <> 'Cancelled'
GROUP BY
    c.customer_id,
    c.full_name,
    c.city,
    c.loyalty_tier
HAVING
    COUNT(DISTINCT f.order_id) >= 2
    AND SUM(f.quantity * f.unit_selling_price - IF(f.discount_amount IS NULL, 0, f.discount_amount)) > 500
ORDER BY net_spend DESC;

-- 21. Among customers who placed at least 2 active (non-cancelled) orders and spent over 3,000 after discounts, 
-- which ones had an average per-line discount below 10% of their gross selling value?

USE ecommerce_dw;

WITH customer_lines AS (
    SELECT
        c.customer_id,
        c.full_name,
        c.loyalty_tier,
        f.order_id,
        f.quantity * f.unit_selling_price AS gross_line_value,
        IF(f.discount_amount IS NULL, 0, f.discount_amount) AS discount_val,
        (f.quantity * f.unit_selling_price) - IF(f.discount_amount IS NULL, 0, f.discount_amount) AS net_line_value
    FROM dim_customers c
    JOIN fact_orders f
        ON c.customer_id = f.customer_id
    WHERE f.order_status <> 'Cancelled'
)
SELECT
    customer_id,
    full_name,
    loyalty_tier,
    COUNT(DISTINCT order_id) AS active_orders,
    SUM(net_line_value) AS net_spend,
    (SUM(discount_val) / NULLIF(SUM(gross_line_value), 0)) * 100 AS effective_discount_pct
FROM customer_lines
GROUP BY
    customer_id,
    full_name,
    loyalty_tier
HAVING
    COUNT(DISTINCT order_id) >= 2
    AND SUM(net_line_value) > 300
    AND (SUM(discount_val) / NULLIF(SUM(gross_line_value), 0)) < 0.10
ORDER BY net_spend DESC;

/* =========================================
		   -- product wise KPI
   ========================================= */

USE ecommerce_dw;

WITH gross_kpis AS (
    SELECT
        product_id,
        COUNT(DISTINCT order_id) AS total_orders,
        COUNT(order_item_id) AS total_items,
        SUM(quantity) AS total_units_sold,
        SUM(quantity * unit_selling_price - IF(discount_amount IS NULL, 0, discount_amount)) AS gross_revenue
    FROM fact_orders
    GROUP BY product_id
),
net_kpis AS (
    SELECT
        f.product_id,
        SUM(f.quantity * f.unit_selling_price - IF(f.discount_amount IS NULL, 0, f.discount_amount)) AS net_revenue,
        SUM(
            (f.quantity * f.unit_selling_price - IF(f.discount_amount IS NULL, 0, f.discount_amount))
            - (f.quantity * dp.unit_cost)
        ) AS gross_profit
    FROM fact_orders f
    JOIN dim_products dp
        ON f.product_id = dp.product_id
    WHERE f.order_status NOT IN ('Returned', 'Cancelled')
    GROUP BY f.product_id
),
return_kpis AS (
    SELECT
        product_id,
        COUNT(order_item_id) AS returned_items
    FROM fact_orders
    WHERE order_status = 'Returned'
    GROUP BY product_id
)
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    p.brand,
    p.list_price,
    p.unit_cost,
    g.total_orders,
    g.total_units_sold,
    g.gross_revenue,
    n.net_revenue,
    n.gross_profit,
    (n.gross_profit / NULLIF(n.net_revenue, 0)) * 100 AS gross_margin_pct,
    g.gross_revenue / NULLIF(g.total_units_sold, 0) AS avg_selling_price,
    ((p.list_price - (g.gross_revenue / NULLIF(g.total_units_sold, 0))) / NULLIF(p.list_price, 0)) * 100 AS avg_discount_pct,
    (r.returned_items / NULLIF(g.total_items, 0)) * 100 AS return_rate_pct
FROM dim_products p
LEFT JOIN gross_kpis g
    ON p.product_id = g.product_id
LEFT JOIN net_kpis n
    ON p.product_id = n.product_id
LEFT JOIN return_kpis r
    ON p.product_id = r.product_id
ORDER BY n.net_revenue DESC, p.product_id;
