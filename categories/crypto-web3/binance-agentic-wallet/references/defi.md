# DeFi Commands

Query DeFi protocols, investment opportunities, and the user's DeFi positions. Execute DeFi transactions (deposit, redeem, LP, claim).

> **Sign-in required**: All DeFi commands require an active Agentic Wallet session. If the user is not signed in, ask them to sign in first (`auth signin`) before running any `defi` command.

> **Preview before executing**: Before any state-changing command (`deposit`, `redeem`, `lp-add`, `lp-remove`, `claim`), call `defi preview --action <action> ...` with the same parameters first. Show the estimated fee, balance changes, and any warnings. Proceed only after the user confirms, unless they explicitly ask to skip confirmation.

## Post-trade verification

After a successful state-changing call, backend data is **not** immediately consistent — the change takes time to reflect in later reads.

1. **Set expectations on submit.** A returned `txHash` means only that the transaction was **submitted** — it may still be pending in the mempool, and could still fail on-chain (revert, run out of gas, be dropped). Say something like "submitted; not yet confirmed on-chain. Data may take a moment to update, ask any time to check." Do NOT claim the deposit / redeem / claim is complete, and do NOT verify immediately — that only shows stale data.
2. **First verification = normal query, no `--refresh`.** When the user asks to check, call `defi position` without `--refresh`. Usually the data is already updated.
3. **If still stale**, you MAY call `defi position --refresh` once. Never chain `--refresh` calls — it is **server-side rate-limited**, and refreshes must be spaced **at least several minutes apart**. This is the only sanctioned exception to the "don't pass `--refresh` by default" rule.
4. **On `--refresh` rate-limit errors**: do not surface the raw error; fall back to a regular query, present what is available, and tell the user data may still be syncing and to retry **after a few minutes**.
5. **Never claim "transaction failed" from a stale read.** A `txHash` does not prove on-chain success, and a lagging position query is not evidence of failure. If verification still shows no change, the answer is "syncing — check the block explorer for the tx's on-chain status", not "it failed".

## Display rules (all `defi` commands)

Format the fields below to **exactly 2 decimal places** (round half-up). Keep trailing zeros and the unit; never use scientific notation.

| Field kind | Examples | Render as |
|---|---|---|
| APY / APR (pre-formatted) | `apyDisplay: "4.32%"`, `"212.00%"` | quote `apyDisplay` verbatim |
| TVL (USD) | `tvl: "1187356864"`, `"2851031.25"` | `$1,187,356,864.00`, `$2,851,031.25` |
| USD values | `tokenValue`, `protocolTotalValue`, `deFiTotalValue`, `fdv`, `valueUsd` | `$57.40`, `$1,807.99` |
| Health factor | `healthRate: "1.85"` | `1.85` |
| Ratios / shares (0–1) | `ratio: "0.5"` | `50.00%` |
| Slippage (basis points) | `slippageBps: "100"` | `1.00%` |

- **`apyDisplay` is pre-formatted by the backend** (e.g. `"99.63%"`, `"6,800.00%"`). Quote it **verbatim** — never re-compute, re-round, reformat, or drop the thousands separator.
- **`apyBps` is the numeric APY in basis points** (1 bps = 0.01%): `"9963"` = 99.63%, `"680000"` = 6,800.00%. Use it **only** for sorting, filtering, and comparisons (e.g. "top 3 by APY") — never for display, and do not multiply, divide, or convert it. The raw decimal `apy` field is no longer returned.
- **APY/APR is base APY only** — it excludes earn campaign / promotional APY, so it may differ from the protocol's official website. Mention this if the user asks why.
- **At protocol level (`defi protocol-list`), APY is the MAX across all the protocol's pools** — not every pool yields it. Present it as "max APY" or "up to X%". Per-investment APY: `defi investment-list --defiProtocolId <id>`.
- `apyType` labels the rate `"APY"` (compounded) or `"APR"` (simple); the display string is still `apyDisplay`.
- Token amounts (`tokenAmount`) keep their original precision (8+ decimals); do not force 2 decimals. Numeric IDs (`nftId`, `tickLower`, `tickUpper`, `unlockTime`, chain IDs) are integers; never reformat.

## Query commands

### `defi protocol-list`

List DeFi protocols with TVL and APY metrics.

```bash
baw defi protocol-list [--binanceChainId <id>] [--investType <type>] [--sortField <field>] [--sortDirection <dir>] [--page <n>] [--size <n>] --json
```

