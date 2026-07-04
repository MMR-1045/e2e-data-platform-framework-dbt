-- Point-in-time join to dim_employees (SCD Type 2): attributes the order to
-- whichever department/job_title the sales rep held ON the order date, not
-- necessarily their current one -- the reason the SCD2 history exists.
with order_item_counts as (
    select
        order_id,
        count(*) as item_count
    from {{ ref('silver_order_items') }}
    group by 1
)

select
    o.order_id,
    o.order_number,
    o.customer_id,
    o.employee_id,
    e.department_id as employee_department_id,
    o.order_status,
    o.is_finalized,
    o.order_date,
    o.total_amount,
    coalesce(i.item_count, 0) as item_count
from {{ ref('silver_orders') }} as o
left join {{ ref('dim_employees') }} as e
    on
        o.employee_id = e.employee_id
        and o.order_date >= e.dbt_valid_from
        and (o.order_date < e.dbt_valid_to or e.dbt_valid_to is null)
left join order_item_counts as i
    on i.order_id = o.order_id
