select
    c.customer_id,
    c.customer_code,
    c.first_name,
    c.last_name,
    c.email,
    c.phone,
    c.address_line1,
    c.city,
    c.country,
    coalesce(r.region, 'Unknown') as region,
    c.customer_segment
from {{ ref('silver_customers') }} c
left join {{ ref('seed_country_region_map') }} r
    on c.country = r.country
