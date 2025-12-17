-- models/day14_the_great_migration/int_orders_enriched.sql
select
    order_id,
    customer_name,
    product_name,
    quantity,
    unit_price,
    quantity * unit_price as line_total,
    order_date,
    status
from {{ ref('stg_orders') }}
where status != 'cancelled'
