# Complete Code Audit

## Freeze the scope before reading code

- Name the exact branch, commit and base being audited, and verify the branch identity from the remote or the pull request head before reporting it. A branch name recalled from an earlier session can be the old branch, not the pull request branch.

- Separate the named feature or branch scope from the rest of the repository in the findings. Pre-existing issues outside that scope get their own group and never enter a fix list for the named scope without a separate yes.

- State what the audit covers before the findings, including the files or feature paths read and anything not read. A partial read reported as a full audit is how the next question finds the rest.

## Finish one complete pass before the first report

- Read the changed files whole, then follow their callers, state holders and settings paths. A diff alone misses the re-entry, restore and switch paths where most visible bugs live.

- Walk the feature through its full life before reporting anything. Cover first entry, leaving and re-entering, switching away and back, pause and resume, background and reopen, repeat of the same item, fast repeated actions, interrupted gestures, theme or style change, closing or detaching the view, rotation or resize, saved setting migration, accessibility labels and actions, and work that keeps running while hidden.

- Collect every finding from that pass before sending the first report. Reporting the first one or two issues and asking whether to fix them turns the audit into a drip feed the user has to pull out with repeated questions.

- Answer a question about whether anything else exists besides the known list only from a fresh sweep of the current head, because fixes since the last audit change the code being asked about. When no fresh sweep has run, say the list has not been rechecked since the named commit and offer the sweep, instead of answering from the old list that nothing big remains.

## Group findings by evidence, not by confidence

- Put each finding in one group and keep the groups apart in the report. Use confirmed bugs with a code path and a trigger, suspected issues read from code that still need a device or runtime test, pre-existing or out of scope issues, small limits the user may notice, and behaviour that looks wrong but has no fix or is by design.

- Give every numbered finding, confirmed or suspected, the same four parts in the first report, labelled in the user language. Ki dekhba says where it sits and what the user will see, Kokhon hobe gives the exact steps that trigger or test it, the status says confirmed or unconfirmed, and Fix korle ke hobe says what a fix would change. A label alone is not a finding, and a list of labels forces the user to pull the detail out number by number.

- Require the delegated audit back in the exact form the user will read, and put that form in the delegation brief. Each numbered finding returns with the four parts above as labelled lines in the user language, and those lines are relayed as they arrived instead of rewritten into a summary, because the rewrite step is where the detail keeps being lost. When the findings are too many for one readable message, send them as a document or in a few numbered messages in that same turn, so length is handled by format and never by dropping the trigger and evidence.

- Run a pre-send check on the first report before sending it. Count the numbered items and confirm every item carries all four parts and more than one sentence. Any item that fails gets expanded before sending, and a headline list is never sent first with the detail held for a follow-up.

- Write each finding easy first, in the first report. Start with what the user will see on screen, or say plainly that nothing visible changes, then give one concrete example of when it happens, and only then name the internal element, defined by where it sits on screen, or the mechanism. Do not lead with undefined internal terms for layout, scheme, cache, precompute or inter-process work. A later request to explain a number more easily means the first report was not easy enough, so the fix is plainer first wording, not a shorter restatement.

- Give automated reviewer findings your own verdict in the first list, item by item. Say whether each one is real, optional, or has no visible effect, and what the user would actually see, instead of relaying the reviewer headlines and leaving the verdict to a follow-up question. Reviewer praise, a suggestion to extract code, and a missing auto test are not bugs, and they are named optional with that said plainly. Check which reviews already exist on the pull request head before requesting another review, because a check request is read only and a fresh review run can replace the completed one the user is asking about.

- Answer a request for full details, or for one number explained, with those four parts for every item asked about in that reply. Repeating the headline list back is not a details answer, and neither is a one line restatement of the label.

- Verify a settings name and path in the code or interface strings before giving it as a test step. A guessed toggle name sends the user hunting for an option that does not exist, and the finding then cannot be tested at all. When no such setting exists, say the item is untestable that way instead of inventing a path.

