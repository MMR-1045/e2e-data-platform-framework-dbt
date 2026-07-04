{{
    config(
        materialized='incremental',
        unique_key='order_id',
        incremental_strategy='delete+insert'
    )
}}

select
    order_id,
    order_number,
    customer_id,
    employee_id,
    order_status,
    order_date,
    total_amount,
    updated_at,
    order_status in ('delivered', 'cancelled') as is_finalized
from {{ ref('stg_orders') }}

{% if is_incremental() %}
    where updated_at > (select coalesce(max(updated_at), '1900-01-01') from {{ this }})
{% endif %}
