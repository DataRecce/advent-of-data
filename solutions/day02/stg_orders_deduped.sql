-- models/day02_duplicate_detective/stg_orders_deduped.sql
with ranked as (
    select *, row_number() over (partition by order_id order by received_at) as rn
    from {{ ref('raw_orders_dupes') }}
)
select order_id, customer_id, amount, order_date, received_at
from ranked where rn = 1
