CREATE TABLE superstore_sales (
    row_id INTEGER,
    order_id TEXT,
    order_date DATE,
    ship_date DATE,
    ship_mode TEXT,
    customer_id TEXT,
    customer_name TEXT,
    segment TEXT,
    country TEXT,
    city TEXT,
    state TEXT,
    postal_code TEXT,
    region TEXT,
    product_id TEXT,
    category TEXT,
    sub_category TEXT,
    product_name TEXT,
    sales NUMERIC,
    quantity INTEGER,
    discount NUMERIC,
    profit NUMERIC
);

SELECT *
FROM superstore_sales
LIMIT 10;
SELECT COUNT(*)
FROM superstore_sales;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'superstore_sales';

SELECT ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales;

-- Total Profit --
SELECT ROUND(SUM(profit), 2) AS total_profit
FROM superstore_sales;

-- Total Order --
SELECT COUNT(DISTINCT order_id) AS total_order
FROM superstore_sales;


-- Total Customers --
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM superstore_sales;


-- Average Order Value --
SELECT 
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS average_order_value
FROM superstore_sales;


-- Region Performance --

SELECT
	region,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(quantity), 2) AS total_quantity,
	SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY region
ORDER BY total_sales DESC;

-- Customer Segment Performance --
SELECT
	segment,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	COUNT(DISTINCT customer_id) AS total_customer
FROM superstore_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- Best Category by Sales --
SELECT
	category,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;

-- Best sub-Category by Sales --
SELECT
	sub_category,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY sub_category
ORDER BY total_sales DESC;

-- Top 10 Products by Sales --
SELECT
	product_name,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Least Profitable Sub-Categories --
SELECT
	sub_category,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY sub_category
ORDER BY total_sales ASC;

-- Most Profitable Sub-categories --
SELECT
	sub_category,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY sub_category
ORDER BY total_profit DESC;

-- Discount Impact on Profit --
SELECT
	discount,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY discount
ORDER BY discount;

-- Profit by Region --
SELECT
	region,
	ROUND(SUM(sales), 2) AS total_sales,
	ROUND(SUM(profit), 2) AS total_profit,
	COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY region
ORDER BY total_profit DESC;

-- Monthly Sales and Profit Trend --
SELECT 
    TO_CHAR(order_date, 'YYYY-MM') AS order_month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY order_month
ORDER BY order_month;

-- Top 10 States by Sales --
SELECT 
    state,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 States by Profit --
SELECT 
    state,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;

-- Bottom 10 States by Profit
SELECT 
    state,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY state
ORDER BY total_profit ASC
LIMIT 10;

-- Top 10 Customers by Sales --
SELECT 
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 Customers by Profit --
SELECT 
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

-- Customers with Lowest Profit --
SELECT 
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY customer_name
ORDER BY total_profit ASC
LIMIT 10;

-- =====================================================
-- SCREENSHOT QUERIES FOR GITHUB
-- Superstore Sales Analysis Using SQL
-- =====================================================


-- 01 KPI Summary
SELECT 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS average_order_value
FROM superstore_sales;


-- 02 Category Performance
SELECT 
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore_sales
GROUP BY category
ORDER BY total_sales DESC;


-- 03 Discount Impact on Profit
SELECT 
    discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore_sales
GROUP BY discount
ORDER BY discount;


-- 04 State Profit Analysis
-- Shows top profit states and lowest profit states in one table
(
    SELECT 
        'Top Profit State' AS state_type,
        state,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        COUNT(DISTINCT order_id) AS total_orders
    FROM superstore_sales
    GROUP BY state
    ORDER BY total_profit DESC
    LIMIT 5
)

UNION ALL

(
    SELECT 
        'Lowest Profit State' AS state_type,
        state,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        COUNT(DISTINCT order_id) AS total_orders
    FROM superstore_sales
    GROUP BY state
    ORDER BY total_profit ASC
    LIMIT 5
);


-- 05 Customer Profit Analysis
-- Compares highest-sales customer with lowest-profit customer
(
    SELECT 
        'Top Customer by Sales' AS customer_type,
        customer_name,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        COUNT(DISTINCT order_id) AS total_orders
    FROM superstore_sales
    GROUP BY customer_name
    ORDER BY total_sales DESC
    LIMIT 1
)

UNION ALL

(
    SELECT 
        'Lowest Profit Customer' AS customer_type,
        customer_name,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        COUNT(DISTINCT order_id) AS total_orders
    FROM superstore_sales
    GROUP BY customer_name
    ORDER BY total_profit ASC
    LIMIT 1
);


-- 06 Monthly Sales and Profit Trend
SELECT 
    TO_CHAR(order_date, 'YYYY-MM') AS order_month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_sales
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY order_month;