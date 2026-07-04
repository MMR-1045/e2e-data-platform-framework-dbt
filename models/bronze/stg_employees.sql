select
    employee_id,
    employee_code,
    first_name,
    last_name,
    email,
    department_id,
    job_title,
    salary,
    hire_date,
    termination_date,
    is_deleted,
    created_at,
    updated_at
from {{ source('bronze', 'employees') }}
where not is_deleted
