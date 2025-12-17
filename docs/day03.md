# Day 3: Late Arrivals 📦

## Story
Daily revenue keeps changing. Mobile orders arrive hours or days late.

## Mission
**Part 1:** Create `daily_revenue` by `order_date`.
**Part 2:** Create `late_arriving_orders` (received >24h after order).

## Hints
<details><summary>Hint 1</summary>`date_diff('day', order_date, received_at::date)`</details>

## Commands
```bash
dbt seed --select day03
dbt run --select day03
```
