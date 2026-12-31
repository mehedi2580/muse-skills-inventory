# Error Tracking and Monitoring Implementation Playbook

Patterns and checklists for error visibility, intelligent alerting, and quick error resolution. This document keeps the decisions, defaults, and caveats; the code sketches live in the detail files listed at the end. **None of the sketches is complete or production-ready as written** — each is partial, heuristic, or legacy, as noted in its section.

## 1. Error Tracking Analysis

Analyze current error handling before adding anything.

- The analyzer sketch is a **partial heuristic**: counts from regex/AST snippets are not proof of handled failures. It references omitted methods (`_check_monitoring_setup`, `_identify_error_patterns`, `_generate_recommendations`); complete them or report that component unavailable rather than claiming a full-codebase assessment.
- Restrict traversal to approved source files and exclude vendored, generated, and secrets paths.
- What it scans: `.js`/`.ts`/`.py`/`.java`/`.go` files. For JS/TS it counts `try {` blocks, empty generic catches, and `.then(...)` without a following `.catch`. For Python it walks the AST counting `Try` nodes and bare (`except:`) handlers.
- Logging detection reads `package.json`, `requirements.txt`, `go.mod`, and `pom.xml` for winston/bunyan, pino, Python `logging`, and logrus/zap.

Code: `resources/code-analysis-and-integration.md` §1.

## 2. Error Tracking Service Integration

### Sentry — legacy sketch, not current setup code

