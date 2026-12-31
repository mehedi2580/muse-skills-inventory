# Postgres Best Practices

**Version 1.0.0 — Supabase, January 2026.** Optimized for AI agents and LLMs; rules are prioritized by performance impact across 8 categories: query performance, connection management, and security/RLS (critical); schema design (high); concurrency and locking (medium-high); data access patterns (medium); monitoring and diagnostics (low-medium); advanced features (low).

## Scope and execution limits

Examples are independent teaching snippets, not a migration to run as a whole. Performance multipliers and sample plans are illustrative and unmeasured here. Review schema, Postgres/pooler versions, and workload first. Use staging/backups and explicit approval for DDL, grants, RLS, `ALTER SYSTEM`, deletes, retention, and statistics resets. `EXPLAIN ANALYZE` executes statements; use plain `EXPLAIN` first and never assume rollback undoes external side effects.

## 1. Query performance — critical

- **Index WHERE and JOIN columns.** Filtering or joining on an unindexed column causes a sequential scan whose work typically grows with table size. Index the foreign-key side of a join: `create index orders_customer_id_idx on orders (customer_id);`
- **Choose the index type for the operators.** B-tree (default): `=`, `<`, `>`, `BETWEEN`, `IN`, `IS NULL`. GIN: arrays, JSONB, full-text search, including `@>`, `?`, `?&`, `?|` — B-tree cannot optimize containment. BRIN: large time-series tables, much smaller. Hash: equality only, slightly faster than B-tree for `=`.
- **Composite indexes for multi-column filters** beat separate single-column indexes that must be combined. Put equality columns first and range columns last — `(status, created_at)` serves `status = 'pending'` and `status = 'pending' and created_at > ...`; a `created_at`-only filter may scan much of it, so verify the plan.
- **Covering indexes:** `INCLUDE` columns you select but do not filter on, e.g. `create index users_email_idx on users (email) include (name, created_at);` This enables index-only scans, which still need heap visibility checks unless pages are all-visible.
- **Partial indexes** match a filter queries consistently use — `where deleted_at is null`, `where status = 'pending'`, `where sku is not null` — making the index smaller and writes and queries faster.

## 2. Connection management — critical

- **Pool every application** (e.g. PgBouncer between app and Postgres); connections are expensive and unpooled apps exhaust them under load. Size the pool from CPU, roughly `(cores * 2) + spindle_count` (4 cores → about 10), so many app users share few real connections. Transaction mode returns the connection after each transaction and suits most apps; session mode holds it for the whole session and is needed for prepared statements and temp tables.
- **Set limits from resources, not a formula.** Too many connections exhaust memory, but there is no universal RAM-per-connection formula: benchmark peak query memory and include shared buffers, maintenance, parallel workers, and OS headroom. Any example numbers are illustrative, not capacity recommendations; `max_connections` changes require a restart. `work_mem` applies per sort/hash operation and parallel worker, not per connection, so total memory can greatly exceed `work_mem × connections`. Monitor with `select count(*), state from pg_stat_activity group by state;`
- **Time out idle connections.** Idle-in-transaction sessions hold locks; example settings terminate them after 30s (`idle_in_transaction_session_timeout`) and completely idle sessions after 10min (`idle_session_timeout`), then `select pg_reload_conf();` For pooled connections configure at the pooler too (example PgBouncer `server_idle_timeout = 60`, `client_idle_timeout = 300`).
- **Prepared statements and pooling:** named prepared statements are tied to one connection and break under transaction-mode pooling ("prepared statement does not exist" on a different connection). Use unnamed statements (verify pooler and driver compatibility — the driver controls Parse/Bind/Execute), keep a SQL `PREPARE`…`DEALLOCATE` lifecycle inside one explicit transaction, or use session mode (Supabase ports 5432 vs 6543). Driver checks: Node.js `pg` — omit the query configuration name; JDBC — `prepareThreshold=0` disables.

## 3. Security and RLS — critical

