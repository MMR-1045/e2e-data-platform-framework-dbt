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
    c.customer_segment,
    coalesce(r.region, 'Unknown') as region
from {{ ref('silver_customers') }} as c
left join {{ ref('seed_country_region_map') }} as r
    on c.country = r.country
