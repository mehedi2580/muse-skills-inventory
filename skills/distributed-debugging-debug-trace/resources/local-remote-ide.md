# Local, Remote, and IDE Debugging — Detail

Code sketches only. Adapt names/paths to the project and verify against the pinned runtime and editor versions before use.

## VS Code `launch.json` patterns

- **Node app:** `type: node`, `request: launch`, `runtimeArgs: ["--inspect-brk", "--enable-source-maps"]`, `program: ${workspaceFolder}/src/index.js`, env `NODE_ENV=development`, `sourceMaps: true`, `resolveSourceMapLocations: ["${workspaceFolder}/**", "!**/node_modules/**"]`, `skipFiles: ["<node_internals>/**", "node_modules/**"]`, `console: integratedTerminal`, `outputCapture: std`. Add `DEBUG=*` and `--max-old-space-size` only when needed; both are noisy/resource-heavy.
- **TypeScript:** launch the `.ts` entry with `preLaunchTask: "tsc: build - tsconfig.json"`, `outFiles: ["${workspaceFolder}/dist/**/*.js"]`, `sourceMaps: true`, `smartStep: true`, `internalConsoleOptions: openOnSessionStart`. If the project uses a loader (tsx/ts-node), prefer its documented debug recipe over compiling first.
- **Jest:** launch `${workspaceFolder}/node_modules/.bin/jest` with `--runInBand --no-cache --watchAll=false --detectOpenHandles`, `NODE_ENV=test`, `internalConsoleOptions: neverOpen`. `--runInBand` is what makes breakpoints reliable; it is slower, so scope to one test file.
- **Attach:** `request: attach`, `processId: ${command:PickProcess}`, `protocol: inspector`, `restart: true`, `sourceMaps: true`. The target must already run with `--inspect` (loopback).
- **Compound:** `compounds: [{ name: "Full Stack Debug", configurations: [...], stopAll: true }]` — every name listed must be a real configuration in the same file.

## Browser debug helpers (development only)

Expose a `window.DEBUG` namespace only in development builds: accessors for the store/router (`window.__REDUX_STORE__`, `window.__ROUTER__`), a component registry `Map`, a render timer using `performance.mark`/`performance.measure` (`<name>-start`/`<name>-end`), and a memory probe via `performance.measureUserAgentSpecificMemory()` when available (requires cross-origin isolation; guard with `typeof performance.measureUserAgentSpecificMemory === 'function'` and try/catch).

Avoid these patterns:

- Overriding `console.*` globally with styled timestamps — it suppresses output outside development, breaks log capture, and `process.env` does not exist in the browser. Use the app logger.
- Replacing `window.__REACT_DEVTOOLS_GLOBAL_HOOK__` / `onCommitFiberRoot` — fragile and version-specific. Use React DevTools and its Profiler.

## Remote debugging

A debugger is remote code execution. Rules that do not bend:

- Bind the inspector to `127.0.0.1` only (e.g. `--inspect=127.0.0.1:9229`, `--inspect-brk=127.0.0.1:9229` to pause on start). Reach it through an explicitly approved, authenticated tunnel (SSH `-L`, Tailscale, etc.), never by publishing the port.
- Remote expression evaluation stays disabled in any custom debug server: reject `evaluate` commands outright ("use an approved inspector session"). Do not ship a `Runtime.evaluate` passthrough.
- A custom WebSocket debug server (e.g. inspector 9229, ws 9230, session map, `setBreakpoint`/`heapSnapshot`/`profile` commands) adds attack surface for no benefit. Prefer the standard inspector protocol through the tunnel over inventing a command channel.
- Docker: use a current, supported Node base image, install diagnostic tools (`gdb`, `strace`, `tcpdump`, `chromium`, `vim`) only in a debug image variant, and do **not** `EXPOSE`/publish 9229/9230 to untrusted networks. Set `NODE_OPTIONS=--inspect=127.0.0.1:9229` only for the debug run.
- Remove the tunnel, debug image, and inspector flag when done; record who had access and for how long.

## IDE integration

`.vscode/extensions.json` recommendations: `ms-vscode.vscode-js-debug`, `dbaeumer.vscode-eslint`, `ms-azuretools.vscode-docker`, `humao.rest-client`, `eamodio.gitlens`, `usernamehw.errorlens`, `wayou.vscode-todo-highlight`, `formulahendry.code-runner`. Do not recommend deprecated extensions: `msjsdiag.debugger-for-chrome` (superseded by vscode-js-debug) or the TSLint plugin. Verify each ID still exists before recommending it to a team.

`.vscode/tasks.json` patterns: an npm `debug` script task (`presentation: reveal always, panel dedicated`); a profiling task `node --inspect-brk --cpu-prof --cpu-prof-dir=./profiles ${workspaceFolder}/src/index.js`; a heap task `node --inspect --expose-gc ${workspaceFolder}/scripts/heap-snapshot.js`. `--expose-gc` is for local diagnosis, not a production default.
