# Named Scope Change Gate

## Confirm before fixing a reported issue

- Treat a bug report, screenshot, video, check request or understanding question as read only, never as permission to fix. Restate exactly what the user showed first, naming the element itself and not a neighbouring one, the screen, the trigger, the direction or state, and what changes before and after. When any of that is ambiguous, ask and wait for the correction instead of coding the first reading.

- Restate a video or screen recording bug as the exact sequence of actions, not a summary of the symptom. Name what was tapped and whether it was the same item or a different one, whether it was the first attempt or a later one, the timing against any animation or dismissal, whether the app had just opened or was already running, and what should have happened against what did. Do not invent an action the recording does not show to fill a gap. When the user rejects a restatement, stop guessing from the same recording and ask what they did and what should have happened, because a second guessed reading only makes them spell out the sequence themselves.

- Before fixing, enumerate every user action that should produce the result, including the actions where the value the code watches does not change, such as replaying the same item, tapping an item at the same position, or starting the action from a control that leaves the list unchanged. A fix keyed to one change signal passes the reported case and fails each unchanged value case in turn, so the user meets them one build at a time. Include the normal path with no dismissal or edge case, and a cold start first action, in the device test you hand over, because a gate added for the edge case can break the ordinary path it was never tested on.

- Explain how the fix would be done and what stays unchanged, then wait for an explicit fix instruction before editing, delegating or pushing anything. A restatement the user confirms is still not that instruction. If a fix was already started when the user objects, stop it in that turn and say plainly whether anything was pushed.

- Justify any number, limit or threshold you choose at the moment you propose it, in plain words, including what a rounder or larger alternative would change. An unexplained constant reads as arbitrary and the user has to pull the reason out afterwards.

## Name the surface before building

- Write down the exact surface the user named, what stays unchanged and what is excluded, before editing anything. A request to add a feature, update one section or open a pull request for one feature does not authorize neighbouring surfaces.

- Treat an exclusion as a boundary, not as an instruction to empty the result. When the user says not to list what was added, keep the other useful detail and confirm the amount of detail before pushing when the wording could mean either a short note or a full description.

- Show or confirm any addition the user did not name before it becomes visible, such as an icon, a new section or a workflow. Preparing it locally is fine, and publishing it waits for a yes.

- Reconcile code or a specification the user supplies against the behaviour already agreed before implementing it. Name every part of the supplied text that differs from that agreement, such as animating only once, an extra button, or a narrower screen list, and confirm which version wins before coding. Supplied code is a draft to check, not an approved specification, and implementing it whole leaves the user rejecting its built-in choices on the phone.

- List what will be left out before an upstream submission when the fork or branch carries extra work. Naming the excluded readme, credit, version and workflow changes before submitting lets the user correct the boundary while it is still cheap.

## Preserve the default and match the reference

- Add a new style or behaviour as a selectable option with the existing default untouched, unless the user explicitly says to replace the default. Replacing it silently forces the user to ask for the option that should have been there first.

- Inherit exact sizes and spacing from the default or the named reference instead of hardcoding the dimensions of one layout or screenshot. A hardcoded value matches in the layout it came from and drifts in every other layout or theme.

- Check every path that can restyle the new variant, including re-entering the screen, switching back and forth, and colour or animation code that touches the element directly. A hidden thumb, gap or marker that returns on re-entry is a failed match, not a minor glitch.

- When the user names one style, theme, screen or variant only, gate the change to that variant in code and read the diff before pushing to confirm every other variant keeps its exact previous values. Shared slider, colour or layout code makes a one variant instruction change the default and sibling variants too, and the user finding that on the phone is a scope failure. Report the untouched variants by name with the named one.

- Compare the result against the reference and the default side by side before calling it done, and name what could not be tested on a real device. Thickness, gap and end markers are part of the reference, not decoration to approximate.

## Enumerate every surface a feature touches

- List every screen or surface where the named feature should appear before coding, by searching for sibling lists, detail views, home sections, search results, queues and mini or summary views that show the same item. A feature built for the first named list and extended surface by surface after user videos is a scope miss, not a series of new requests.

- State that surface list back with the colour, state and pending behaviour for each surface before building, including what shows while a value is still loading. A pending state that falls back to a wrong colour or a previous item value reads as a blink, and the fallback is part of the design, not an implementation detail.

- When the user asks for separate code per screen, or a shared refactor has already broken one surface while others kept working, write self-contained code for each surface and do not re-share or refactor it without a fresh yes. Confirm that separation in the report for each surface, because the user will ask again if it is left unstated.

- Before recommending where a new setting belongs, list every existing category under the parent screen from the settings definitions and strings, not only the first categories found. Recommending a category while missing the one the user already knows exists sends the placement round in a circle. Show the exact new title and summary wording before pushing when the user asks how it will read.

- Verify each surface independently before reporting the feature done, including the surface that was fixed last and one that was already working. A working queue does not prove a working songs list.

## Gate every public step separately

