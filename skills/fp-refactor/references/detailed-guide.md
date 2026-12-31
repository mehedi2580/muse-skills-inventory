# Refactoring Imperative Code to fp-ts - Detailed Guide

> Detailed procedure extracted from `SKILL.md`, which defines activation, safety constraints, and limitations. Full before/after code for every pattern lives in the detail files listed at the end; this file is the procedure and the rules that must not be skipped.

These are independent migration sketches for fp-ts 2.x; pin a version supporting the shown combinators and supply the omitted domain types, imports, and adapters. Preserve behavior with tests before changing error contracts. `Either`/`TaskEither` do not catch arbitrary throws in `map` callbacks: wrap throwing boundaries explicitly. Decode external JSON, bound parallel work, and preserve cancellation, authorization, and idempotency around effects.

Watch for silent contract changes hiding in a conversion: adding `encodeURIComponent` to credentials, replacing a mutated object with an immutable copy, or turning a thrown error into a `{ success: false }` result are behavior changes, not refactors. Decide them deliberately and test them.

## Quick Reference: Imperative to fp-ts Mapping

| Imperative Pattern | fp-ts Equivalent |
|---|---|
| `try { } catch { }` | `E.tryCatch()`, `TE.tryCatch()` |
| `throw new Error()` | `E.left()`, `TE.left()` |
| `return value` | `E.right()`, `TE.right()` |
| `if (x === null)` | `O.fromNullable()`, `O.isNone()` |
| `x ?? defaultValue` | `O.getOrElse()` |
| `x?.property` | `O.map()`, `O.flatMap()` |
| `array.map()` | `A.map()` |
| `array.filter()` | `A.filter()` |
| `array.reduce()` | `A.reduce()`, `A.foldMap()` |
| `array.find()` | `A.findFirst()` |
| `array.flatMap()` | `A.flatMap()` |
| `Promise.then()` | `TE.map()`, `TE.flatMap()` |
| `Promise.catch()` | `TE.orElse()`, `TE.mapLeft()` |
| `Promise.all()` | `A.traverse(TE.ApplicativePar)` |
| `async/await` | `TE.flatMap()` chain |
| `new Class(deps)` | `R.asks()`, `RTE.ask()` |
| `for...of` | `A.map()`, `A.reduce()` |
| `while` | Recursion, `unfold()` |

## 1. try-catch to Either / TaskEither

Try-catch leaves errors implicit, untracked by types, and hard to compose. Full sync and async examples (JSON parse + user validation; `fetchUser`/`fetchUserPosts` composed with `TE.Do`/`TE.bind`) are in the error-and-async detail file.

Procedure:

1. Identify the error type first; prefer a typed tagged union (e.g. `NetworkError`/`ParseError`/`ValidationError` with `cause`) over bare `Error` when callers must distinguish failures.
2. Change the return type from `T` to `Either<E, T>` (sync) or `TaskEither<E, T>` (async).
3. Replace `throw` with `E.left(...)` / `TE.left(...)` and `return value` with `E.right(value)` / `TE.right(value)`; delete the try-catch.
4. Update callers to `pipe` + `flatMap` so errors propagate without nested try-catch; handle both cases at the edge with `E.match`.

Boundary wrapping rules:

- Use library parsers that already return `Either` where they exist (`J.parse` from `fp-ts/Json`, then `E.mapLeft` to add context) instead of hand-wrapping `JSON.parse`. Still decode/validate the parsed shape; parsing is not validation.
- Wrap each throwing/rejecting step separately so errors stay attributable: `TE.tryCatch(() => fetch(url), onError)`, then `flatMap` on `response.ok` (`TE.right(response)` vs `TE.left(new Error('HTTP ' + status))`), then a separate `TE.tryCatch(() => response.json(), ...)`, then `TE.fromEither(validate(data))` to lift sync validation into the chain.
- Preserve the original cause in every `tryCatch` error mapper; `() => new Error('Failed')` destroys debugging information.
- Reusable wrappers: `E.tryCatch(f, e => e instanceof Error ? e : new Error(String(e)))` for sync, the `TE.tryCatch` equivalent for async. For Promises, take a factory `() => Promise<A>` so constructing the Task does not start the work.

## 2. Null checks to Option

Convert at system boundaries, compose inside, unwrap at the edge:

