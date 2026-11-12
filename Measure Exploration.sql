-- Find the Total Sales
-- Find how many items are sold
-- Find the average selling price
-- Find the Total Number Of Orders
-- Find the total number of products
-- Find the total number of customers
-- Find the total number of customers that have placed an order

SELECT SUM(sales_amount) AS total_sales,
SUM(quantity) AS sold_items_amount,
AVG(price) AS avg_price,
COUNT(*) AS total_number_orders,
COUNT(DISTINCT order_number) AS distinct_orders
FROM gold.[gold.fact_sales];

SELECT COUNT(*) AS total_number_products,
COUNT(DISTINCT product_id) AS distinct_products
FROM gold.[gold.dim_products];

SELECT COUNT(DISTINCT customer_key) AS total_number_customers
FROM gold.[gold.dim_customers];

SELECT COUNT(DISTINCT customer_key) AS total_ordered_customers
FROM gold.[gold.fact_sales];

-- Generate a report that shows all key metrics
-- of the business

SELECT 'Total Sales' as measure_name, SUM(sales_amount) as measure_value FROM gold.[gold.fact_sales]
UNION ALL
SELECT 'Quantity Sold' as measure_name, SUM(quantity) as measure_value FROM gold.[gold.fact_sales]
UNION ALL
SELECT 'Average Price' as measure_name, AVG(price) as measure_value FROM gold.[gold.fact_sales]
UNION ALL
SELECT 'Total Orders' as measure_name, COUNT(DISTINCT order_number) as measure_value FROM gold.[gold.fact_sales]
UNION ALL
SELECT 'Total Number Of Products' as measure_name, COUNT(DISTINCT product_id) as measure_value FROM gold.[gold.dim_products]
UNION ALL
SELECT 'Total Number Of Customers' as measure_name, COUNT(DISTINCT customer_key) as measure_value FROM gold.[gold.dim_customers]
UNION ALL
SELECT 'Total Customers Ordered' as measure_name, COUNT(DISTINCT customer_key) as measure_value FROM gold.[gold.fact_sales]
