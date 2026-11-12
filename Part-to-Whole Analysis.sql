-- Which categories contribute the most to overall sales
with categories as
(SELECT p.category as category,
SUM(f.sales_amount) AS total_sales
FROM gold.[gold.fact_sales] f
LEFT JOIN gold.[gold.dim_products] p
ON f.product_key = p.product_key
GROUP BY p.category), 

overall_sales as
(SELECT c.category,
c.total_sales,
SUM(total_sales) OVER() AS overall_sales
FROM categories c)

SELECT os.category,
CONCAT(ROUND((CAST(os.total_sales AS FLOAT)/os.overall_sales) * 100, 2) , '%')
AS Sales_percentage
FROM overall_sales os
ORDER BY os.total_sales desc;