1. Find `T | null`, `T | undefined`, and optional properties.
2. Wrap with `O.fromNullable` where the nullable value enters; change return types to `Option<T>`.
3. Replace guard-if chains with `O.map` / `O.flatMap` / `O.filter`; use `O.Do` + `O.bind` when several optional fields must all be present (e.g. username and password for a database URL, with defaults like port `?? 5432` applied inside and `O.getOrElse(() => '')` for the optional auth segment).
4. Lookups return `Option` directly: `A.findFirst(predicate)(users)`, then `O.map(u => u.email)`; chained lookups (`managerId` → manager → email) are `fromNullable` + `flatMap` + `map`.
5. Handle at non-fp boundaries with `O.match`, `O.getOrElse`, or `O.toNullable`.
6. Convert `Option` to `Either` with `E.fromOption(() => new Error(...))` when absence is an error the caller must see (e.g. user not found).

Do not wrap one-off checks: `user?.name ?? 'Unknown'` is clearer than an `Option` round-trip. `Option` earns its keep when operations chain. Full config-URL and find/manager examples are in the option-callbacks-loops detail file.

## 3. Callbacks to Task / TaskEither

- Prefer promise APIs where they exist (`fs/promises`) and wrap each call in `TE.tryCatch` with cause-preserving error mapping; compose with `map`/`flatMap` (read → uppercase → write).
- For callback-only APIs, write one generic adapter: a node-style `(error, result) => void` callback becomes `TaskEither`, mapping error → `Left`, a null result → `Left(new Error('Missing callback result'))`, and a synchronous throw from the wrapped function → `Left`. The adapter assumes callbacks report failures and a non-null result; it provides no cancellation, timeout, or double-callback guard — add those if the API needs them.
- Choose execution explicitly: `A.traverse(TE.ApplicativePar)` runs in parallel, `A.traverse(TE.ApplicativeSeq)` in sequence. Parallel starts every task, a `Left` does not cancel siblings, and the result waits for all of them — bound large inputs.

Full file-processing and adapter code is in the option-callbacks-loops detail file.

## 4. Class-based DI to Reader

Replace constructor injection with an environment record consumed via `ReaderTaskEither`:

1. Define `AppEnv` as an interface of plain functions: sync effects return `void` (logger), async effects return `TaskEither<Error, A>` (repository, email service).
2. Access it with `RTE.ask<AppEnv, Error>()`; derive small helpers (`logInfo` via `RTE.map`, `findUser`/`saveUser`/`sendEmail` via `RTE.flatMapTaskEither`) instead of reaching into the env everywhere.
3. Compose the workflow as a pipe: log → find → branch on null (log the error, then `RTE.left`) → save an immutable updated copy → notify → log. Run it as `updateEmail(id, email)(env)()` and handle the `Either` with `E.match`.
4. Build the real env in one place with adapters that wrap clients in `TE.tryCatch` (e.g. postgres `rows[0] ?? null`, SMTP send). Saving then emailing is not atomic; use an outbox or idempotency keys if retries must not double-send.
5. Test by constructing a fake env that captures logs/saves/sends in arrays and returns `TE.right(...)` stubs; assert on the `Either` and the captured effects.

This trades class hierarchies and DI containers for explicit data flow; it only pays off if the team will maintain it (see §9). Full service, adapters, and test code are in the reader-di detail file.

## 5. Imperative loops to functional operations

- Filter once, then derive each aggregate from the filtered array: `A.filter` in-stock, `A.map` + `A.reduce(0, +)` for totals, `A.reduce` into a record for category counts, `A.filter` + `A.map` for names over a threshold.
- A `foldMap` with a stats monoid (empty + concat, `Record.union` summing counts) computes all aggregates in one traversal after filtering — but it still allocates and concatenates records/arrays and can go quadratic on large collections. It is a composition tool, not an efficiency guarantee.
- Nested loops flatten: `A.flatMap(order => order.items)`, `A.map(item => item.productId)`, `A.uniq(Str.Eq)`; use a `Set` instead for large datasets.
- `while` pagination becomes recursion over `TaskEither`: `go(cursor, accumulated)` fetches a page, ends when `nextCursor === null`, else recurses. Production pagination additionally needs a page/item limit, repeated-cursor detection, deadlines, and cancellation; copying the accumulated array each page grows with total pages.
- Sequence generation: `RA.unfold(start, n => n <= end ? O.some([n, n + 1]) : O.none)`.

Full product-stats, order, and pagination code is in the option-callbacks-loops detail file.

## 6. Promise chains to TaskEither

