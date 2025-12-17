-- models/day01_schema_chaos/stg_orders.sql
with raw as (
    select raw_data from {{ ref('raw_orders') }}
),
legacy as (
    select
        split_part(raw_data, ',', 1)::int as order_id,
        split_part(raw_data, ',', 2) as customer_id,
        coalesce(nullif(split_part(raw_data, ',', 3), '')::decimal(10,2), 0) as amount,
        split_part(raw_data, ',', 4)::date as order_date,
        'legacy' as source_format
    from raw where raw_data not like '{%'
),
json_records as (
    select
        json_extract_string(raw_data, '$.order_id')::int as order_id,
        json_extract_string(raw_data, '$.customer_id') as customer_id,
        coalesce(json_extract(raw_data, '$.amount')::decimal(10,2), 0) as amount,
        json_extract_string(raw_data, '$.timestamp')::date as order_date,
        'json_v2' as source_format
    from raw where raw_data like '{%'
)
select * from legacy union all select * from json_records
