/* Product Report

Purpose:
- This report consolidates key product metrics and behaviours.

Highlights:
1. Gathers essential fields such as product name, category,
subcategory, and cost.
2. Segments products by revenue to identify High-Performers,
Mid-Range, or Low-Performers.
3. Aggregates product-level metrics:
- total orders
- total sales
- total quantity sold
- total customers (unique)
- lifespan (in months)
4. Calculate valuable KPIs:
- recency (months since last sale)
- average order revenue (AOR)
- average monthly revenue

*/

create view gold.report_products as

/* Base Query: Retrieves core columns from tables */

with base_query as(
select f.product_key,
f.order_number,
f.sales_amount,
f.order_date,
f.quantity,
f.customer_key,
p.product_name,
p.category,
p.subcategory,
p.cost
from gold.[gold.fact_sales] f
left join gold.[gold.dim_products] p
on f.product_key = p.product_key),

/* Product Aggregations: Summarise key metrics at
a product level */

product_aggregations as(
select bq.product_key,
bq.product_name,
bq.category,
bq.subcategory,
sum(bq.sales_amount) as revenue,
count(distinct bq.order_number) as total_orders,
sum(bq.quantity) as quantity_sold,
count(distinct bq.customer_key) as total_customers,
max(bq.order_date) as last_sale,
datediff(month, min(bq.order_date), max(bq.order_date))
as lifespan
from base_query bq
group by bq.product_key, bq.product_name,
bq.category, bq.subcategory)

select pa.product_key,
pa.product_name,
pa.category,
pa.subcategory,
case when pa.revenue > 225000 then 'High-Performer'
when pa.revenue > 150000 and pa.revenue <= 225000 then 'Mid-Range'
else 'Low-Performer' end as product_segments,
-- KPIs: recency, average order revenue, average monthly revenue
datediff(month, pa.last_sale, getdate()) as recency,
case when pa.total_orders = 0 then 0 else
round(pa.revenue/pa.total_orders, 2) end as avg_order_revenue,
case when pa.lifespan = 0 then pa.revenue else
round(pa.revenue/cast(pa.lifespan as float),2) end as avg_monthly_revenue,
--
pa.revenue,
pa.total_orders,
pa.quantity_sold,
pa.total_customers,
pa.last_sale,
pa.lifespan
from product_aggregations pa;
