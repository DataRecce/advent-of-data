# Day 5: SCD Surprise 🏠

## Story
Customer LTV by region is wrong. Alice moved from NYC to LA mid-month, history lost.

## Mission
Implement SCD Type 2 to track customer history with `valid_from`, `valid_to`, `is_current`.

## Commands
```bash
dbt seed --select day05
dbt run --select day05
```
