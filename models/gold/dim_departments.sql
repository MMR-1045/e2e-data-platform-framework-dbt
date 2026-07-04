select
    department_id,
    department_code,
    department_name,
    cost_center
from {{ ref('silver_departments') }}
