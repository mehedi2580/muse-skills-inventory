# Agent ID Exclusive Token Launches → On-Chain Trade

> **One thing only: taking an Agent ID exclusive token (Open Four `AgentIdExclusive`) from discovery to buy/sell.**
> Read when the user mentions **Agent ID 专属内盘 / Agent ID exclusive**. Uses `meme-rush` (discovery),
> `binance-agentic-wallet` (execution), and `scripts/agent-id-exclusive-token-launches.mjs` (pre-migration on-chain
> checks/quote/calldata). Other launchpads/rankings/filters/fields: `meme-rush` `SKILL.md` + `references/cli.md`.

## 1. Rules, stages, and the buy cap

A sub-type under Open Four (`protocol=2004`): **anyone can launch, but on the bonding curve only Agent ID holders can
buy.** Find via `meme-rush`, take `contractAddress`, and check the stage on-chain right before every trade (section 4):

| Stage | Route |
|---|---|
| Not migrated (inner/bonding curve, incl. Finalizing `rankType:20`, `migrateStatus: 0`) | Script quote/build → Developer Mode `contract-call preview` → `execute` |
| Migrated to DEX (outer, `rankType:30`, `migrateStatus: 1`) | `baw market-order`, any DEX token; anyone can buy/sell |
| Migrating | Neither route works; tell the user to wait |

| Who | Launch | Buy before migration | Sell before migration | After migration |
|---|---|---|---|---|
| Address holding an Agent ID | ✅ | ✅ | ✅ | ✅ buy and sell |
| Issuer without an Agent ID | ✅ | ❌ | ✅ (its own token) | ✅ buy and sell |
| Any other address without an Agent ID | ✅ | ❌ | ❌ | ✅ buy and sell |

These rules are from the product team; as of 2026-12-15 no live token exists to verify them on-chain — a rejection
error is the source of truth.

Four.meme's `openfour.meme.AgentIdExclusive` is at present the only officially verified implementation, and the one
this file describes. Similar claims elsewhere are unverified — do not assume these rules carry over or present such a
token as Agent ID exclusive on marketing alone; say what has/has not been verified rather than ruling it out.

**Buy cap (pre-migration only): 1% of max supply** — max is fixed **1,000,000,000**, so **10,000,000/address** on
current holding. No cap after migration.

- **Remaining allowance = 10,000,000 − current holding**, from
  `baw wallet balance --tokenAddress <contractAddress> --binanceChainId 56 --json` (`balance`). With `--tokenAddress`
  (CLI ≥ 1.12.0) low-value/unpriced tokens are not hidden; **absent from the result = holding `0`** (only zero balances
  are omitted). Never query without `--tokenAddress` — unpriced tokens are then hidden, overstating the allowance.
  Holding is **unknown** only if the query fails (error, not signed in) or on CLI < 1.12.0 (hides < $0.01 even with
  `--tokenAddress`; absent = unknown, not `0`).
- **Excess is not charged**: the quote stops at the cap — budget buys spend only the allowed cost (Core refunds unspent
  BNB **in BNB, same transaction**), token-amount buys are clipped. Flags `estimate.budgetNotFullyUsed` /
  `tokenAmountClipped` — tell the user before confirming. At cap: `NOT_EXECUTABLE` / `HOLDING_CAP_REACHED`.

## 2. Prerequisites

