{{
    config(
        materialized='incremental',
        unique_key='product_id',
        incremental_strategy='delete+insert'
    )
}}

select
    product_id,
    sku,
    product_name,
    category,
    unit_price,
    is_active,
    updated_at
from {{ ref('stg_products') }}

{% if is_incremental() %}
    where updated_at > (select coalesce(max(updated_at), '1900-01-01') from {{ this }})
{% endif %}
