-- models/day03_late_arrivals/late_arriving_orders.sql
select
    order_id, order_date, received_at,
    date_diff('day', order_date, received_at::date) as days_late
from {{ ref('orders_with_latency') }}
where received_at::date > order_date + interval '1 day'
