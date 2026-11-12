/*
Customer Report

Purpose:
- This report consolidates key customer metrics and behaviours

Highlights:
1. Gathers essential fields such as names, ages, and
transaction details.
2. Segments customers into categories (VIP, Regular, New)
and age groups.
3. Aggregates customer-level metrics:
- total orders
- total sales
- total quantity purchased
- total products
- lifespan (in months)
4. Calculates valuable KPIs:
- recency (months since last order)
- average order value
- average monthly spend
*/
create view gold.report_customers as

/* Base Query: Retrieves core columns from tables */
with base_query as
(select f.order_number,
f.product_key,
f.order_date,
f.sales_amount,
f.quantity,
c.customer_key,
c.customer_number,
concat(c.first_name, +' '+ c.last_name) as customer_name,
datediff(year, c.birthdate, getdate()) as age
from gold.[gold.fact_sales] f
left join gold.[gold.dim_customers] c
on f.customer_key = c.customer_key
where f.order_date is not null),

/* Customer Aggregations: Summarises key metrics at the 
customer level */

aggregation_metrics as(
select bq.customer_key,
bq.customer_number,
bq.customer_name,
bq.age,
count(distinct bq.order_number) as total_orders,
sum(bq.sales_amount) as total_sales,
sum(bq.quantity) as total_quantity,
count(distinct bq.product_key) as total_products,
max(order_date) as last_order_date,
datediff(month, min(bq.order_date), max(bq.order_date)) as lifespan
from base_query bq
group by bq.customer_key, bq.customer_number,
bq.customer_name, bq.age)

select am.customer_key,
am.customer_number,
am.customer_name,
am.age,
case when am.age < 20 then 'Under 20'
when am.age between 20 and 29 then '20-29'
when am.age between 30 and 39 then '30-39'
when am.age between 40 and 49 then '40-49'
else '50 and Above' end as age_group,
case when am.lifespan >=12 and am.total_sales > 5000 then
'VIP'
when am.lifespan >= 12 and am.total_sales <= 5000 then
'Regular'
else 'New' end as customer_group,
am.last_order_date,
-- KPIs: recency, avg order value, avg monthly spend
datediff(month, am.last_order_date, getdate()) as recency,
case when am.total_orders = 0 then 0 else
am.total_sales/am.total_orders end as average_order_value,
case when am.lifespan = 0 then 0
else
round(am.total_sales/cast(am.lifespan as float), 2) end as average_monthly_spend,
--
am.total_orders,
am.total_sales,
am.total_quantity,
am.total_products,
am.lifespan
from aggregation_metrics am;