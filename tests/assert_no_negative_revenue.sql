-- Fails if any order has negative amount (excluding refunds)
select order_id, amount
from {{ ref('raw_orders_testing') }}
where amount < 0 and status != 'refunded'
