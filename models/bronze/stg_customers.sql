select
    customer_id,
    customer_code,
    first_name,
    last_name,
    email,
    phone,
    address_line1,
    city,
    country,
    customer_segment,
    is_deleted,
    created_at,
    updated_at
from {{ source('bronze', 'customers') }}
where not is_deleted
