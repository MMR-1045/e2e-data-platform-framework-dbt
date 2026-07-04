-- SCD Type 2 dimension, sourced from the snapshot (not silver_employees --
-- there is no such model; snapshots are the only place employee history is
-- tracked). One row per (employee_id, valid-time range).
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
    dbt_valid_from,
    dbt_valid_to,
    dbt_valid_to is null as is_current
from {{ ref('snap_employees') }}
