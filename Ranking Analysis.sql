-- Which 5 products generate the highest revenue
with top5_products as(
SELECT g.product_name,
SUM(f.sales_amount) as total_revenue,
RANK() OVER(ORDER BY SUM(f.sales_amount) DESC) AS product_rank
FROM gold.[gold.fact_sales] f
LEFT JOIN gold.[gold.dim_products] g
ON f.product_key = g.product_key
GROUP BY g.product_name)

SELECT *
FROM top5_products tp
WHERE tp.product_rank <= 5;

-- Top 5 Worst Performing Products in terms of sales
with bottom5_products as(
SELECT g.product_name,
SUM(f.sales_amount) as total_revenue,
RANK() OVER(ORDER BY SUM(f.sales_amount)) AS product_rank
FROM gold.[gold.fact_sales] f
LEFT JOIN gold.[gold.dim_products] g
ON f.product_key = g.product_key
GROUP BY g.product_name)

SELECT *
FROM bottom5_products bp
WHERE bp.product_rank <= 5;

-- Find the top 10 customers who have generated the highest revenue
-- and 3 customers with the fewest orders placed
SELECT * FROM
(SELECT CONCAT(c.first_name,+ ' ' + c.last_name) as full_name,
SUM(f.sales_amount) as total_revenue,
RANK() OVER(ORDER BY SUM(f.sales_amount) DESC) as customer_rank
FROM gold.[gold.fact_sales] f
LEFT JOIN gold.[gold.dim_customers] c
ON c.customer_key = f.customer_key
GROUP BY CONCAT(c.first_name,+ ' ' + c.last_name)) t
WHERE customer_rank <= 10;

SELECT TOP 3
CONCAT(c.first_name,+ ' ' + c.last_name) as full_name,
COUNT(DISTINCT f.order_number) AS total_orders
FROM gold.[gold.fact_sales] f
LEFT JOIN gold.[gold.dim_customers] c
ON f.customer_key = c.customer_key
GROUP BY CONCAT(c.first_name,+ ' ' + c.last_name)
ORDER BY COUNT(DISTINCT f.order_number); 



