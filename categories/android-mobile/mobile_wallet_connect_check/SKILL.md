# Mobile Wallet Connect Check

## Render the modal the way a phone will

- Render the connect flow at a phone viewport and inspect a screenshot of the open modal before reporting it live, since the failure hides in the open state and a screenshot of the closed page cannot clear it. A passing build and a correct desktop layout prove nothing about the phone layout.

- Render the modal through a portal at the document body, never inside a header or card. An ancestor with backdrop blur, a filter, a transform or will-change becomes the containing block for a fixed element, so the modal positions against that ancestor and can be cut off outside the screen.

- Check the modal stacking order against the header and any sidebar or drawer, and give the modal the highest layer. A modal under a sticky header loses its top options even when it is positioned correctly.

- Size the modal for small screens with a maximum height in dynamic viewport units, its own scrolling and safe area bottom padding. Prefer a bottom sheet on phones and a centred dialog on wider screens.

## Check every wallet deep link against its official format

- Verify each wallet link separately against that wallet's official developer documentation, parameter by parameter. Wallets differ in host, path, required parameters and how the dapp address is encoded, so a format that opens one app proves nothing about the next.

- Include every required parameter the documentation names, such as an action identifier or dapp name where the wallet requires them. A link missing a required parameter commonly falls back to the wallet website instead of opening the installed app, and that fallback is a defect, not a working link.

- Encode the dapp address exactly as the documentation specifies and confirm the encoded value decodes back to the live site address. Test the final built link from the code, not a hand-typed copy of it.

- Keep the routes distinct in the modal and in the report. An injected browser wallet, a WalletConnect session and opening the site inside a wallet app browser are three different paths with different requirements.

- Gate WalletConnect honestly when its project identifier is not configured. Say that route needs setup rather than showing a QR flow that cannot connect, and claim the wallet app routes work only where they were actually tested.

- Confirm disconnect also closes any WalletConnect session, so reconnecting does not silently reuse a stale session.

## Report only what was actually tested

- Name every wallet and layout that could not be tested on a real phone as phone untested in the live report, one by one. Flagging one untested wallet does not cover the others.

- Ask the user to try the phone untested routes and to send a screenshot of anything that looks wrong. Treat that screenshot as the verification result and fix what it shows before claiming the route works.

- Recheck the rendered modal and the corrected link after each fix, then report what changed and what still needs a phone retest. Do not report a fix as confirmed on the phone until the user confirms it there.

## Available connectors

- [GitHub](/opt/hatch/connectors/github/CONNECTOR.md) for reading the site code and pushing an approved fix.

- [Vercel](/opt/hatch/connectors/vercel/CONNECTOR.md) for checking deployments and confirming the live site serves the fixed build.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Keep a short per wallet link table in the project docs with the official documentation address and required parameters for each wallet, so the next wallet added is checked against a source instead of copied from a neighbouring link.

- Add a phone viewport screenshot of the open modal to the build checks for any change that touches the header, shell or modal, since a header style change can break the modal without touching its own code.
