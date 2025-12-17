# Day 6: Testing Triumph ✅

## Story
Every bug this week could have been caught with tests. Time to build a safety net.

## Mission
Add tests for:
- Uniqueness, NOT NULL, foreign keys
- No negative revenue
- No future dates
- Valid status values

## Commands
```bash
dbt seed --select day06
dbt run --select day06
dbt test --select day06  # Some SHOULD fail!
```
