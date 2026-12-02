# Cadence "Year in Music" — PostgreSQL Query Tuning

Tuning PostgreSQL queries on the `ex603_data` dataset (`~3M` rows in `plays`, plus `accounts`, `listeners`, and `songs`) using `EXPLAIN (ANALYZE, BUFFERS)` and targeted indexes.

## Results Summary

| Report | Before Index | After Index | Key Change |
| --- | --- | --- | --- |
| **Report A** (Top Songs This Year) | `169.898 ms` | `6.840 ms` | Parallel seq scan -> Index-only scan (`idx_plays_user_played_at_track`, `Heap Fetches: 0`) |
| **Report B** (Top Listeners This Month) | `347.972 ms` | `273.078 ms` | Parallel seq scan -> Bitmap index + heap scan (`idx_plays_date_played_at_user_dur`) |
| **Bonus Report C** (Binge Sessions) | `8.073 ms` | `8.073 ms` | Reused `idx_plays_user_played_at_track` for index-only scan (`Heap Fetches: 0`) |

## Repo Structure

- `report_a/`: `before_plan.txt`, `fix.sql`, `after_plan.txt`
- `report_b/`: `before_plan.txt`, `fix.sql`, `after_plan.txt`
- `report_c_bonus/`: `before_plan.txt`, `fix.sql`, `after_plan.txt`
- `indexes.sql`: Combined index definitions and `ANALYZE plays`
- `schema_recommendation.md`: Query and schema recommendations
