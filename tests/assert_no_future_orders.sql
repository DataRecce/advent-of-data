-- Fails if order_date is in the future
select order_id, order_date
from {{ ref('raw_orders_testing') }}
where order_date > current_date
