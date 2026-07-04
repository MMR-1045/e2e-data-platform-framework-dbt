select
    history_id,
    order_id,
    status,
    changed_at,
    changed_by
from {{ source('bronze', 'order_status_history') }}
