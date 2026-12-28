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
else 'New' end as segmented,
cs.spending
from customer_segmentation cs),

percentages as
(select cb.segmented,
count(cb.customer_key) as customer_count,
sum(cb.spending) as revenue
from customer_behaviour cb
group by cb.segmented),

revenue_next as
(select p.segmented,
p.customer_count,
p.revenue,
round(cast(p.customer_count as float)/sum(p.customer_count) over() * 100, 2) as customer_percentage
from percentages p)

select rn.segmented,
rn.customer_count,
rn.revenue,
rn.customer_percentage,
round(cast(rn.revenue as float)/sum(rn.revenue) over() * 100, 2) as revenue_percentage
from revenue_next rn
