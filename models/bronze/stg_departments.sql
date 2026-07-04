select
    department_id,
    department_code,
    department_name,
    cost_center,
    created_at,
    updated_at
from {{ source('bronze', 'departments') }}
