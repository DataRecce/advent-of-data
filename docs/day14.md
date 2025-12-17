# Day 14: The Great Migration 🚀

## Story
Final challenge! Migrate an entire legacy pipeline to the new architecture.

## Mission
You inherit a messy legacy data pipeline. Your job:

**Part 1:** Audit the existing models and document issues.
**Part 2:** Refactor into proper staging → intermediate → mart layers.
**Part 3:** Ensure output matches legacy (regression test).
**Part 4:** Add tests, docs, and contracts.

## The Legacy Code
Check `seeds/day14/` - a tangled mess of:
- Mixed business logic and staging
- No tests
- Hardcoded values
- Duplicated transformations

## Success Criteria
- [ ] Clean layer separation (stg_, int_, fct_, dim_)
- [ ] All columns documented
- [ ] Tests on all primary keys
- [ ] Output matches legacy exactly

## Commands
```bash
dbt seed --select day14
dbt run --select day14
dbt test --select day14
dbt docs generate && dbt docs serve
```

🎄 Congratulations on completing 14 days!
