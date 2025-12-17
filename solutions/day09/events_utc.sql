-- models/day09_timezone_terror/events_utc.sql
select
    event_id, user_id, event_type,
    event_timestamp as local_timestamp,
    user_timezone,
    timezone(user_timezone, event_timestamp::timestamp) as event_timestamp_utc,
    (timezone(user_timezone, event_timestamp::timestamp))::date as event_date_utc
from {{ ref('events_multi_tz') }}
