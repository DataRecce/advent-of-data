-- models/day07_incremental_intro/fct_orders.sql
{{
    config(
        materialized='incremental',
        unique_key='order_id'
    )
}}
select
    order_id, customer_id, amount, order_date, received_at,
    current_timestamp as processed_at
from {{ ref('raw_orders_large') }}
{% if is_incremental() %}
where received_at > (select dateadd('day', -3, max(received_at)) from {{ this }})
{% endif %}