- **Least privilege.** Never use superuser for application queries and never `grant all`. Create `nologin` roles with only the needed grants (schema `usage`; `select` on specific tables for read-only; `select, insert, update` plus sequence `usage` for a writer, with no `delete`), let the login role inherit, provision credentials separately through a secure channel, and revoke defaults: `revoke all on schema public from public;` and likewise on all tables.
- **Enable RLS for multi-tenant data** so isolation is database-enforced rather than relying on application filtering: `alter table orders enable row level security;` plus `force row level security` so owners are covered too. Two alternative schemas — do not combine them into one policy: a bigint `user_id = current_setting('app.current_user_id')::bigint` with `set local app.current_user_id = '123'` inside each transaction, or Supabase's `to authenticated using (user_id = auth.uid())`.
- **RLS boundary:** a caller able to execute arbitrary SQL can set a custom `app.*` setting; it is not authenticated identity. Only a trusted backend may set it from verified identity, inside each transaction. Test tenant isolation with a non-owner, non-superuser role without `BYPASSRLS`.
- **Optimize policies:** wrap functions as `(select auth.uid())` so they are evaluated once and cached instead of per row, and index every column used in a policy (e.g. `orders (user_id)`).
- **Security-definer helpers** for complex checks need a controlled owner, `set search_path = ''`, schema-qualified objects, and restricted `EXECUTE`: revoke `PUBLIC` execution, grant only the intended caller role, and verify each helper returns only authorized information. A correlated check such as `is_team_member(team_id)` remains row-dependent — index and benchmark it.

## 4. Schema design — high

- **Data types:** `bigint` IDs, not `int` (overflows at 2.1 billion); `text`, not `varchar(n)`, unless a length constraint is needed (same performance); `timestamptz`, not `timestamp`; `boolean`, not a string; `numeric(10,2)` for money, not float or string (exact decimal arithmetic); enums as `text` with a check constraint or an enum type.
- **Index foreign keys.** Postgres does not do this automatically; a missing FK index makes joins and `ON DELETE CASCADE` scan the referencing table. A finder query using `pg_constraint`, `pg_attribute`, and `pg_index` is in the security-and-schema detail file.
- **Partition large tables** (roughly >100M rows, time-series data with date-based queries, or a need to drop old data efficiently): range-partition by `created_at` into monthly partitions so queries prune to relevant partitions and old data drops instantly instead of a long `DELETE`. Ordinary `VACUUM` normally permits concurrent reads and writes.
- **Primary keys:** single database — `bigint generated always as identity` (sequential, 8 bytes, SQL-standard; `serial` works but identity is preferred for new applications). Distributed or exposed IDs — time-ordered UUIDv7 (requires the `pg_uuidv7` extension, `uuid_generate_v7()`; improves locality, does not eliminate fragmentation), ULID, or a time-prefixed text ID (UTC timestamp concatenated with a UUID, no extension). Avoid random UUIDv4 primary keys on large tables; scattered inserts fragment the index.
- **Lowercase snake_case identifiers, unquoted.** Postgres folds unquoted identifiers to lowercase; quoted mixed-case names require quotes forever and break tools, ORMs, and AI assistants. Configure ORMs away from quoted camelCase, watch migrations that preserve original casing, and disable GUI identifier quoting. If stuck with mixed case, add a view as a compatibility layer.

## 5. Concurrency and locking — medium-high

- **Keep transactions short.** Validate data and call external APIs outside the transaction; hold a lock only for the update itself, guarded by current state (`where id = $2 and status = 'pending' ... returning *`). Bound runaway work with `statement_timeout` (example 30s; per-transaction via `set local` inside `BEGIN`/`COMMIT`).
- **Prevent deadlocks with consistent lock ordering:** acquire row locks in ID order first (`select ... where id in (1, 2) order by id for update`), then update in any order. A single atomic `UPDATE` with a `CASE` is not a substitute — its row lock order is not guaranteed and deadlocks remain possible. Check `pg_stat_database` for `deadlocks > 0`; `log_lock_waits = on` with `deadlock_timeout = '1s'` aids diagnosis.
- **Advisory locks** coordinate application-level work without dummy lock rows: session-level `pg_advisory_lock(hashtext('report_generator'))` / `pg_advisory_unlock(...)`, transaction-level `pg_advisory_xact_lock(...)` (released on commit/rollback), and non-blocking `pg_try_advisory_lock(...)` returning true/false for skip-or-retry logic.
- **Queue workers use `SKIP LOCKED`** so workers take different rows instead of blocking: select the oldest `pending` job `for update skip locked`, mark it `processing`, commit — or claim-and-update atomically in one statement with that select as a subquery, `returning *`.

## 6. Data access patterns — medium

