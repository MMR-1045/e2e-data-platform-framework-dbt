# data_platform dbt project

Transforms Airbyte's raw `bronze` landing schema into `staging` -> `silver` -> `gold`.

| Schema | Layer | Contents |
|---|---|---|
| `bronze` (Airbyte-owned) | Raw landing | Untouched Airbyte output |
| `staging` (`models/bronze/`) | Standardization | 1:1 views, renamed/cast, soft-deletes filtered |
| `silver` (`models/silver/`) | Business rules | Incremental merges, append-only line items, order-status dedup |
| `snapshots` | SCD Type 2 | `snap_employees` -- full history of department/title/salary changes |
| `gold` (`models/gold/`) | Marts | Dimensions, facts, `gold_sales_kpis` |

Run from the `dbt-runner` container (see `../scripts/`), or directly:

```bash
dbt seed
dbt run
dbt snapshot
dbt test
```

See `../docs/airbyte-notes.md` for why the raw schema is named `bronze` while
this project's first model layer targets `staging` instead.
