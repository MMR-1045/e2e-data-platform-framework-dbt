select
    product_id,
    sku,
    product_name,
    category,
    unit_price,
    is_active,
    is_deleted,
    created_at,
    updated_at
from {{ source('bronze', 'products') }}
where not is_deleted
