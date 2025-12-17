-- models/day12_metrics_mayhem/metrics_revenue.sql
-- Central metrics definition
select
    sale_date,
    count(distinct sale_id) as orders_count,
    sum(quantity * unit_price) as total_revenue,
    sum(quantity * unit_price) / count(distinct sale_id) as avg_order_value,
    count(distinct customer_id) as unique_customers
from {{ ref('fct_sales') }}
group by sale_date
