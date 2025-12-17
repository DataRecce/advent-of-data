# Day 9: Timezone Terror 🌍

## Story
Events from NYC, London, and Tokyo. Daily report is wrong because timezones.

## Mission
**Part 1:** Convert all timestamps to UTC.
**Part 2:** Create `daily_events_utc` with correct date attribution.
**Part 3:** Support "daily report in user's local timezone".

## Commands
```bash
dbt seed --select day09
dbt run --select day09
```
