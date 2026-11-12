-- Change Over Time
SELECT DATETRUNC(month, order_date) AS OrderMonth,
SUM(sales_amount) AS TotalSales,
COUNT(DISTINCT customer_key) AS CustomerCount,
SUM(Quantity) AS Quantity
FROM gold.[gold.fact_sales]
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month, order_date)
ORDER BY DATETRUNC(month, order_date);