All optional: `--binanceChainId` filters by chain (e.g. `56` for BSC); `--investType` is `Earn` or `LiquidityPool`; `--sortField` is `apy` or `tvl` (default `tvl`); `--sortDirection` is `ASC` or `DESC` (default `DESC`); `--page` default `1`; `--size` default `200`, max `200`.

Example: `baw defi protocol-list --binanceChainId 56 --investType Earn --json`

### `defi protocol-info`

Detailed information about one protocol. `--defiProtocolId` is required (e.g. `protocol_abc`).

```bash
baw defi protocol-info --defiProtocolId <defiProtocolId> --json
```

### `defi investment-list`

List investment opportunities. `--investType` (`Earn` or `LiquidityPool`) is required.

```bash
baw defi investment-list --investType <type> [--defiProtocolId <id>] [--contractAddresses <addrs>] [--binanceChainId <id>] [--sortField <field>] [--sortDirection <dir>] [--page <n>] [--size <n>] --json
```

Optional: `--defiProtocolId`; `--contractAddresses` (token contracts, comma-separated, max 2); `--binanceChainId`; `--sortField` `apy` (default) or `tvl`; `--sortDirection` `ASC`/`DESC` (default `DESC`); `--page` default `1`; `--size` default `20`, max `100`.

Example: `baw defi investment-list --investType Earn --defiProtocolId protocol_abc --json`

### `defi investment-info`

Full details for one investment. `--investmentId` is required.

```bash
baw defi investment-info --investmentId <investmentId> --json
```

**`investable`**: `true` → all operations allowed. `false` → product is delisted; you MUST refuse new `deposit` / `lp-add` requests and tell the user it is delisted. Only redeem / lp-remove / claim remain available.

## `defi position`

The user's DeFi positions across all supported protocols, as a hierarchy: **Protocol → Pool → PositionCollection → Position → Token**.

```bash
baw defi position [--address <address>] [--binanceChainId <id>] [--defiProtocolId <id>] [--refresh] --json
```