- `.then` steps become `TE.map`/`TE.flatMap` in a `pipe`; conditionals become `TE.filterOrElse(predicate, () => error)` (e.g. reject cancelled orders before validate → pay → ship); `.catch` recovery becomes `TE.orElse`, logging side effects via `TE.fromIO`.
- `Promise.all` becomes `A.traverse(TE.ApplicativePar)` with the parallel caveats in §3; `ApplicativeSeq` for sequential. Per-item fallback (failure → `null`) or partitioned successes/failures (`TE.bimap` to tag the id, then `A.separate`) run under `T.ApplicativePar` with `TE.match`, since the overall computation no longer fails.
- Racing: `Promise.race` over the invoked tasks, requiring a nonempty tuple; losers keep running unless each operation takes explicit cancellation.
- Fallbacks: `TE.orElse(() => fallback)` is sequential — unlike `Promise.any`, the fallback starts only after the primary fails. Chain several by reducing `orElse` over a nonempty tuple.

Full fetch/order/traverse/race code is in the error-and-async detail file.

## 7. Common Pitfalls

1. **Forgetting to run the Task.** `fetchData()` is still a `Task`; the result needs `await fetchData()()`.
2. **Breaking out with async/await.** Throwing on `Left` inside an async function abandons composition; stay in the pipe with `TE.fromEither` + `TE.flatMap`.
3. **`map` where `flatMap` is needed** produces nested `Either<Error, Either<Error, User>>`.
4. **Losing error information** in `tryCatch` mappers; preserve `cause`, prefer typed tagged errors (§1).
5. **Overusing `fromNullable`** for one-off `?.`/`??` checks (§2).
6. **Ignoring the `Left` case** or casting to `Right`; always handle both, e.g. `E.getOrElse` with a logged default.

Wrong/right code for each is in the pitfalls-adoption detail file.

## 8. Gradual Adoption

1. **Start at the boundaries** — API handlers, database results, file operations, input validation. Internal imperative code can run the task, branch on `E.isRight`, and keep its existing shape (throwing at the edge if that is the current contract).
2. **Build bridge functions** so the two worlds convert explicitly: `unsafeUnwrap` (`E.getOrElseW` that throws), `catchSync`, `fromPromise` (factory form, §1), and `toPromise` (runs the task, throws on `Left`).
3. **Migrate module by module**: pick a module with clear boundaries, use fp-ts types internally, keep the external API unchanged, test thoroughly, then update the external API once internals are stable.
4. **Let types drive it**: change a signature first (`Promise<User | null>` → `TaskEither<UserError, User>`) and let the compiler enumerate the call sites to update.
5. **Tests as documentation**: assert `Right` on success and the specific `Left` tag (e.g. `NotFound`) on failure, so the error contract is executable.

Full bridge, two-phase module, and test code is in the pitfalls-adoption detail file.

## 9. When NOT to Refactor

- **Simple synchronous code** (`formatName`): a `pipe` adds ceremony, not safety.
- **Performance-critical loops** over millions of items: keep the `for` loop. But do not assume fp-ts is slower either — `A.reduce` creates no intermediate mapped/filtered array; benchmark the actual pipeline.
- **Third-party interfaces** (Express middleware): stay imperative at the boundary, run the task, and branch `Left` → error response / `Right` → success response.
- **A team unfamiliar with fp-ts**: forced adoption hurts productivity; familiar async/await they can maintain beats elegant code they cannot.
- **Trivial null checks** and **errors you only log and rethrow**: `?.`/`??` and try-catch already say it; `Option`/`Either` add value only when composition or typed errors are used.
- **Test code**: optimize for readability, not functional style.

Examples for each are in the pitfalls-adoption detail file.

## Summary

Start small (individual functions, boundaries first), be pragmatic about where fp-ts earns its complexity, let the compiler guide the migration, test every conversion against the behavior it replaces, document the patterns your team settles on, and keep checking that the added abstraction pays for itself. The goal is maintainable, type-safe code — not functional programming for its own sake.

## Detail Files

- `~/workspace/custom-skills/fp-refactor/references/error-and-async-examples.md` — full before/after code for try-catch → `Either`/`TaskEither` (§1) and Promise chains, `traverse`, race, and fallbacks (§6). Open when writing or reviewing error/async conversions.
- `~/workspace/custom-skills/fp-refactor/references/option-callbacks-loops-examples.md` — full code for null checks → `Option` (§2), callbacks → `TaskEither` including the generic adapter (§3), and loops, `foldMap`, pagination, `unfold` (§5). Open when converting those patterns.
- `~/workspace/custom-skills/fp-refactor/references/reader-di-examples.md` — full class-DI → `ReaderTaskEither` service, environment adapters, and mock-env test (§4). Open when introducing or testing Reader-based DI.
- `~/workspace/custom-skills/fp-refactor/references/pitfalls-adoption-examples.md` — wrong/right code for the six pitfalls (§7), bridge functions and module-by-module adoption (§8), and when-not-to-refactor examples (§9). Open when reviewing converted code or planning a migration.