- Keep a test build as build artifacts until the user confirms the build is good and asks for a release. A successful test build is not permission to publish a release page, tag or store listing.

- Read a workflow for its side effects before running it, including steps that create a release, tag or announcement on their own. Remove or disable an automatic publishing step before a test run, rather than deleting its output afterwards.

- Confirm the release contents before the release build starts, including version, stable or debug, asset variants, credit and notes format. A credit or version discovered missing after the build means building again.

- State the branch before release preparation, README, About or other public copy work, and do that work on the branch the user named for it. A feature branch is right for a feature and wrong for release preparation the user expects on another named branch, and moving finished copy between branches after the fact is the correction this prevents. When the branch is not named, ask once with the prepared scope instead of choosing silently.

- Treat each public step as its own decision, so a yes to building is not a yes to releasing, and a yes to a fork release is not a yes to an upstream pull request. Ask once for the next public step with the prepared details ready.

- Run fork work in this order unless the user names a different one. Push to the fork, build the test artifact, let the user test it on their device, then ask separately before pushing the same change to an upstream pull request. An untested change reaching the upstream pull request removes the user's chance to reject it quietly.

- Name one destination per question and never bundle fork, upstream and build into one yes or no. A brief or vague affirmation to a bundled question covers only the safest first step, the fork test build, and the upstream step still needs its own explicit yes after testing.

- Confirm how a test build will be packaged before building it, including separate downloadable artifacts per needed variant and flavour and no single bundled archive when the user wants the files separate. Building a duplicate flavour the user does not need makes the test download harder to use, not more complete.

- Before submitting any pull request, read and state the base repository, base branch, head repository and head branch exactly as the compare page or API shows them, and submit only when the base repository is the destination the user named. A fork compare page defaults its base to the upstream parent, so a pull request meant for the user fork goes to upstream unless the base is changed and checked. Never submit on that default, and after submitting verify the pull request address owner matches the intended repository before reporting it.

- Treat wait for review as a merge gate, not as keeping a browser open. Open the pull request, report its address, close the browser task in the same turn, and check the review only when the user says to check or merge. The same applies to waiting for CI on a pull request the user will prompt about. Write that stop into the browser brief itself, so the brief says create or open the pull request and stop, and never asks the browser to wait for or poll a review or CI. A merge instruction paired with review needed ends the turn after the pull request is reported, with the merge left for the user prompt.

- Fix automated review findings only inside the named scope of that pull request. A finding in an unrelated file does not ride along because a reviewer raised it. Leave it, report it as out of scope, or put it on its own branch with a separate yes, since the maintainer will flag the unrelated file and the whole submission looks careless.

- Write commit descriptions as bullets saying what changed and why, with nothing pending in them. No review wait, re-review, CI approval, device test or next step status belongs in a commit body, because that status is stale as soon as it is pushed.

- When the user says to start a test build without waiting because they will check it, start it, report the run number and link, and stop there under the deployment_build_status_check start and stop mode. Do not keep a browser task waiting on the build or report its finish unasked.

- Verify the final asset list of a release against the intended list before reporting it done, and remove pre-existing assets the user excluded in the same pass. Publishing the wanted assets does not remove the unwanted ones already sitting on the release.

- Open the finished release page itself before announcing it and check the title, the notes body and the tag together. The title follows the agreed format with no feature suffix added, the notes body is present and in the agreed changelog style rather than empty, and a reused tag or pre-existing release is reported as reused, not as newly created.

- Before reporting any build, deployment or release status, follow the deployment_build_status_check skill for the fresh check of the exact run. Reporting from a browser task card or an earlier handoff is what leaves the user reporting completion and failure first.

## Check the whole submitted text

- Read the full body of a pull request, release note or public page before submitting it, including template sections that were filled in by habit. A section the user never asked for can matter more to them than the feature itself.

- Surface any template section that makes a claim about authorship, process or disclosure before submitting, and follow the saved preference for such sections. Do not let a repository template decide what goes out under the user's name.

- Show the exact wording of any comment or reply that will go out under the user's name before posting it, and post only after they approve that wording. When the user dictates the substance, polish the language without adding claims, praise or offers they did not make, and address the person who can actually act on it rather than whoever commented last.

- Treat an instruction to add a changelog comment as approval of the comment existing, not of its wording. Show the exact short major-only text first, even when the user named the length and topic, because composing and posting in one step leaves them correcting a public comment after it is already up.

- Verify rendered public copy and images on the live page before reporting the update done, including header images, badges and links built from query strings. A raw separator character inside a generated image address breaks the image while the text around it looks fine.

- Report the named change, the unchanged default and the excluded items together, with the link. That one report lets the user see the boundary was kept without opening every file.

## Available connectors

- [GitHub](/opt/hatch/connectors/github/CONNECTOR.md) for reading pull request bodies and diffs, checking workflow side effects and confirming release assets before publishing.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Keep a short scope line in the project notes for each active fork, naming the default that must stay, the test artifact route and the public steps that need a fresh yes, so the boundary survives between sessions.
