# Day 7: Incremental Intro ⚡

## Story
Pipeline takes 4 hours. Can't keep doing full refreshes at this scale.

## Mission
Convert `fct_orders` to incremental:
- Process only new records since last run
- Use 3-day lookback for late arrivals
- Handle initial load gracefully

## Commands
```bash
dbt seed --select day07
dbt run --select day07
dbt run --select day07  # Second run = incremental
dbt run --select day07 --full-refresh
```
