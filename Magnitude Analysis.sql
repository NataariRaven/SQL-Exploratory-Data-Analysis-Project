-- Find total customers by country
-- Find total customers by gender
-- Find total products by category
-- Average Costs by Category
-- Total Revenue by Category
-- Total Revenue by Customer
-- Quantity of Sold Items by Country

SELECT country, COUNT(customer_key) as customer_count FROM gold.[gold.dim_customers] GROUP BY country;

SELECT gender, COUNT(customer_key) as gender_count FROM gold.[gold.dim_customers] GROUP BY gender;

SELECT category, COUNT(DISTINCT product_name) as product_count FROM gold.[gold.dim_products] GROUP BY category;

SELECT category, AVG(cost) AS average_cost FROM gold.[gold.dim_products] GROUP BY category
ORDER BY AVG(cost) DESC; 

SELECT category, SUM(sales_amount) as total_revenue FROM gold.[gold.fact_sales] g
LEFT JOIN gold.[gold.dim_products] p
ON g.product_key = p.product_key
GROUP BY category
ORDER BY SUM(sales_amount) DESC;

SELECT CONCAT(c.first_name, +' '+ c.last_name) as customers, SUM(sales_amount) as total_revenue FROM gold.[gold.fact_sales] g
LEFT JOIN gold.[gold.dim_customers] c
ON g.customer_key = c.customer_key
GROUP BY CONCAT(c.first_name, +' '+ c.last_name)
ORDER BY SUM(sales_amount) DESC;

SELECT country, SUM(quantity) as quantity_sold FROM gold.[gold.fact_sales] g
LEFT JOIN gold.[gold.dim_customers] c
ON g.customer_key = c.customer_key
GROUP BY country 
ORDER BY SUM(quantity) DESC;
