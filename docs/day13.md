# Day 13: Refactoring Rage 🔧

## Story
You need to rename `customer_id` to `user_id` across 20 models. How to do it safely?

## Mission
**Part 1:** Identify all downstream dependencies.
**Part 2:** Implement backward-compatible change (alias old name).
**Part 3:** Validate no downstream breakage.

## Concepts
- dbt docs lineage
- Backward compatibility
- Deprecation patterns

## Commands
```bash
dbt docs generate
dbt docs serve
dbt run --select day13
```
