-- models/day03_late_arrivals/daily_revenue.sql
select
    order_date,
    sum(amount) as total_revenue,
    count(*) as order_count
from {{ ref('orders_with_latency') }}
group by order_date
