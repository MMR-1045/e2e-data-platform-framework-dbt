{{
    config(materialized='table')
}}

-- Deduplication target: the append-only status event log occasionally
-- receives a retry-duplicate (the same order_id + status logged twice a few
-- seconds apart). Keep only the first (earliest) event per (order_id,
-- status). Materialized as a full table rather than incremental because
-- dedup correctness needs visibility across the whole history, not just new
-- rows -- the volume here doesn't warrant the added complexity of an
-- incremental dedup strategy.
with ranked as (
    select
        history_id,
        order_id,
        status,
        changed_at,
        changed_by,
        row_number() over (
            partition by order_id, status
            order by changed_at asc
        ) as event_rank
    from {{ ref('stg_order_status_history') }}
)

select
    history_id,
    order_id,
    status,
    changed_at,
    changed_by
from ranked
where event_rank = 1
