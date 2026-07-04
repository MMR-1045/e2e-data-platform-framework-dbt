select
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    o.customer_id,
    o.order_date,
    oi.quantity,
    oi.unit_price,
    oi.line_total
from {{ ref('silver_order_items') }} as oi
inner join {{ ref('silver_orders') }} as o
    on o.order_id = oi.order_id
