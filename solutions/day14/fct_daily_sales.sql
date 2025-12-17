-- models/day14_the_great_migration/fct_daily_sales.sql
select
    order_date,
    count(distinct order_id) as order_count,
    count(distinct customer_name) as customer_count,
    sum(line_total) as total_revenue
from {{ ref('int_orders_enriched') }}
group by order_date
