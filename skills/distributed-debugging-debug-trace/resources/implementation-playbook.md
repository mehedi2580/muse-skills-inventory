# Debug and Trace Configuration Implementation Playbook

Patterns and checklists for the skill. Code sketches in the detail files are illustrative, not a ready-to-run stack, and the OpenTelemetry/Sentry/Winston APIs are version-specific. Inspect the project's pinned versions and existing instrumentation before adapting anything, and verify end to end — a config that parses does not prove trace coverage or correctness.

## Safety boundaries (apply to every section)

- A debugger is code execution. Keep inspectors loopback-only (`127.0.0.1`) behind an explicitly approved, authenticated tunnel; keep debug dashboards loopback-only or behind authenticated, authorized access. Never publish inspector ports; remote expression evaluation stays disabled outside an approved inspector session.
- Heap/core snapshots expose every in-memory secret. Cap duration, disk, and overhead; store privately, treat as secret-bearing (redaction is not realistic), and delete after use.
- Redact secrets and PII from logs and traces: no request bodies, session identifiers, tokens, cookies, or authorization headers. Emit only approved, non-sensitive metadata.
- Production pause/profile/telemetry changes need scoped authorization and a rollback/off switch. Remove temporary access, flags, and tokens when done.
- Do not replace process-global console methods per request, and never return sensitive diagnostics in response headers. Use a request-scoped redacting logger (`AsyncLocalStorage`).

## 1. Local development debugging

