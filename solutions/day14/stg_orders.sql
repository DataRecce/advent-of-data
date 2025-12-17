-- models/day14_the_great_migration/stg_orders.sql
select
    id as order_id,
    cust as customer_name,
    prod as product_name,
    qty as quantity,
    price as unit_price,
    dt as order_date,
    case stat
        when 'C' then 'completed'
        when 'P' then 'pending'
        when 'X' then 'cancelled'
        else 'unknown'
    end as status
from {{ ref('legacy_raw_data') }}
