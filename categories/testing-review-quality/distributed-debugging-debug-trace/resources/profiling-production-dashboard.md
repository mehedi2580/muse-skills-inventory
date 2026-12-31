# Profiling, Production Debugging, and Dashboard — Detail

Sketches only. Heap snapshots and core dumps contain every in-memory secret; CPU profiling adds overhead and can pause the process. Cap duration, disk, and frequency, store artifacts privately, redact before sharing, and delete after use.

## Performance profiler

`v8-profiler-next` is one option (native module — check it builds against the pinned Node version; built-in `--cpu-prof` / inspector `Profiler` and `HeapProfiler` domains avoid the dependency):

- Output dir `./profiles`, created recursively if missing.
- CPU profile: `startProfiling(title, true)` keyed by id with start time; stop exports `<title>-<timestamp>.cpuprofile`, deletes the in-memory profile, returns `{ id, duration, filePath }`. Unknown id/type throws.
- Heap snapshot: `takeSnapshot()` exported to `heap-<tag>-<timestamp>.heapsnapshot`. Expect a noticeable pause and a file roughly the size of the heap.
- Function measurement: wrap with a `Proxy` recording executions, total/min/max/avg time (ms via `process.hrtime.bigint()`), and last execution; warn when a call exceeds 100 ms; expose stats via a `measurements` property. For async functions, record on settle without discarding the derived promise from `.finally(...)` — a discarded rejection becomes an unhandled rejection. Note the `get` trap shadows any real `measurements` property on the wrapped function.
- Request profiling middleware: sample ~1% of requests, start a profile named `request-<timestamp>`, stop on response `finish`. Overlapping profiles and title collisions are real risks — serialize or use unique titles and a concurrency cap.

## Memory-leak detector

- Sample `process.memoryUsage()` every 60 s; keep only the last 10 snapshots (timestamp, heapUsed, external, rss).
- With ≥ 5 snapshots, compute trend over the last 5: strictly increasing heapUsed and delta > 50 MB threshold ⇒ log "potential memory leak" with trend (including rate in MiB/min) and current usage.
- Do not auto-take a heap snapshot on detection. In production, alert first and snapshot only with authorization, disk headroom, and a cooldown — repeated auto-snapshots can fill the disk and stall the process. Monotonic growth over 5 minutes is a signal, not proof; caches and warm-up also grow.

## Production debugging gates

Shape: enabled only when `PRODUCTION_DEBUG=true`; per-request check of `x-debug-token` header against `DEBUG_AUTH_TOKEN` plus client IP against `DEBUG_ALLOWED_IPS`; on match set `req.debugMode` and a debug context. Harden before any real use:

- Compare tokens in constant time; reject when the token env var is unset (comparing against `undefined` can match a missing header).
- Parse the allowlist carefully — `''.split(',')` yields `['']`, not an empty list. Prefer the platform's authenticated admin route over a bespoke token+IP check; IP checks break behind proxies unless `trust proxy` and forwarded headers are handled correctly.
- Do not advertise debug state in response headers (no `X-Debug-Enabled`) and never return diagnostics in headers or bodies to the caller.
- Use a request-scoped redacting logger / `AsyncLocalStorage` instead of replacing the process-global console, which races concurrent requests. Export approved diagnostics to a private, bounded sink.
- Scoped authorization and a rollback/off switch are required before enabling; remove the flag, token, and allowlist entries after the incident.

### Conditional breakpoints (logpoints)

Pattern: `{ condition, callback, hits }`; on each `check(context)`, if the condition holds, increment hits, log, run the callback; in development use `debugger`; in production never pause. Example: `high-memory` when `memoryUsage > 500 MB`, callback logs and alerts. Gate and rate-limit any snapshot-on-hit, redact the logged context (it may contain payloads/secrets), and make the condition cheap — it runs on the hot path. Prefer the platform's logpoint/snapshot-debugger feature where available.

## Debug dashboard

Static page sketch: dark monospace UI with panels for system metrics, memory chart (canvas), request traces, and debug logs; live updates over WebSocket `ws://localhost:9231/debug` with message types `metrics` (cpu %, memory used/total MB, uptime, active requests), `trace` (timestamp, method, path, duration ms, status), and `log` (timestamp, level, message). Keep bounded history: last 100 log entries, last 50 memory points, newest first.

Rules:

- Render with `textContent`/DOM nodes, never `innerHTML` with log data (XSS from log injection). HTML tags inside `textContent` display literally — build child elements and set their text instead.
- Use a small charting library or plain canvas code for the memory chart, and throttle redraws.
- The WebSocket must be loopback-only or authenticated and authorized — it streams logs and traces; use `wss://` whenever the page is served over HTTPS.
- A dashboard is a viewer, not a control plane: no evaluate/breakpoint/profile commands from the browser without the remote-debugging rules in `local-remote-ide.md`.