- VS Code: Node launch with `--inspect-brk` + `--enable-source-maps`, `skipFiles` for node internals/`node_modules`; TypeScript via build task + `outFiles` (or the loader's own recipe); Jest with `--runInBand --detectOpenHandles` scoped to one file; attach via process picker to a loopback `--inspect` target; compound configs only naming configurations that exist.
- Browser: development-only `window.DEBUG` helpers (store/router accessors, `performance.mark`/`measure` render timing, guarded memory probe). Do not override `console.*` globally or replace the React DevTools hook — use the app logger and React DevTools/Profiler.
- IDE: current debug/lint/Docker/Git extensions (the old Chrome-debugger and TSLint extensions are deprecated — verify IDs); tasks for debug server, `--cpu-prof` profiling, and heap snapshot scripts.


## 2. Remote debugging

- Bind `--inspect=127.0.0.1:9229` (or `--inspect-brk` to pause on start); reach it only through the approved tunnel. A custom WebSocket debug server is not a substitute for the standard inspector protocol, and its `evaluate` command must be rejected, not implemented.
- Docker debug variant: current Node base image, diagnostic tools (`gdb`, `strace`, `tcpdump`) only in that variant, inspector bound to loopback inside the container, ports never published to untrusted networks.


## 3. Distributed tracing

- OpenTelemetry Node SDK with auto-instrumentations; disable filesystem instrumentation (noise). Resource attributes: service name, version, deployment environment. Batch span processing; prefer OTLP to a collector (Jaeger-native export and `SemanticResourceAttributes` are legacy/version-specific).
- Hooks add only safe attributes (response size, a pseudonymous `user.id`); never bodies or session IDs. Flush/shutdown the SDK on `SIGTERM`.
- Custom spans: `startActiveSpan`, set attributes, status OK/ERROR, `recordException`, rethrow, `end()` in `finally`.
- Do not hand-roll an Express tracing middleware on top of auto-instrumentation: it duplicates the server span and does not propagate context. Use supported instrumentation for extraction/propagation; expose `X-Trace-Id` from the active span only if wanted.
- Standardize correlation IDs and log/trace fields across services; validate with a real request crossing service boundaries.


## 4. Structured logging

- One format per environment: JSON in production, colorized human format in development (not both combined). Timestamp, error stacks, `defaultMeta` (service, environment, hostname, pid) plus trace/span IDs.
- Transports as needed: console (exceptions/rejections handled), rotating file (e.g. 10 MB × 5), Elasticsearch at info level — verify transport/version compatibility.
- Default level `info` in production; `debug`/`trace` are opt-in and sampled. Stack-attaching trace logs are expensive — sample them. Timing helpers must be async-aware.
- Per-request debug context (logs/spans/duration) must be bounded with caps/TTL and cleaned up, or it leaks memory.


## 5. Source maps

- Production builds: `hidden-source-map`, hashed filenames, maps uploaded to the error tracker with the current bundler plugin (legacy Sentry plugin options are outdated), then deleted from the deploy artifact. Tracker auth tokens live in CI secrets.
- Node: `--enable-source-maps` first; `source-map-support` only if needed. No synchronous map fetching, no `Error.prepareStackTrace` returning non-strings.


## 6. Profiling and memory

- Prefer built-in `--cpu-prof` / inspector Profiler and HeapProfiler over native profiler modules; if one is used, verify it builds on the pinned Node. Profiles export `.cpuprofile`, snapshots `.heapsnapshot`, under a capped output directory.
- Function timing wrappers: count/total/min/max/avg, warn over a threshold (e.g. 100 ms), record async calls on settle. Request profiling samples ~1% with a concurrency cap and unique titles.
- Leak detection: sample memory every 60 s, keep last 10; strictly increasing heap over the last 5 with delta > 50 MB is a signal to alert — not proof, and not an automatic production heap snapshot. Snapshot only with authorization, disk headroom, and a cooldown.


## 7. Configuration management

- Levels `error 0, warn 1, info 2, debug 3, trace 4`. Feature flags default off, env opt-in: `ENABLE_REMOTE_DEBUG`, `ENABLE_TRACING`, `ENABLE_PROFILING`, `ENABLE_MEMORY_MONITORING`.
- Endpoints from env (`JAEGER_ENDPOINT`, `ELASTICSEARCH_URL`, `SENTRY_DSN`) with local defaults. Sampling defaults: traces 0.1, profiles 0.01, logs 1.0 (`TRACE_/PROFILE_/LOG_SAMPLING_RATE`).
- Preserve falsy-but-valid values: level lookup with `??` so `error` (0) survives; sample-rate lookup with `??` so an explicit `0` disables sampling.
- Wire middleware conditionally on the flags. Development-only `/debug/heap`, `/debug/profile` (10 s), `/debug/metrics` routes stay loopback/authenticated even in development.


## 8. Production debugging

- Gate everything: feature flag off by default, authenticated admin route preferred over bespoke token+IP checks (if used: constant-time token compare, reject unset token, parse allowlists so empty means empty, handle proxies correctly).
- Never advertise debug state or return diagnostics in headers/bodies; export to a private bounded sink.
- Conditional breakpoints are logpoints in production: count hits, log redacted context, alert (e.g. memory > 500 MB). Never pause; snapshot-on-hit only gated, capped, and rate-limited. Keep conditions cheap — they run on the hot path.


## 9. Debug dashboard

- Read-only viewer: system metrics, memory chart, traces, logs over WebSocket; bounded history (e.g. 100 logs, 50 memory points, newest first).
- Render log/trace data with `textContent`/DOM nodes, never `innerHTML` (log injection is XSS). The socket is loopback-only or authenticated; no evaluate/breakpoint/profile commands from the browser.


## Deliverables

When asked to set this up, produce as applicable: debug configuration for the stack in use, a step-by-step integration guide, a troubleshooting playbook for common scenarios, performance baselines for comparison, automated debug scripts, dashboard setup, team debugging guidelines, and emergency production-debugging procedures — each checked against the safety boundaries above.

## Detail Files

Paths are relative to the skill root; open each with `muse.read` when its topic comes up.

- `resources/local-remote-ide.md` — VS Code launch/attach/Jest patterns, browser debug helpers, remote-inspector and Docker rules, IDE extensions/tasks. Open when configuring local or remote debugging.
- `resources/tracing-logging-sourcemaps.md` — OpenTelemetry setup and span patterns, Winston logging, source-map upload, central debug config, sampling, dev debug routes. Open when implementing tracing, logging, or config.
- `resources/profiling-production-dashboard.md` — CPU/heap profiling, leak detection, production gates and logpoints, dashboard. Open when profiling or enabling any production diagnostic.
