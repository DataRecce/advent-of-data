-- models/day13_refactoring_rage/dim_users.sql
-- Backward-compatible refactor: customer_id -> user_id
select
    customer_id as user_id,           -- New canonical name
    customer_id,                       -- Keep old name for compatibility (deprecated)
    customer_name as user_name,
    email,
    created_at
from {{ ref('legacy_customers') }}
