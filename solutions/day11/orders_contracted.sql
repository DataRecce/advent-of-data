-- models/day11_data_contracts/orders_contracted.sql
{{
    config(
        materialized='table',
        contract={'enforced': true}
    )
}}
select
    order_id::integer as order_id,
    customer_id::varchar as customer_id,
    amount::decimal(10,2) as amount,
    order_date::date as order_date,
    status::varchar as status
from {{ ref('contracted_orders') }}