All optional: `--address` (defaults to the user's wallet), `--binanceChainId`, `--defiProtocolId` (e.g. `protocol_abc`). `--refresh` force-refreshes past the cache and is server rate-limited (space refreshes several minutes apart): **do NOT pass it by default** — only when the user explicitly asks to refresh / sync / reload / get the latest on-chain positions, or per Post-trade verification above.

Examples: `baw defi position --json` · `baw defi position --defiProtocolId protocol_abc --json` · `baw defi position --refresh --json` (explicit refresh only)

### Response structure

```
data
├── deFiTotalValue                 USD total across all protocols
└── deFiProtocolVOList[]           Protocol layer
    ├── binanceChainId / protocolId / defiProtocolId / protocolName
    ├── protocolTotalValue
    ├── healthRiskThresholds       JSON string: health-factor color thresholds (Lending)
    └── poolList[]                 Pool layer
        ├── bnPoolId / poolCa / poolType / poolTemplateCode
        ├── poolDetail             feeTier, spokeName, vaultName, … (varies by poolType)
        └── positionCollectionList[]   PositionCollection layer
            ├── positionCollectionId / positionCollectionTotalValue
            ├── positionCollectionDetail   healthRate (Lending), collectionDisplayName
            └── positionList[]     Position layer
                ├── positionId / underlyingAssetName / underlyingAssetId
                ├── assetType      null / "locked" / "farming"
                ├── investmentIds[]
                ├── positionDetail nftId, tickLower, tickUpper, unlockTime, …
                └── tokenList      Token layer, grouped: supply / borrow / reward (TokenVO[])
```

Field meanings:

- `protocolId` is chain + version unique (e.g. `bsc_protocol_abc`); `defiProtocolId` is the cross-chain protocol group (e.g. `protocol_abc`).
- `poolType`: `Lending` / `Liquidity Pool` / `Farming` / `Locked` / `Yield` / etc. `poolTemplateCode` drives client rendering (e.g. `Concentrated_Liquidity_V3`, `Lending_Hub_Spoke`).
- `positionCollectionDetail.healthRate` is the lending health factor, present only for `poolType=Lending`.
- `positionDetail.tickLower/tickUpper` are LP V3/V4 price-range raw ticks (no auto-conversion); `nftId` is the NFT-based LP position ID.
- `positionDetail.unlockTime` is the lock-end timestamp (seconds) for `Staked_Locked` pools; `unlockTimeReached` is computed server-side — use it directly, do not re-compute from current time.

### Reading the response

| User question | Where to look |
|---|---|
| "What's my total DeFi value?" | `deFiTotalValue` |
| "Which protocols do I use?" | `deFiProtocolVOList[].protocolName` + `protocolTotalValue` |
| "What's my lending health factor?" | `poolType=Lending` → `positionCollectionDetail.healthRate` |
| "Show me my LP positions" | Filter `poolType="Liquidity Pool"`; `positionDetail.nftId` is the NFT ID |
| "Are any of my LPs out of range?" | `positionDetail.active`; `false` = current price outside `tickLower..tickUpper` |
| "What can I claim?" | `tokenList.reward[]` (unclaimed rewards / fees) |
| "What am I borrowing?" | `tokenList.borrow[]` (Lending only) |
| "Is this protocol supported by Binance Wallet?" | Derived insights below |
| "Any redemptions in progress / claimable?" | Derived insights below |

### Derived insights (compute at render time; not in the response)

- **Protocol supported by Binance Wallet**: reuse `defi protocol-list` results **already in the current conversation** — a position's `defiProtocolId` among them means supported. **Do NOT auto-invoke `defi protocol-list` just to check.** If it has not run this session and the user explicitly asks, suggest they run it to get the supported set.
- **Redemption in progress**: `poolType="Staked"` AND `assetType="locked"` AND `positionDetail.unlockTime` set AND `unlockTimeReached=false`. Show `unlockTime` so the user knows when funds become claimable.
- **Claimable redemption**: same, but `unlockTimeReached=true`. Tell the user they can call `defi claim --claimType REDEMPTION ...`.

### Position display

- **Always show contract addresses** alongside token symbols (symbols can be spoofed).
- **Group by `protocolName`** — one `defiProtocolId` may span multiple `protocolId`s.
- **Highlight risk**: any `Lending` collection with `healthRate < 1.5` gets a warning. Don't auto-act.
- **Don't fabricate price-range conversions**: ticks are raw; convert to USD price only if the user explicitly asks.

## State-changing commands

Common to all: `--gasLevel LOW|MEDIUM|HIGH` (default `MEDIUM`), and success returns `{ "success": true, "data": { "txHash": "0x..." } }` (`redeem` may add `redeemDelayDays`). Where `--amount` appears, it is in human-readable units (e.g. `1.5`). Preview first and confirm, per the top of this document; a `txHash` means submitted, not confirmed (see Post-trade verification).

Where `--slippageBps` appears (`lp-add`, `lp-remove`): default `"auto"` = 1% (100 bps); or an integer `1`–`4999` (e.g. `500` = 5%).

### `defi deposit`

Deposit / stake / supply assets to a protocol.

```bash
baw defi deposit --investmentId <id> --tokenAddress <addr> --amount <amount> [--gasLevel <level>] --json
```

`--investmentId` (from `investment-list`), `--tokenAddress`, and `--amount` are required.

Example: `baw defi deposit --investmentId 0e82... --tokenAddress 0x55d398326f99059fF775485246999027B3197955 --amount 1.5 --json`

### `defi redeem`

Redeem / unstake / withdraw assets.

```bash
baw defi redeem --investmentId <id> --tokenAddress <addr> [--amount <amount>] [--ratio <ratio>] [--gasLevel <level>] --json
```

`--investmentId` and `--tokenAddress` are required; exactly one of `--amount` or `--ratio` (`(0, 1]`) must be given — they are mutually exclusive.

**`redeemDelayDays`** (optional `List<String>` in the response): empty/absent → one-shot redeem, funds credit as soon as the tx confirms. Present and non-empty → the protocol imposes a lock-up before funds are claimable. A single value or repeated values mean a fixed wait (e.g. `["7", "7"]` = claimable 7 days after submission); two distinct values are a range (e.g. `["7", "15"]` = somewhere between 7 and 15 days). Tell the user funds will be claimable after that delay and that they must later call `defi claim --claimType REDEMPTION --redemptionId <id> ...` to actually withdraw.

Two-phase flow for delayed protocols (e.g. 7-day unstake): (1) `defi redeem` returns `txHash` + `redeemDelayDays` and the position enters redemption-in-progress (see Derived insights); (2) after the delay it becomes claimable, and the user must explicitly call `defi claim --claimType REDEMPTION --redemptionId <id> ...` to receive the funds. No delay → single-step, no phase 2.

### `defi lp-add`

Add liquidity (create new position or top up existing).

> **You name one token; the wallet debits BOTH.** An LP position needs both pool tokens, but `lp-add` takes only **one** `--tokenAddress` + `--amount`. The wallet does **not** swap the input into the paired token; the user must already hold both tokens in the correct ratio for the chosen price range.

```bash
baw defi lp-add --investmentId <id> --tokenAddress <addr> --amount <amount> [--nftId <id>] [--priceRange <percent>] [--tickLower <tick>] [--tickUpper <tick>] [--slippageBps <bps>] [--gasLevel <level>] --json
```

`--investmentId`, `--tokenAddress`, and `--amount` are required; `--amount` is the amount of the specified token only, not the combined total. Provide exactly one position source: `--nftId` (top up an existing V3/V4 LP NFT), `--priceRange` (new position centered on current pool price; percent, e.g. `5` = ±5%), or `--tickLower`+`--tickUpper` (new position; raw int24, aligned to pool tickSpacing).

### `defi lp-remove`

Remove liquidity from an LP position.

```bash
baw defi lp-remove --investmentId <id> --nftId <id> --ratio <ratio> [--slippageBps <bps>] [--gasLevel <level>] --json
```

`--investmentId`, `--nftId` (LP NFT tokenId), and `--ratio` are required; `--ratio` is `(0, 1]`, and `"1"` removes the full position.

### `defi claim`

Claim LP fees, protocol/investment rewards, or matured redemptions.

```bash
baw defi claim --claimType <type> [--investmentId <id>] [--defiProtocolId <id>] [--nftId <id>] [--redemptionId <id>] [--tokenAddress <addr>] [--gasLevel <level>] [--binanceChainId <id>] --json
```

`--claimType` is required: `REWARD_PROTOCOL` / `REWARD_INVESTMENT` / `LP_FEE` / `REDEMPTION`. Required companions by type: `--investmentId` for `REWARD_INVESTMENT`, `LP_FEE`, and `REDEMPTION`; `--defiProtocolId` for `REWARD_PROTOCOL`; `--nftId` (LP NFT tokenId) for `LP_FEE`; `--redemptionId` for `REDEMPTION` — this is the `positionDetail.positionIndex` returned by `defi position`. Optional: `--tokenAddress` limits the claim to one token; `--binanceChainId` (default `56`) is only needed when `--investmentId` is absent (i.e. `REWARD_PROTOCOL`).

## `defi preview`

Preview a DeFi transaction without broadcasting. Returns estimated gas, balance changes, and warnings.

```bash
baw defi preview --action <action> [--investmentId <id>] [--tokenAddress <addr>] [--amount <amount>] [--ratio <ratio>] [--nftId <id>] [--priceRange <percent>] [--tickLower <tick>] [--tickUpper <tick>] [--slippageBps <bps>] [--claimType <type>] [--defiProtocolId <id>] [--gasLevel <level>] [--binanceChainId <id>] --json
```

`--action` is required: `DEPOSIT` / `REDEEM` / `LP-ADD` / `LP-REMOVE` / `CLAIM`. Other parameters are the same as the corresponding action command above.

Example: `baw defi preview --action DEPOSIT --investmentId 0e82... --tokenAddress 0x55d3... --amount 1.5 --json`

Response fields:

- `balanceChange[]` — per-token expected balance changes. `amount` is signed (**positive = inflow**, **negative = outflow**); `valueUsd` is the **absolute** USD value (always non-negative). Render as before/after balance impact.
- `feeAndContract.estimatedNetworkFee` — estimated network gas; `amount` is in the chain's native gas token (`tokenSymbol`, e.g. BNB).
- `feeAndContract.interactWith.address` — the smart contract the main tx will call. Show it for transparency.
- `warnings[]` — non-blocking pre-flight warnings (e.g. health factor). **Surface ALL warnings before the user confirms.**

## Detail Files

- `~/workspace/custom-skills/binance-agentic-wallet/references/defi-response-examples.md` — example JSON response shapes for `protocol-list`, `protocol-info`, `investment-list`, `investment-info`, `position`, and `preview`. Open with `muse.read` when you need exact response field names or nesting beyond what is described above.
