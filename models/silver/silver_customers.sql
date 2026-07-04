{{
    config(
        materialized='incremental',
        unique_key='customer_id',
        incremental_strategy='delete+insert'
    )
}}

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
    updated_at
from {{ ref('stg_customers') }}

{% if is_incremental() %}
    where updated_at > (select coalesce(max(updated_at), '1900-01-01') from {{ this }})
{% endif %}