- Label a code-read suspicion as unconfirmed every time, including in the headline. No crash found is not the same claim as no issues, and a suspected issue presented as a bug sends the user hunting for something their device may never show.

- Accept device evidence that contradicts a suspicion, withdraw that finding plainly in the first reply, and keep it out of later lists. The screen the user is looking at outranks a path traced in code.

- Keep a status ledger on the original numbering between rounds, with each item marked open, fix pushed and awaiting device test, disproven on device and dropped, or declined by the user. A remaining issues list contains only the open items, never the dropped, declined or already fixed ones, and items are never renumbered. Re-listing disproven items makes the user retest and re-argue findings they already settled.

- Break a latent risk or miscellaneous bucket into its named items with their triggers, or drop it from the list. Examples for such a bucket must be current findings, never items already fixed, because a fixed example reads as a live bug and draws a correction.

- List every small limit by name in the first report, in its own group, with what the user will notice. Never answer a follow-up about remaining issues by revealing a group that was left out of the first list. If a group was omitted, own that omission before listing it.

- Never open an audit report with an assurance that there is no crash or no big issue. A code read cannot prove that, and the assurance reads as a promise the fix round then breaks. Open with the scope searched and the counts per group instead.

- Say there are no more issues only when the complete pass is done and the small limit, suspected and pre-existing groups are already in the list.

## Fix only what the list authorised

- Treat an audit request as read only until the user says to fix. When they say fix all, state in one line which groups that covers before starting, and keep suspected, pre-existing and out of scope items out unless they name those groups.

- State the exact visible change before the user approves a numbered fix, in the answer to what fixing it would do. Name any change to size, distance, speed, timing or feel, and anything that will stop happening, such as an animation no longer running on a fast scroll or a row rising less than before. A fix approved on a benefit alone, with its visible trade-off discovered on the phone afterwards, gets reverted and costs the round. When the trade-off would look or feel worse, say so and let the user decline it there.

- Record the last build or commit the user confirmed working before fixing anything, and treat it as the anchor. Keep fixes in separable groups or commits so one group can be removed without removing the rest, and fix confirmed bugs separately from suspected issues and small limits, which carry the highest regression risk for the least visible gain.

- Never promise that fixing everything will not break the current working state, even when the user states that as their condition. Restate it as the aim, name the anchor you will return to, and say which groups are risky before starting.

- Keep extra issues found while fixing one named bug as new findings to report, not as silent additions to the same fix. Bundling unasked fixes into a push changes behaviour the user never agreed to test.

- Verify the blast radius of a fix in the code before assuring the user it is narrow, such as which cache entries an eviction clears or which screens a shared change reaches. Intent and a builder summary are not evidence of scope. When a builder report shows a wider scope than the user authorised, correct it before pushing or building, not after the build has started.

- After fixing, re-audit the whole original scope plus the fix diff before declaring it clean, and check the result against the original list item by item. Label anything new as introduced by the fix or missed in the first pass, and own a miss plainly instead of presenting it as a fresh discovery.

- Name what still needs a device test after the fixes, with the exact actions to try. A passing build proves the code compiles, not that the visible behaviour is right.

- When a fix round crashes or regresses the app, restore the confirmed working anchor first and report that restoration before proposing anything else. Do not layer further fixes on top of the broken state, and re-apply a removed fix only when the user asks for it again.

## Available connectors

- [GitHub](/opt/hatch/connectors/github/CONNECTOR.md) for reading the branch, pull request head, diff and files changed list that define the audit scope.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Keep the numbered findings list in the project notes between audit rounds, so a re-audit checks the same list instead of starting from memory and rediscovering items as new.

- Split a very large audit by feature path with one agent per path, then merge and deduplicate the findings before the single report. Parallel reading is fine, parallel drip-fed reports are not.
