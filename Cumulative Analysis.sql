/* Calculate the total sales per year and running 
total of sales over time */
with running_totals AS
(
SELECT DATETRUNC(YEAR, order_date) AS order_date,
SUM(sales_amount) AS Total_Sales,
AVG(price) AS Average_Price
FROM gold.[gold.fact_sales]
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR, order_date))

SELECT rt.order_date,
rt.Total_Sales,
SUM(rt.Total_Sales) OVER(ORDER BY rt.order_date) AS running_total_sales_yearly,
AVG(rt.Average_Price) OVER(ORDER BY rt.order_date) AS yearly_moving_avg_price
FROM running_totals rt;
