# Day 2: Duplicate Detective 🔍

## Story
Revenue is 40% higher than expected. The payment webhook retry logic created duplicate orders.

## Mission
**Part 1:** Deduplicate orders, keeping the first `received_at` per `order_id`.
**Part 2:** Create `duplicate_orders` model tracking removed dupes.

## Expected Output
`stg_orders_deduped`: 4 unique orders
`duplicate_orders`: Orders 1 and 3 had duplicates

## Hints
<details><summary>Hint 1</summary>`ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY received_at)`</details>

## Commands
```bash
dbt seed --select day02
dbt run --select day02
dbt test --select day02
```
