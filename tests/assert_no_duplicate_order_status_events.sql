-- Fails if silver_order_status_history's dedup logic let a duplicate
-- (order_id, status) pair through. Should always return 0 rows.
select order_id, status, count(*) as event_count
from {{ ref('silver_order_status_history') }}
group by 1, 2
having count(*) > 1
