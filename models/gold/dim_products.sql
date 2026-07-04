select
    product_id,
    sku,
    product_name,
    category,
    unit_price as current_unit_price,
    is_active
from {{ ref('silver_products') }}
