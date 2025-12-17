-- models/day08_fan_out_fiasco/fct_orders_correct.sql
-- WRONG: Joining directly causes fan-out
-- select o.*, i.* from orders o join items i on o.order_id = i.order_id

-- CORRECT: Aggregate items first, then join
with order_totals as (
    select
        order_id,
        sum(quantity * unit_price) as items_total,
        sum(quantity) as total_items
    from {{ ref('order_items') }}
    group by order_id
)
select
    o.order_id, o.customer_id, o.order_date,
    o.shipping_cost,
    ot.items_total,
    ot.total_items,
    o.shipping_cost + ot.items_total as order_total
from {{ ref('orders_header') }} o
join order_totals ot on o.order_id = ot.order_id
