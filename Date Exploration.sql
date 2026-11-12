-- Find the date of the first and last order
-- How many years of sales are available
SELECT MIN(order_date) AS first_order,
MAX(order_date) AS last_order,
DATEDIFF(YEAR, MIN(order_date), MAX(order_date)) AS SalesYears
FROM gold.[gold.fact_sales];

-- Find the youngest and the oldest customer
SELECT MIN(birthdate) AS oldest_customer,
DATEDIFF(YEAR, MIN(birthdate), GETDATE()) AS oldest_customer_age,
DATEDIFF(YEAR, MAX(birthdate), GETDATE()) AS youngest_customer_age,
MAX(birthdate) AS youngest_customer
FROM gold.[gold.dim_customers];