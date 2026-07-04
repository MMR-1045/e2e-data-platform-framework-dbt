-- Business KPI mart: monthly revenue, order volume, and average order value
-- by customer region and segment. Only finalized orders (delivered) count
-- toward revenue -- cancelled/in-flight orders are excluded.
select
    date_trunc('month', f.order_date)::date as order_month,
    c.region,
    c.customer_segment,
    count(distinct f.order_id) as order_count,
    sum(f.total_amount) filter (where f.order_status = 'delivered') as revenue,
    round(
        avg(f.total_amount) filter (where f.order_status = 'delivered'),
        2
    ) as avg_order_value
from {{ ref('fct_orders') }} as f
inner join {{ ref('dim_customers') }} as c
    on c.customer_id = f.customer_id
group by 1, 2, 3