- **Batch inserts:** one multi-row `INSERT` (up to roughly 1000 rows per batch) instead of one round trip per row; `COPY` (from a CSV file with header, or from stdin) is fastest for bulk loading.
- **Eliminate N+1 queries:** collect IDs and fetch once with `where user_id = any($1::bigint[])`, or join instead of looping in application code.
- **Cursor (keyset) pagination instead of `OFFSET`**, which scans every skipped row and slows with page depth. Page from the last seen key (`where id > 20 order by id limit 20`); with a suitable index this avoids scanning skipped rows, though cost is not strictly O(1). The cursor must include all sort columns, e.g. `(created_at, id) > ('2024-01-15 10:00:00', 12345)` ordered by `created_at, id`.
- **UPSERT atomically** instead of select-then-insert, which races: `insert ... on conflict (user_id, key) do update set value = excluded.value, updated_at = now() returning *;` Use `do nothing` for insert-or-ignore.

## 7. Monitoring and diagnostics — low-medium

- **`pg_stat_statements`** shows which queries consume resources: rank by `total_exec_time` for total cost, by `calls` for frequency, and treat high `mean_exec_time` (example threshold >100ms) as optimization candidates. Resetting statistics (`pg_stat_statements_reset()`) needs the approval noted in the scope section.
- **Keep statistics fresh:** stale stats make the planner choose poor plans. `ANALYZE` after large data changes (whole table or specific `WHERE` columns), check `last_vacuum`/`last_autovacuum`/`last_analyze`/`last_autoanalyze` in `pg_stat_user_tables`, and consider tighter autovacuum scale factors on high-churn tables (example vacuum 0.05 vs default 20% dead tuples, analyze 0.02 vs default 10%). `pg_stat_progress_vacuum` shows running vacuums.
- **`EXPLAIN (ANALYZE, BUFFERS)`** reveals actual timings (and executes the statement — see scope). Read it critically: a sequential scan may be optimal for low-selectivity queries, so compare estimates and timings; high "Rows Removed by Filter" means poor selectivity or a missing index; buffer reads far above hits mean data is not cached; a nested loop with many loops suggests another join strategy; external-merge sort means `work_mem` is too low.

## 8. Advanced features — low

- **JSONB:** GIN index for containment (`attributes @> '{"color": "red"}'`); an expression index such as `((attributes->>'brand'))` for specific key equality. `jsonb_ops` (default) supports all operators with a larger index; `jsonb_path_ops` supports `@>`, `@?`, and `@@` — benchmark size and selectivity before choosing.
- **Full-text search:** `LIKE '%term%'` (worse with `lower(...)`) cannot use an index. Add a stored generated `tsvector` column from coalesced title and content, GIN-index it, query with `@@ to_tsquery('english', ...)`, and rank with `ts_rank`. `to_tsquery` supports `&` (both terms), `|` (either), and `:*` prefix matching.

## References

- https://www.postgresql.org/docs/current/
- https://supabase.com/docs
- https://wiki.postgresql.org/wiki/Performance_Optimization
- https://supabase.com/docs/guides/database/overview
- https://supabase.com/docs/guides/auth/row-level-security

Per-rule references are kept with their examples in the detail files.

## Detail Files

Open with `muse.read` when the full incorrect-vs-correct examples, sample plans, or per-rule references are needed; the rules above are complete without them.

- `~/workspace/custom-skills/postgres-best-practices/detail-query-and-connections.md` — sections 1–2 expanded: every index rule, idle timeouts, connection limits, pooling, and prepared statements with examples and references.
- `~/workspace/custom-skills/postgres-best-practices/detail-security-and-schema.md` — sections 3–4 expanded: least-privilege grants, RLS policies and performance, security-definer boundaries, data types, the missing-FK-index finder query, partitioning, primary keys, and identifiers.
- `~/workspace/custom-skills/postgres-best-practices/detail-concurrency-and-data-access.md` — sections 5–6 expanded: short transactions, deadlock ordering, advisory locks, `SKIP LOCKED` queues, batch inserts/`COPY`, N+1, keyset pagination, and UPSERT.
- `~/workspace/custom-skills/postgres-best-practices/detail-monitoring-and-advanced.md` — sections 7–8 expanded: `pg_stat_statements`, vacuum/analyze and autovacuum tuning, reading `EXPLAIN ANALYZE`, JSONB indexing, and `tsvector` search.
