-- models/day10_source_freshness/freshness_monitor.sql
select
    'source_orders' as source_name,
    max(loaded_at) as last_loaded,
    current_timestamp as checked_at,
    datediff('hour', max(loaded_at), current_timestamp) as hours_since_load
from {{ ref('source_orders') }}
