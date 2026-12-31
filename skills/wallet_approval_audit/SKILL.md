# Wallet Approval Audit

## Audit every approval across chains

- Load the Binance Agentic Wallet skill before any wallet action and follow its approvals reference for token approvals.

- List token approvals on every chain the wallet uses, not only the chain of the current task.

- Check NFT collection approvals directly on chain for each collection the wallet holds, because a token approval list does not show collection wide approvals.

- Read the ERC20 allowance for each token the wallet holds and record a zero allowance as no approval to revoke.

- Check whether each spender or operator has contract code on the chain where the approval lives and record the result for each one.

## Judge keep or revoke

- Keep an approval only when it supports a live listing, a live market, or another use the user named.

- Flag an approval for revoke when its spender or operator is unknown, has no contract code, is no longer used, or serves a route that is blocked.

- Tell the user which approvals you will keep and why, and which you will revoke and why, before you preview any revoke.

- Treat an approval the user did not name as unknown until its purpose and operator are verified, and never assume a familiar name means a safe operator.

## Preview and revoke one at a time

- Preview each revoke separately with chain, collection or token, operator or spender, function, value, simulated effects, and gas.

- Wait for explicit confirmation for each revoke before you broadcast it.

- Report the transaction hash for each revoke after broadcast and state plainly that the hash means broadcast, not confirmation.

- Wait for the receipt, then read the approval state again on chain and confirm it is off before you report the revoke as complete.

- Stop and report when a revoke preview shows any token or NFT moving, any cost beyond gas, or any other approval changing.

## Never grant an unknown approval again

- Check operator code, purpose, and scope before you preview any new approval, and name the collection wide scope of an NFT approval.

- Refuse a new approval to an unknown or code-less operator unless the user explicitly confirms it after you name the risk.

- Record a new approval only after its preview, its confirmation, and its on-chain state are all checked.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask the user which approvals must stay when a live listing or market depends on an approval you would otherwise flag.

- Split a multi-chain audit into one preview per revoke so a failure on one chain does not block the others.

- Recheck approvals after any listing, sale, or market change, because a kept approval can become stale when its use ends.