| Need | How to check | If missing |
|---|---|---|
| `meme-rush` skill | `node <meme-rush-dir>/scripts/cli.mjs --help` | Install from https://github.com/binance/binance-skills-hub |
| Wallet signed in | `baw wallet status --json` | See [authentication.md](authentication.md) |
| **Wallet holds an Agent ID** | `baw wallet agent-id --json` | No pre-migration buying without one; claim first ([how](https://web3.binance.com/en/dev-docs/products/agentic-wallet/ai-pro#came-from-the-agent-id-campaign)) |
| Payment-token balance on BSC | `baw wallet balance --binanceChainId 56 --json` | Tell the user to top up or swap first |
| Node.js ≥ 22 (for the script) | `node --version` | Install Node.js 22+; the script has no other dependencies |
| Wallet's BSC address | `baw wallet address --json` → the entry with `binanceChainId` `"56"` | — |
| **Developer Mode on** (pre-migration) | `baw wallet settings --json` → `devMode.enabled: true`, `expiresAt` future; check up front with sign-in | Binance App → Agentic Wallet management → Settings → Developer Mode → confirm Risk Warning → approve signature ([external-sign.md](external-sign.md#enabling-developer-mode)). No `contract-call preview` while off |

Developer Mode has its own limit (`devMode.dailyLimit` USDT, used `developerModeQuotaUsed`), separate from the swap
`dailyLimit`; exceeding it is rejected with `351807`. Only the user can change it, manually in the Binance App
(Agentic Wallet management → Settings; [wallet-setting.md](wallet-setting.md#changing-settings)), not via CLI. Show the
raw error and used/limit, ask them to raise it, then preview again.

**The gate is on trading, not launching.** Pre-check `baw wallet agent-id --json`
([agent-id-claim-status.md](agent-id-claim-status.md)): `claimed: true` = holds an Agent ID. If `false`, say one is
needed to buy on the bonding curve — but the quote is the source of truth, so you may still try: **on `NO_AGENT_ID`
rejection show the raw error, explain it is the entitlement gate (not balance/network)**, and mention post-migration
buying.

**Selling before migration:** only holders and the issuer can sell. A user who is neither must wait for migration or
get an Agent ID — tell them so; do not attempt it and report a generic failure. Check `agent-id` first; if rejected
anyway, show the raw error.

## 3. Find the token and read its row

BSC only: **`chainId` always `"56"`**. Select with `tokenVersionFilter` and **always `protocol:[2004]` alongside**
(else other protocols leak in). Presets: `meme-rush` `SKILL.md` ("Preset: Agent ID exclusive launches").

```bash
node <meme-rush-dir>/scripts/cli.mjs meme-rush '{"chainId":"56","rankType":<10|20|30>,"protocol":[2004],"tokenVersionFilter":{"2004":["openfour.meme.AgentIdExclusive"]},"limit":50}'
```

`rankType` (no default; from the user's phrasing): `10` New ("just launched"), `20` Finalizing ("bonding curve",
"about to migrate"), `30` Migrated ("already on a DEX").

- **This is not `exclusive: 1`** — that is the unrelated "Binance exclusive" flag and returns entirely different tokens.
- **`openfour.meme.AgentIdExclusive` must match exactly.** A misspelling is not an error — it returns an empty list.
- **An empty list is not a failure** (until the feature goes live it is the correct, expected result). Say so plainly;
  **do not quietly substitute another sub-type**. For other Open Four tokens, drop `tokenVersionFilter`, query
  `protocol:[2004]` alone, and state those are no longer Agent ID exclusive.
- **`limit` is capped at 100**; larger values still return 100 rows.

To trade you need only `chainId` (`"56"`) and `contractAddress`; **`symbol` is not unique** (batch launches reuse
names) — never match by name. **Never present `null` as reassuring**: say "unknown"/"not evaluated" (`taxRate*` `null`
≠ `0%`/"low tax"). Other fields (`progress`, `netBuy`, `devPosition`, `icon`, …): detail file; complete list:
`meme-rush` `references/cli.md`.

## 4. Quote, confirm, trade

### Check the stage on-chain

Run `info` right before trading (it may have migrated since listing); also standalone for "is it Agent ID exclusive /
inner (内盘) or outer (外盘)?"

```bash
node <skill-dir>/scripts/agent-id-exclusive-token-launches.mjs info '{"token":"<contractAddress>","wallet":"<bscAddress>"}'
```

`data.isAgentIdExclusive`, `data.market` (`inner` / `outer`), `data.curve` (phase, raise progress, remaining supply)
and `data.route` decide what to do:

| `route` | Meaning | Do this |
|---|---|---|
| `contract-call` | Agent ID exclusive, on the bonding curve (`Trading`) | "Before migration: buy/sell" below |
| `market-order` | Migrated (`market: outer`), or not an Agent ID exclusive token | "After migration" below. **Do not** use the script or `contract-call` |
| `wait` | Migration in progress | Trading is paused while it migrates; re-run `info` later. Do not fall back to anything |
| `unavailable` | Paused, preset inactive, or not yet / no longer tradable | Tell the user it is not tradable now, with `curve.phase` / `curve.paused` |
| `unsupported` | Not managed by the current Core | This flow does not apply. Re-check the address with the user |

If `route` disagrees with the `meme-rush` row's `migrateStatus`, trust `route` (it is the chain) and say the listing
is stale.

**When `route` is `contract-call`, check Developer Mode now** — before the audit and the quote (`baw wallet settings
--json`; section 2). Continue only after it shows on. Do not switch to `market-order` instead.

### When the user did not say "Agent ID"

Before a BSC market/limit order (`56`), check the token address (`toToken` buy, `fromToken` sell): **run `info` only
if it ends `4444`/`ffff`** (case-insensitive Four.meme/Open Four vanity suffix; every `meme-rush` Open Four token has
one). Other addresses: never. Run **in parallel with** audit + `market-order quote`:

| Result | Do this |
|---|---|
| `route: "contract-call"` | Tell the user in one line ("this is an Agent ID exclusive token on the bonding curve, so it trades through Developer Mode"), continue with this file from the Developer Mode check, and do not place the market/limit order |
| `route: "wait"`, or `"unavailable"` with `isAgentIdExclusive: true` | Cannot be traded now — migrating, or paused (see `curve.phase` / `curve.paused`). Tell the user; do not place the order |
| `route: "market-order"` or `"unsupported"`, or `"unavailable"` with `isAgentIdExclusive: false` | Not this flow. Continue the normal order **without mentioning Agent ID or this check** |
| `success: false` (e.g. `RPC_UNAVAILABLE`) | Continue the normal flow |

Discard the parallel quote if the result is `contract-call` or the token cannot be traded now. If the check failed
and the order then fails, run `info` once more before reporting. Cost: zero without the suffix/other chains; else one
read-only call (~1.5 s) in parallel. Once per token per conversation unless asked again later (it may migrate).

### Audit, confirmation, payment token

Run the swap security pre-check in [security.md §1](security.md#1-swap-security-pre-check) as usual. For these
launches **you may offer to skip it — ask, never skip on your own** ("This is an Agent ID exclusive launch. Do you want
to skip the token security audit for this trade?"). Offer only for a `meme-rush` row with `chainId` `56`, `protocol`
`2004`, `tokenVersion` `openfour.meme.AgentIdExclusive` — not on the user's description/parameters alone. If they
agree, the confirmation must state **no token security audit was performed**; unclear answer → run it. The gate
restricts **who may trade**, not issuer vetting; the skip never generalises to other launchpads.

Explicit trade confirmation is separate and never skipped; **a buy confirmation must mention the selling restriction**
(holders/issuer only until migration). Payment token unnamed: pick a held token with sufficient balance, no separate
question; none suitable → top up/swap first. Pre-migration the script accepts **BNB** (default) or the quote asset
(`data.quote.address`); anything else swaps to BNB first, own confirmation.

### Slippage (both directions, before migration)

Default **20%**, user-changeable via `slippageBps` (integer basis points, percent × 100: 20% → `2000`, 5% → `500`);
use the user's value if named, else `2000` (curve prices move fast; tight defaults fail often). **State
`slippagePercent` at every quote and confirmation**, whether default, and that they can change it — by re-running
`quote-buy`/`quote-sell` + preview, never editing `tx`. **Never raise silently to force a fill**: on slippage failure
(`CoreErrSlippage`, preview `351805`, `reverted` receipt) say it was too low, suggest higher, re-quote at their value.

The script writes the bound into the calldata and Core enforces it on-chain; a trade outside it reverts with
`CoreErrSlippage` and nothing is traded:

| Mode | Bound in the transaction | Tell the user |
|---|---|---|
| Buy by budget (`amount`) | `minTokenOut = estimate.tokenAmount × (1 − slippage)`; spend never exceeds `amount` | "You receive at least `minTokenOut`" |
| Buy by token amount (`tokenAmount`) | `pay.maxPay = estimate.userPays × (1 + slippage)`; exactly `estimate.tokenAmount` is bought, unused part refunded in the same transaction | "You pay at most `pay.maxPay`" |
| Sell (`quote-sell`) | `minReceive = estimate.userReceives × (1 − slippage)` | "You receive at least `minReceive`" |

The quote prices this wallet's own size at the current block; slippage only covers trades landing before execution.
Explain it plainly with this trade's numbers, at quote and confirmation: (1) worst case allowed; (2) trade-off —
higher fills easier on a busy curve at a worse worst price, lower protects price but fails more often; (3) failure
cost — failed quote/preview spends nothing, an on-chain slippage revert trades nothing but costs gas. Templates: detail
file.

### Before migration: buy (Developer Mode)

Only when `info` returned `route: "contract-call"`.

**1. Quote and build.** Pick the mode from the user's wording — "spend 0.05 BNB" → `amount`; "buy 1,000,000 XYZ" →
`tokenAmount`. Both are human-readable decimal strings, never wei: `amount` is the most to spend in the pay token (BNB
unless `payToken` says otherwise); `tokenAmount` is the number of tokens to buy.

```bash
node <skill-dir>/scripts/agent-id-exclusive-token-launches.mjs quote-buy '{"token":"<contractAddress>","wallet":"<bscAddress>","amount":"0.05"}'
node <skill-dir>/scripts/agent-id-exclusive-token-launches.mjs quote-buy '{"token":"<contractAddress>","wallet":"<bscAddress>","tokenAmount":"1000000","slippageBps":500}'
```

Read the result first (fields: detail file): `success: false` → handle the error, never hand-build instead; show the
quote with slippage explained; `pay.sufficient: false` → wallet lacks `pay.maxPay`, offer smaller;
`budgetNotFullyUsed`/`tokenAmountClipped` → cap/supply limits the buy, say so before confirming;
`simulation.ok: false` → would revert, show `simulation.error.reason` (`CoreErrSlippage`: suggest higher slippage);
`approveTx` present (quote-asset payment) → preview/confirm/execute it, wait `receipt` → `success`, re-run `quote-buy`.

**2. Preview** via `data.tx.previewCommand` (`baw contract-call preview --binanceChainId 56 --from <tx.from> --to
<tx.to> --value <tx.value> --inputData <tx.inputData> --json`). `tx.value` is wei; pass `to`/`value`/`inputData`
unchanged; no `--gasLimit` unless asked. Semantics: [external-sign.md](external-sign.md#contract-call-preview).

**3. Confirm — one combined message.** Token symbol **and** full `contractAddress`; spend (`pay.maxPay`, expected
`estimate.userPays`); receive (`estimate.tokenAmount`, and `minTokenOut` for a budget buy); fee (`estimate.totalFee`);
slippage explained (value, whether default 20%, worst case, trade-off, changeable); any cap note; the selling
restriction; audit status; and from the preview the balance changes, every `risks.riskDetails` `title` +
`description`, flagged `risks.addresses`, and whether `requireConfirmation` is `true`.

**4. Execute** on a clear "yes": `baw contract-call execute --requestId <requestId from the preview> --json`. If
execute reports the preview expired, re-run `quote-buy`, preview again, and re-confirm. Then track it (section 5).

### Before migration: sell (Developer Mode)

Only `route: "contract-call"`, holders/issuer (`wallet.isIssuer`) only. `amount` = **tokens to sell** or `"all"`, not
BNB; proceeds in `receive` (BNB default); slippage as for buys.

```bash
node <skill-dir>/scripts/agent-id-exclusive-token-launches.mjs quote-sell '{"token":"<contractAddress>","wallet":"<bscAddress>","amount":"1000000"}'
node <skill-dir>/scripts/agent-id-exclusive-token-launches.mjs quote-sell '{"token":"<contractAddress>","wallet":"<bscAddress>","amount":"all","slippageBps":500}'
```

Selling takes one or two transactions:

1. **Approval, only when `approveTx` is not `null`.** It approves exactly the sell amount (not unlimited) to Core
   (`contracts.core`). Tell the user up front, run `approveTx.previewCommand`, confirm, execute, wait for its
   `receipt` → `success`.
2. **Sell.** Re-run `quote-sell` after the approval is mined, then preview → one combined confirmation (amount sold,
   `estimate.userReceives` and `minReceive` in `receive`, fee, slippage, preview risks) → execute → track (section 5).

### After migration: market order

When `info` returns `route: "market-order"` the token trades like any DEX token: no Agent ID gate, no cap.

```bash
baw market-order quote --fromTokenQty 0.05 --fromToken 0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE --toToken <contractAddress> --binanceChainId 56 --json
```

Show the quote (expected output, price impact, fees), then on explicit confirmation run the same command with `swap`
instead of `quote`. Full syntax, slippage, MEV and gas options: [market-order.md](market-order.md).

## 5. Confirm and track

**Before migration.** `execute` only submits — no success until the receipt says so. `BROADCASTED`+`txHash`: run
`receipt` to `success`/`reverted`. `PENDING_CONFIRMATION`: user approves in the App; find the hash via
`baw wallet tx-history --type pending --json` (or `--binanceChainId 56`), then `receipt`.

```bash
node <skill-dir>/scripts/agent-id-exclusive-token-launches.mjs receipt '{"txHash":"<txHash>"}'
baw wallet balance --tokenAddress <contractAddress> --binanceChainId 56 --json   # resulting balance
```

Report `success` as `trades[].tokenAmount` received + `traderQuoteAmount` paid + `txHash` (unspent BNB refunded in-tx);
`reverted` as failed, nothing traded, gas spent, re-run `info`; `pending` after ~30 s as still processing
([speedup-cancel.md](speedup-cancel.md) if stuck).

**After migration.** `success: true` + `orderId` means **submitted**, not filled. Poll
`baw market-order list --orderId <orderId> --json` to `FINISHED`/`FAILED` (mandatory, [market-order.md](market-order.md)),
then check balance. `FINISHED`: success + `txHash` + received; `FAILED`: failed (`txHash` may be `null`); `PENDING`
after ~30 s: still processing. Rejected swap: show the CLI error verbatim.

**Partial fill (`FINISHED`, valid non-empty `refund`).** Never plain "success" — report spent (`fromTokenQty`
`fromTokenName`, already actual after refund; do not subtract it), received (`toTokenActualQty` `toTokenName`), and
refunded (each `refund[].amount`/`symbol`, symbols exactly as returned). Never attribute it to the 1% cap (none after
migration). **No `refund` field does not prove a full fill** (omitted when data is missing/unparsable) — report the
received amount, claim no full fill. See "Partial fill and `refund`" in [market-order.md](market-order.md).

## 6. Errors

Show the raw error, act per the detail error table; never hand-edit calldata or switch route silently. Key ones:
`NO_AGENT_ID`, `HOLDING_CAP_REACHED`, `CoreErrSlippage` (suggest higher, never raise silently), Dev Mode off/expired
`351801`/`351802` (enable in App; no pre-migration `market-order` fallback), `351807` daily limit, preview `351803`
`AGENT_DEV_MODE_RISK_BLOCKED` — do **not** execute, show `blockReason`, stop.

## Detail Files

- [agent-id-exclusive-fields-pitfalls-examples.md](agent-id-exclusive-fields-pitfalls-examples.md) — how to read each
  `meme-rush` row field, slippage explanation templates, the worked example, and the full pitfalls table. Open with
  `muse.read` when reporting a row, wording a slippage explanation, or checking a pitfall.
- [agent-id-exclusive-script-and-errors.md](agent-id-exclusive-script-and-errors.md) — script commands, parameters,
  units, output fields and internals, and the full error table. Open with `muse.read` for any script field or error
  code not covered above.
