# Tracing, Logging, Source Maps, and Debug Config — Detail

Sketches only. OpenTelemetry, Sentry, Winston transports, and exporter packages change APIs between majors — check the pinned versions in the project before adapting anything here. Inspect existing instrumentation first; adding a second setup creates duplicate spans and double export.

## OpenTelemetry (Node)

- `NodeSDK` from `@opentelemetry/sdk-node` with `getNodeAutoInstrumentations()` from `@opentelemetry/auto-instrumentations-node`; disable `@opentelemetry/instrumentation-fs` (too noisy).
- Resource attributes: service name, service version (`SERVICE_VERSION`, default `1.0.0`), deployment environment (`NODE_ENV`). `Resource.default().merge(new Resource({...}))` and `SemanticResourceAttributes` from `@opentelemetry/semantic-conventions` are version-specific/deprecated in newer releases — use the current resource/attribute API for the pinned version.
- Exporter: legacy setups used `JaegerExporter` (`@opentelemetry/exporter-jaeger`, endpoint `JAEGER_ENDPOINT` or `http://localhost:14268/api/traces`) behind `BatchSpanProcessor` from `@opentelemetry/sdk-trace-base`. Jaeger-native export is legacy; prefer OTLP to a collector unless the stack already runs Jaeger. Batch processing is the right default; simple/synchronous export adds request latency.
- Hooks: HTTP `requestHook` must not capture request bodies — emit only approved, non-sensitive metadata; `responseHook` may set `http.response.size`. Express hook may set a pseudonymous `user.id`; never record session identifiers, tokens, cookies, or authorization headers.
- Shutdown: on `SIGTERM`, `sdk.shutdown()` then exit; log shutdown errors. Flush before exit or the last spans are lost.
- Custom spans: `trace.getTracer(serviceName).startActiveSpan(name, async span => { ... })` — set attributes, `span.setStatus({ code: SpanStatusCode.OK })` on success; on error `span.recordException(error)`, status `ERROR` with message, rethrow; `span.end()` in `finally`. Import `trace`/`SpanStatusCode`/`SpanKind` from `@opentelemetry/api`.

### Manual HTTP middleware — usually don't

A hand-rolled Express tracing middleware typically creates its own server span (`<method> <path>`, http.method/url/target/host/scheme/user_agent/request_content_length), set `req.span`/`req.traceId`, returned `X-Trace-Id`, and overrode `res.end` to record status code, response length, and `ERROR` for status ≥ 400. With auto-instrumentation enabled this duplicates the server span, still does not extract/propagate incoming trace context, and `http.url` can carry secrets in the query string. Use supported instrumentation for propagation; add only a correlation-ID/`X-Trace-Id` response header from the active span context if the team wants one. Overriding `res.end` is fragile with streaming/compression middleware.

## Structured logging (Winston sketch)

- Formats: `timestamp()`, `errors({ stack: true })`, `splat()`, and then **either** `json()` for production **or** `colorize()` + a dev `printf` (`<timestamp> [<level>]: <message>` + JSON meta) for development. Combining json and printf formats conflicts; pick one.
- Transports: console (`handleExceptions`, `handleRejections`); optional file transport when `DEBUG_LOG_FILE` is set (level debug, 10 MB × 5 files rotation); optional Elasticsearch transport when `ELASTICSEARCH_URL` is set (level info, index `logs-<service>`). Verify `winston-elasticsearch` compatibility with the pinned Winston/ES versions.
- `defaultMeta`: service, environment, hostname, pid. Add trace/span IDs from the active context so logs join traces.
- Level: `LOG_LEVEL` env, defaulting to `info` in production; a `debug` default is too verbose and risks leaking payloads.
- Helper methods worth keeping: `trace(message, meta)` attaching a stack at debug level (expensive — sample it); `timing(label, fn)` measuring with `process.hrtime.bigint()` in ms (make it async-aware; timing only the synchronous return understates async work); `memory()` logging rss/heapTotal/heapUsed/external in MB.
- `DebugContext`: per-request map of `{ id, startTime, metadata, logs, spans }` with `log()` and `export()` (duration, logCount). Bound it — cap entries, expire by TTL, and delete on request end, or it is a memory leak. Prefer `AsyncLocalStorage` over passing context ids by hand.

## Source maps

- Webpack production: `devtool: 'hidden-source-map'` (generate maps, don't reference them publicly), hashed output `[name].[contenthash].js`, `sourceMapFilename: 'sourcemaps/[name].[contenthash].js.map'`.
- Upload maps to the error tracker and delete them from the deploy artifact. Legacy `SentryWebpackPlugin` options (`authToken` from `SENTRY_AUTH_TOKEN`, org, project, include `./dist`, ignore `node_modules`, `urlPrefix: '~/'`, release from `RELEASE_VERSION`, `deleteAfterCompile`) are an outdated API — use the current Sentry bundler plugin for the pinned version. Keep the auth token in CI secrets, never in the repo.
- Node runtime: `--enable-source-maps` covers most cases; `source-map-support` only if the stack needs it. Avoid synchronous custom `retrieveSourceMap` fetching (blocks the event loop) and any `Error.prepareStackTrace` that returns a non-string.

## Central debug configuration

Levels: `error 0, warn 1, info 2, debug 3, trace 4`.
Feature flags (all default off, env opt-in): `ENABLE_REMOTE_DEBUG`, `ENABLE_TRACING`, `ENABLE_PROFILING`, `ENABLE_MEMORY_MONITORING`.
Endpoints: `JAEGER_ENDPOINT` (default `http://localhost:14268`), `ELASTICSEARCH_URL` (default `http://localhost:9200`), `SENTRY_DSN`.
Sampling defaults: traces `TRACE_SAMPLING_RATE=0.1`, profiles `PROFILE_SAMPLING_RATE=0.01`, logs `LOG_SAMPLING_RATE=1.0`.

Two correctness details to preserve:

- `getLevel()` uses `?? 2`, not `|| 2`, so `error` (0) is preserved.
- `shouldSample(type)` uses `?? 1.0`, so an explicit sample rate of `0` really disables sampling instead of falling back to always-on.

Use one env name for log level everywhere (`LOG_LEVEL`; do not also read a separate `DEBUG_LEVEL`). Validate sample rates: reject `NaN` and clamp to 0–1, since `parseFloat` of a malformed value silently disables or enables sampling.

Middleware factory pattern: enable tracing instrumentation only if tracing is enabled (not a hand-rolled tracing middleware — see above), profiling middleware only if profiling is enabled, and start the memory-leak detector only if memory monitoring is enabled. Development-only routes (`NODE_ENV === 'development'`): `GET /debug/heap` (manual heap snapshot, returns path), `GET /debug/profile` (10-second CPU profile), `GET /debug/metrics` (memory, cpu, uptime). Even in development, keep these loopback/authenticated on shared machines — a heap snapshot contains every in-memory secret.