The class-based integrations (`new Sentry.Integrations.*`, `ProfilingIntegration`) and `Sentry.Handlers.requestHandler/tracingHandler/errorHandler` in the sketch are **legacy APIs**. Use the [official v7-to-v8 migration guide](https://docs.sentry.io/platforms/javascript/guides/node/migration/v7-to-v8/) and the installed SDK's framework setup instead of mixing versions, and do not add duplicate process handlers over SDK-managed handlers.

Configuration ideas worth carrying into a current setup:

- `dsn`, `environment`, `release`; sketch defaults `tracesSampleRate` and `profilesSampleRate` to 0.1.
- `beforeSend`: delete request cookies, drop filtered errors, then enhance context. `beforeBreadcrumb`: drop debug-level console breadcrumbs.
- `attachStacktrace: true`, `shutdownTimeout: 5000`, `maxBreadcrumbs: 100`; initial scope tags (`component`, `version`) and user (`id`, `segment`).
- Enhancement adds memory usage, uptime, Node version, and user context. Fingerprinting groups by error name, the first function name matched in the stack, and error `code` (see §5 for the fuller grouping algorithm).
- Sketch handler behavior: `uncaughtException` is captured as `fatal` followed by graceful shutdown; `unhandledRejection` is captured with the promise string; the legacy Express error handler captures errors with status ≥ 400.

### Custom tracker — partial sketch

Before using anything like it: bound queued events by count and bytes, serialize flushes, cap retry attempts with backoff, implement request cancellation/timeouts, and provide a shutdown flush. The sketch's key-name sanitizer (redacting keys containing `password`, `token`, `secret`, `api_key`) does **not** cover secrets embedded in messages, stacks, or values and needs cycle/depth protection; prefer an explicit allowlisted event schema. Never embed a service API key in browser code.

The sketch also references undefined `startBatchProcessor`, `generateFingerprint`, and `ErrorTrackerConfig`. Sketch shape: an `ErrorEvent` (timestamp, level `debug|info|warning|error|fatal`, message, stack, context with user/request/environment/release/tags/extra, fingerprint); `captureException`/`captureMessage`; sampling by `sampleRate`; batch size 10 with a declared 5s flush interval; failed batches are re-queued (unbounded — one of the gaps above); events POST as JSON with a Bearer key.

Code: `resources/code-analysis-and-integration.md` §2.

## 3. Structured Logging

Winston sketch: JSON format combining timestamp, error stacks, and metadata; `defaultMeta` carries service, environment, and version.

- Transports: colorized simple console in development only; `logs/error.log` at error level and `logs/combined.log`, each capped at 5 MB × 5 files; optional Elasticsearch transport writing to index `logs-<service>` with `@timestamp`, `severity`, `message`, and merged metadata fields.
- Methods: `error` (message plus error name/message/stack and context), `warn`, `info`, `debug`, a `startTimer(label)` that logs duration on completion, and `audit(action, userId, details)`.
- Request middleware logs method and the **route pattern** (`req.route?.path`, or `[unmatched]`) — omit raw queries, addresses, and user agent — then on response finish logs status, duration, and content length.

Code: `resources/code-logging-alerting-grouping.md` §3.

## 4. Error Alerting

The alert-manager sketch is **partial**: its `window` field alone does not aggregate a time window, so implement a real rolling metric query and validate finite values and units. Missing data is unknown, not healthy. Configure disk-free thresholds with the opposite comparison from memory use. Dispatch only to approved channels; partial delivery needs per-channel idempotency/cooldown state to prevent duplicates. (`_check_threshold`, `_setup_channels`, and the `aiohttp` import are missing from the sketch, and alert history updates even if a channel send fails.)

Example rules (tune per service; 15-minute default cooldown):

- **High Error Rate** — `error_rate` over 5% in 5 minutes, critical, Slack + PagerDuty.
- **Response Time Degradation** — `response_time_p95` over 1000 ms in 10 minutes, warning, Slack.
- **Memory Usage Critical** — `memory_usage_percent` over 90 in 5 minutes, critical, Slack + PagerDuty.
- **Disk Space Low** — `disk_free_percent` under 10 in 15 minutes, warning, Slack + email.

Slack payload: severity color (critical `danger`, warning `warning`, info `good`), rule title, severity/environment/current value/threshold fields, service footer, timestamp; 10-second request timeout.

Code: `resources/code-logging-alerting-grouping.md` §4.

## 5. Error Grouping and Deduplication

Heuristic sketch. Bound retained groups and instances or it grows indefinitely. Normalize structured values such as UUIDs and timestamps **before** generic numbers. Fuzzy grouping can merge unrelated causes and should be reviewed; when an error matches an existing group, return that group's identity rather than the new candidate fingerprint.

- Normalization replaces UUIDs, timestamps, URLs, file paths, memory addresses, and numbers with `<pattern>` placeholders. The sketch's pattern dict lists `numbers` first, which would mangle UUIDs and timestamps before they match — reorder it as above when adapting.
- Fingerprint: first 16 hex chars of SHA-256 over `type | normalized message | location`, where location is the first stack frame's file (trimmed to `src/`/`lib/`/`app/`) and line.
- Fuzzy match: `SequenceMatcher` ratio above 0.85 against existing groups' normalized patterns.
- Each group tracks fingerprint, first/last seen, count, instances, and pattern.

Code: `resources/code-logging-alerting-grouping.md` §5.

## 6. Performance Impact Tracking

Monitor response time, error rate, throughput, Apdex, and CPU/memory/disk usage per service.

- Sketch collects every 60s by default and retains 24 hours of metrics in memory (its data-source methods — `getResponseTime`, `getErrorRate`, `reportAnomalies`, etc. — are undefined and must be wired to real sources).
- Anomaly detection needs at least 10 history points and baselines against the last 60: response time above 2× baseline is a warning spike; error rate above baseline + 0.05 is critical.
- Apdex with threshold T (default 500 ms): satisfied ≤ T, tolerating T–4T, score = (satisfied + tolerating/2) / total; total 0 returns 1.

Code: `resources/code-performance-recovery-dashboard.md` §6.

## 7. Error Recovery Strategies

Partial sketch. Retry only idempotent or deduplicated operations, under a total deadline, with bounded attempts and a validated `Retry-After`; a timeout does not prove the original write failed. Replica/cache fallbacks must preserve tenant scope, authorization, and freshness requirements. The circuit breaker lacks rolling-percentage calculation, atomic half-open admission, and actual operation cancellation — its percentage/window options are not implemented — and `Promise.race` alone leaves the losing operation running.

Default strategies in the sketch:

- **NetworkError** (`ECONNREFUSED`, `ETIMEDOUT`): retry with backoff, 3 attempts, 1s base doubling to a 10s cap.
- **DatabaseError** (`ER_LOCK_DEADLOCK`, `SQLITE_BUSY`): read replica for reads when available, otherwise retry, 2 attempts, 500ms base to a 5s cap.
- **RateLimitError** (HTTP 429): wait `retryAfter` seconds (default 60), then retry once.
- **ExternalServiceError** (`isExternalService`): run through a per-service circuit breaker, fall back to cache/default on failure.
- Backoff doubles the delay each attempt, capped at `maxDelay`; on recovery failure the original error is rethrown. `delay`, `tryReadReplica`, `logRecovery`, and the breaker's `timeout` are undefined in the sketch. Breaker sketch defaults: 3s timeout, 30s reset, opens after 10 failures, closes after 10 half-open successes.

Code: `resources/code-performance-recovery-dashboard.md` §7.

## 8. Error Dashboard

React sketch (helpers/components such as `getErrorMetrics`, `MetricCard`, `ErrorHeatmap` are undefined and must be supplied):

- Time ranges 1h/6h/24h/7d/30d; metrics refresh every 30s.
- Cards: error rate (critical above 5%, matching §4's example threshold), total errors, affected users, and MTTR, each with a trend.
- Charts: error/warning trend lines, error-distribution pie, top-errors bar chart, and an error heatmap.
- Recent-errors table with a click handler, plus an active-alerts list.
- Live stream: `EventSource` on `/api/errors/stream`, newest first, capped at 100 events.

Code: `resources/code-performance-recovery-dashboard.md` §8.

## Output Format

1. **Error Tracking Analysis** — current error handling assessment
2. **Integration Configuration** — setup for error tracking services
3. **Logging Implementation** — structured logging setup
4. **Alert Rules** — intelligent alerting configuration
5. **Error Grouping** — deduplication and grouping logic
6. **Recovery Strategies** — automatic error recovery implementation
7. **Dashboard Setup** — real-time error monitoring dashboard
8. **Documentation** — implementation and troubleshooting guide

## Detail Files

Open with `muse.read` when adapting a specific sketch; each section there carries its own partial/legacy warning.

- `~/workspace/custom-skills/error-debugging-error-trace/resources/code-analysis-and-integration.md` — §1 analyzer, §2 legacy Sentry setup, and §2 custom tracker code. Open when implementing analysis or service integration.
- `~/workspace/custom-skills/error-debugging-error-trace/resources/code-logging-alerting-grouping.md` — §3 Winston logger, §4 alert manager, and §5 error grouper code. Open when implementing logging, alerting, or grouping.
- `~/workspace/custom-skills/error-debugging-error-trace/resources/code-performance-recovery-dashboard.md` — §6 performance monitor, §7 recovery manager and circuit breaker, and §8 dashboard/stream code. Open when implementing performance tracking, recovery, or the dashboard.
