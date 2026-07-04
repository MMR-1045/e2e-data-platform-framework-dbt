{% snapshot snap_employees %}

{{
    config(
        target_schema='snapshots',
        unique_key='employee_id',
        strategy='timestamp',
        updated_at='updated_at',
    )
}}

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
    updated_at
from {{ ref('stg_employees') }}

{% endsnapshot %}
