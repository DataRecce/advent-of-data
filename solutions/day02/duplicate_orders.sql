-- models/day02_duplicate_detective/duplicate_orders.sql
select
    order_id,
    count(*) as duplicate_count,
    min(received_at) as first_received,
    max(received_at) as last_received
from {{ ref('raw_orders_dupes') }}
group by order_id
having count(*) > 1
