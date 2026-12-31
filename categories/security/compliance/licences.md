# Open-source and font licences (C9)

Sources read 2026-12-04. Not legal advice: see [SKILL.md](SKILL.md). Whether a new dependency
is safe and needed is the intake checklist in
security-and-hardening (`awna-engineering:security-and-hardening`); this file is whether its licence
lets us use it the way we plan to.

## 1. Code: what triggers copyleft

- **GPL v3 triggers on conveying a copy.** "Mere interaction with a user through a computer
  network, with no transfer of a copy, is not conveying"
  ([GPL v3](https://www.gnu.org/licenses/gpl-3.0.html), §0), and the licence affirms unlimited
  permission to run the unmodified program. The GPL FAQ confirms a modified version may be used
  privately without releasing it
  ([#UnreleasedMods](https://www.gnu.org/licenses/gpl-faq.html#UnreleasedMods)).
- **So it matters where the code runs.** On our server only: GPL code doesn't force a release.
  Shipped to the user (an iOS app, a desktop app, a downloadable CLI, and arguably a JavaScript
  bundle delivered to the browser): that is conveying, and a GPL component can require offering the
  source of the combined work. The FSF holds that linking, "statically or dynamically", makes a
  combined work ([#GPLStaticVsDynamic](https://www.gnu.org/licenses/gpl-faq.html#GPLStaticVsDynamic)).
- **AGPL v3 closes the server gap**, but only for modified versions: "if you modify the
  Program, your modified version must prominently offer all users interacting with it remotely
  through a computer network … an opportunity to receive the Corresponding Source"
  ([AGPL v3](https://www.gnu.org/licenses/agpl-3.0.html), §13). Running unmodified AGPL software
  as a separate service (a database, a tool) is a different case from patching it or building
  it into our product; ask before either.

**This skill's rule:** permissive licences (MIT, BSD, ISC, Apache-2.0) are fine with their
notices kept. Any GPL, LGPL, AGPL, SSPL, BUSL or "source-available" licence, or no licence at
all, stops the PR until the project owner decides, with a note on where the code runs and whether we modify
it. An unlicensed snippet copied from the web is "no licence".

**Check:** `pnpm licenses ls` (or the ecosystem's equivalent) on every lockfile change; read
the package's own `LICENSE` file, not only the registry's field, and keep the notices the
licence requires in the shipped artifact (an app's "Acknowledgements" screen, a
`THIRD-PARTY-NOTICES` file).

## 2. Fonts

- **SIL Open Font License 1.1** ([text](https://openfontlicense.org/open-font-license-official-text/)):
  fonts "can be bundled, embedded, redistributed and/or sold with any software". Conditions:
  a font may not "be sold by itself" (condition 1); a modified version may not use a Reserved
  Font Name without written permission (condition 3). The
  [OFL FAQ](https://openfontlicense.org/ofl-faq/) says web use through `@font-face` is fine
  (Q2.1). Subsetting or converting format is normally a modification (Q2.6, Q2.2), so a
  subsetted font shouldn't carry a Reserved Font Name; self-hosting an unmodified `woff2` from
  a package like `@fontsource` avoids the question.
- **Google Fonts** are under the OFL, Apache-2.0 or the Ubuntu Font Licence, and may be used
  commercially ([FAQ](https://fonts.google.com/faq)). Google's own
  [privacy section](https://fonts.google.com/faq#privacy) says each request from its servers
  sends Google the visitor's IP address, the requested URL and HTTP headers including the user
  agent and referer, and that when the font is served from the site's own servers, Google
  receives nothing. Self-host (privacy-and-tracking §1).
- **Commercial fonts** come with per-use licences. Examples read: Monotype's webfont licence
  allows a single domain and prepaid pageviews valid for one year, and agencies "may not share
  a single webfont license across multiple websites"
  ([Monotype](https://foundrysupport.monotype.com/hc/en-us/articles/10839926029588-Webfont-License));
  Adobe Fonts can't be self-hosted (they load from Adobe, so C1 applies) though web projects
  have no pageview cap ([Adobe](https://helpx.adobe.com/fonts/web/font-licensing/webfont-licensing.html)).
  A desktop licence doesn't cover the web, an app bundle or a client's site; check the licence
  for each use before a commercial font enters a repo.

## 3. Images, icons and other assets

Stock photos, icon sets, illustrations, music and AI-generated assets each carry their own
terms. Keep the source and licence of every asset beside it (a `PROVENANCE.md` or front matter),
and never commit a licensed file that the licence says stays private. Bundling assets into files
we send to others is redistribution (the `mockups` skill's licences step, where you have it).
