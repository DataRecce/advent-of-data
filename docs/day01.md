# Day 1: Schema Chaos 🔥

## Story
Welcome to DataCo! Your payment provider switched API versions overnight. Old records are CSV-style, new ones are JSON. Both land in the same table.

## Mission
**Part 1:** Parse both formats into a clean `stg_orders` model.
**Part 2:** Add `source_format` column ('legacy'/'json_v2'), handle NULLs.

## Expected Output
| order_id | customer_id | amount | order_date | source_format |
|----------|-------------|--------|------------|---------------|
| 1 | alice | 100.00 | 2024-12-01 | legacy |
| 2 | bob | 50.50 | 2024-12-01 | legacy |
| 3 | charlie | 75.00 | 2024-12-02 | json_v2 |

## Hints
<details><summary>Hint 1</summary>Detect JSON with `raw_data LIKE '{%'`</details>
<details><summary>Hint 2</summary>DuckDB: `json_extract_string(data, '$.field')`</details>

## Commands
```bash
dbt seed --select day01
dbt run --select day01
dbt test --select day01
```
