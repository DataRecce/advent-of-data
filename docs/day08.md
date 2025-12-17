# Day 8: Fan-out Fiasco 💥

## Story
Your report shows 10x expected revenue. A JOIN exploded row count!

## Mission
**Part 1:** Identify the fan-out issue in order-to-items join.
**Part 2:** Fix with proper grain alignment.
**Part 3:** Add row count validation.

## Concepts
- Table grain (one row per what?)
- Many-to-many joins
- Pre-aggregation before joining

## Commands
```bash
dbt seed --select day08
dbt run --select day08
```
