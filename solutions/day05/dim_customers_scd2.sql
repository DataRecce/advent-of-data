-- models/day05_scd_surprise/dim_customers_scd2.sql
with history as (
    select *,
        lead(effective_date) over (partition by customer_id order by effective_date) as next_effective
    from {{ ref('customers_history') }}
)
select
    customer_id, name, city, tier,
    effective_date as valid_from,
    dateadd('day', -1, next_effective) as valid_to,
    next_effective is null as is_current
from history
