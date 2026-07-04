{{
    config(
        materialized='incremental',
        unique_key='order_item_id',
        incremental_strategy='append'
    )
}}

-- Append-only: line items are written once and never updated, so a plain
-- append on order_item_id (no delete+insert/merge) is sufficient and cheaper.
select
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    line_total,
    created_at
from {{ ref('stg_order_items') }}

{% if is_incremental() %}
    where created_at > (select coalesce(max(created_at), '1900-01-01') from {{ this }})
{% endif %}
