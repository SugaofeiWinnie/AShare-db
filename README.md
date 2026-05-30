# AShare Database

Database change repository for AShare.

## Layout

- `migrations/`: versioned schema and data migration SQL.
- `seeds/`: optional seed data for local or initial deployment.

## Naming

Use timestamped filenames for SQL migrations:

```text
YYYYMMDDHHMM__short_description.sql
```

Example:

```text
202605301520__create_market_tables.sql
```
