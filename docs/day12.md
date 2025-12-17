# Day 12: Metrics Mayhem 📊

## Story
Three dashboards show three different "Revenue" numbers. Time for a single source of truth.

## Mission
**Part 1:** Create a semantic model defining revenue metrics.
**Part 2:** Build consistent metrics: `total_revenue`, `avg_order_value`, `orders_count`.
**Part 3:** Add time-grain flexibility (daily, weekly, monthly).

## Commands
```bash
dbt seed --select day12
dbt run --select day12
```
