# Day 10: Source Freshness 🕐

## Story
The dashboard shows yesterday's data but nobody noticed for 3 days.

## Mission
**Part 1:** Add source freshness tests.
**Part 2:** Create `freshness_monitor` model.
**Part 3:** Set up warn/error thresholds.

## Commands
```bash
dbt source freshness
dbt run --select day10
```
