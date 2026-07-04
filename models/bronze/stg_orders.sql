select
    order_id,
    order_number,
    customer_id,
    employee_id,
    order_status,
    order_date,
    total_amount,
    created_at,
    updated_at
from {{ source('bronze', 'orders') }}
