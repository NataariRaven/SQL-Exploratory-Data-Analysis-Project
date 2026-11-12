/* Group customer into three segments based on their 
spending behaviour:
- VIP: Customers with at least 12 months of history and
spending more than £5,000.
- Regular: Customer with at least 12 months of history but
spending £5,000 or less.
- New: Customers with a lifespan less than 12 months.
And find the total number of customers for each group */

with customer_segmentation as
(select c.customer_key as customer_key,
datediff(month, min(f.order_date), max(f.order_date)) as lifespan,
sum(f.sales_amount) as spending
from gold.[gold.fact_sales] f
left join gold.[gold.dim_customers] c
on c.customer_key = f.customer_key
group by c.customer_key),

customer_behaviour as
(select cs.customer_key,
case when lifespan >= 12 and spending > 5000 then 'VIP'
when lifespan >= 12 and spending <= 5000 then 'Regular'
else 'New' end as segmented
from customer_segmentation cs)

select cb.segmented,
count(cb.customer_key) as customer_count
from customer_behaviour cb
group by cb.segmented
order by count(cb.customer_key) desc;