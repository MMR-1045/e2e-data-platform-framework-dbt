-- Fails if an order's header total_amount doesn't match the sum of its line
-- items in fct_order_items. Should always return 0 rows.
select
    o.order_id,
    o.total_amount as header_total,
    sum(i.line_total) as computed_total
from {{ ref('fct_orders') }} o
join {{ ref('fct_order_items') }} i on i.order_id = o.order_id
group by 1, 2
having o.total_amount <> sum(i.line_total)
