/* Analyse the yearly performance of products by
comparing each product's sales to both its average sales
performance and the previous year's sales */

--Year Over Year Analysis

SELECT order_year,
productName,
current_sales,
AVG(current_sales) OVER(PARTITION BY productName) AS Average_sales,
LAG(current_sales) OVER(PARTITION BY productName ORDER BY order_year) Previous_year_sales,
current_sales - AVG(current_sales) OVER(PARTITION BY productName) AS Avg_DIFF,
CASE WHEN current_sales - AVG(current_sales) OVER(PARTITION BY productName) > 0 THEN 'Above Average'
WHEN current_sales - AVG(current_sales) OVER(PARTITION BY productName) < 0 THEN 'Below Average'
ELSE 'Average' END as Avg_indicator,
current_sales - LAG(current_sales) OVER(PARTITION BY productName ORDER BY order_year) AS Previous_diff,
CASE WHEN current_sales - LAG(current_sales) OVER(PARTITION BY productName ORDER BY order_year) > 0
THEN 'Improvement'
WHEN current_sales - LAG(current_sales) OVER(PARTITION BY productName ORDER BY order_year) < 0
THEN 'Decline'
ELSE 'No Change' END AS yearly_Indicator
FROM
(SELECT DATETRUNC(YEAR, f.order_date) AS order_year,
p.product_name AS productName,
SUM(f.sales_amount) AS current_sales
FROM gold.[gold.fact_sales] f
LEFT JOIN gold.[gold.dim_products] p
ON p.product_key = f.product_key
WHERE DATETRUNC(YEAR, f.order_date) IS NOT NULL
GROUP BY DATETRUNC(YEAR, f.order_date),p.product_name)t