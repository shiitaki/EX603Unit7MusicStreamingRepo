# Schema & Query Tuning Recommendations

## 1. Avoid Wrapping `played_at` in `DATE(...)` When You Can
- **What happened:** In Report B, `WHERE DATE(p.played_at) BETWEEN '2025-12-01' AND '2025-12-31'` put a function on `played_at`, which meant Postgres needed a special expression index (`idx_plays_date_played_at_user_dur`) to skip a full scan—and even then, pulling a whole month (~122,930 rows across ~21,906 heap blocks) still took a bitmap heap scan.
- **What to do instead:** When possible, filter directly on `played_at` with a range like `p.played_at >= '2025-12-01' AND p.played_at < '2026-01-01'` so normal indexes on `played_at` or `(user_id, played_at, ...)` can be used without extra function overhead.

## 2. Put Columns in a Smart Order for User + Date Queries
- **What happened:** Creating `idx_plays_user_played_at_track` on `(user_id, played_at, track_id)` cut Report A from `169.898 ms` down to `6.840 ms` with an index-only scan (`Heap Fetches: 0`), and it also sped up Report C (`8.073 ms`, index-only scan) since `played_at` was already lined up in order.
- **What to do instead:** Put exact-match filters first (`user_id`), date ranges/sorting next (`played_at`), and extra columns needed by the query after (`track_id`). Also reuse an index when it already covers what a query needs instead of making redundant ones.

## 3. Don't Go Overboard With Indexes on a ~3M-Row Table
- **What happened:** `plays` has around 3 million rows, so every extra index takes up disk space and slows down writes (`INSERT`, `UPDATE`, `DELETE`) because Postgres has to keep the index updated too.
- **What to do instead:** Only keep indexes that actually pull their weight, run `ANALYZE` after adding indexes or loading data so Postgres has good estimates, and think about partitioning `plays` by date if the table gets way bigger later on.
