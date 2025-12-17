# Day 4: NULL Nightmare 👻

## Story
Board deck numbers don't match. NULLs handled differently across reports.

## Mission
**Part 1:** Create `cleaned_orders` with rules:
- NULL amount → 0.00
- NULL customer_id → 'GUEST'
- NULL order_date → exclude
- NULL status → 'unknown'

**Part 2:** Create `null_audit` showing NULL counts per column.

## Commands
```bash
dbt seed --select day04
dbt run --select day04
```
