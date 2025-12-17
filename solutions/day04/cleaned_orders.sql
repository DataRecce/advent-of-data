-- models/day04_null_nightmare/cleaned_orders.sql
select
    order_id,
    coalesce(customer_id, 'GUEST') as customer_id,
    coalesce(amount, 0.00) as amount,
    order_date,
    coalesce(status, 'unknown') as status
from {{ ref('orders_with_nulls') }}
where order_date is not null
