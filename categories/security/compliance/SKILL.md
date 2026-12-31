---
name: compliance
category: Engineering
description: >
  Pre-launch and per-PR legal checklist for the apps and sites we ship: third-party fonts and
  CDNs, session replay, cookie consent, children and COPPA, commercial email, auto-renewing
  subscriptions, user uploads, accessibility, open-source and font licences, and social posts
  (AI labels, cloned voices, music, endorsements). Use before a site or app goes public, on any
  PR that adds a tracker, script, font, embed, email send, checkout, upload or dependency, and
  before a social-content program starts posting. Not legal advice; it names when to ask a lawyer. Outreach email
  is first-customers; security is security-and-hardening.
---

# Compliance: catch the legal holes a fast build leaves open

Goal: before a site or app reaches the public, and on every PR that changes what it loads,
collects or sells, answer ten yes/no questions with evidence, and know what a "no" means.
Each rule here was read at a primary or official source (a statute, a regulation, a court
ruling, a regulator's page or a licence text) on the date its reference file gives, with a
citation. Where the official site refused automated reads (California's statutes), the reference
file says so and marks the rule unverified there: re-read it before relying on it.

**Step 0, before anything below:** if a `LOCAL.md` sits beside this file, read it now. It holds
the surfaces table (which checks apply to which of our products) and the house rules that come
before this skill's own.

## This is not legal advice

This skill is an engineer's checklist. It finds the common holes and says which law they touch;
it does not say a product is compliant. Laws change, courts disagree, and penalties depend on
facts this checklist never sees. **No penalty figure appears in this skill unless its reference
file read it at the source**, and even those change yearly.

**Ask a lawyer (and record that you did) before:**

- launching anything aimed at children, or learning that children under 13 use it;
- charging money on a recurring basis, or changing how a subscription renews or cancels;
- hosting what users upload for other people to see;
- recording sessions, keystrokes or calls;
- selling to EU or UK customers at any real scale, or any product that handles health,
  financial or biometric data;
- you get a demand letter, a takedown notice you're unsure of, a regulator's letter, or a
  complaint that names a law.

## Where this skill stops

| Need | Go to |
| --- | --- |
| Cold outreach email, calls and texts (CAN-SPAM, GDPR, PECR, CASL, TCPA) | [first-customers](../first-customers/SKILL.md) and its [compliance.md](../first-customers/compliance.md); SMS is integrations/sms-compliance.md (`awna-engineering:integrations`, its `sms-compliance.md`) |
| Analytics consent mechanics, tagging and a pre-consent request check | data-analytics/site-measurement.md (`awna-product:data-analytics`, its `site-measurement.md`) §4 |
| Honest offers, pricing pages, urgency and trial terms | [marketing](../marketing/SKILL.md) and its [pricing-and-offers.md](../marketing/pricing-and-offers.md) |
| Building the banner, forms, focus order and the WCAG mechanics in UI code | frontend (`awna-product:frontend`) (and public-site-checklist.md (`awna-product:frontend`, its `public-site-checklist.md`)); contrast is design-guide (`awna-product:design-guide`) |
| Upload handling, untrusted input, secrets, a new dependency's intake checklist | security-and-hardening (`awna-engineering:security-and-hardening`) |
| Children in playtests (recording, consent) | `game-design` §5 (private) |

## When to run it

- **Pre-launch:** every check that applies, against the live or preview URL **and** the source. Load the
  page in a real browser and list every request host before the visitor does anything; the
  source shows intent, the network shows what ships (a tag gated by an unset env var reads as
  absent on preview and present in production).
- **Per PR:** only the checks whose trigger the diff touches (the *Trigger* column). A PR that
  trips none needs no pass; say so in one line.
- Record the result where the project keeps launch notes: each check as **pass**, **fail**
  (with what was seen), **n/a** (with why) or **unverified** (with what could not be run).

## The checklist

Each question is phrased so **yes is the passing answer**. Detail, sources and the fix pattern
are in the linked reference file.

| # | Check | Trigger in a diff | Reference |
| --- | --- | --- | --- |
| C1 | Does every page load fonts, scripts, styles and images only from our own origin (or a processor we've named in the privacy notice), with nothing fetched from a third party before consent? | a `<link>`/`<script>`/`@import`/`url()` to another host; a font package; an embed (maps, video, social) | [privacy-and-tracking.md](privacy-and-tracking.md) §1 |
| C2 | If any session replay, heatmap, keystroke or chat-transcript tool runs: is it disclosed, consented to **before** it starts, and masking every form field by default? | a replay or heatmap SDK; a chat widget; `addEventListener('keydown'…)` that sends data off the page | [privacy-and-tracking.md](privacy-and-tracking.md) §2 |
| C3 | Do non-essential cookies, local storage and tags stay off until the visitor opts in (where the law requires opt-in), with "reject" as easy as "accept", and is a US opt-out (including Global Privacy Control) honoured where it applies? Is there a privacy notice that says what is collected and who gets it? | an analytics, ad or pixel tag; a new cookie; a new form field that collects personal data | [privacy-and-tracking.md](privacy-and-tracking.md) §3–4 |
| C4 | Is it clear the product is not directed to children under 13, and does it collect nothing from a user who says they are under 13? If it is directed to children, is verifiable parental consent in place before any collection? | a signup or profile form; an age question; content, characters or a game aimed at kids | [children.md](children.md) |
| C5 | Does every commercial email say who sent it, carry a valid postal address and a working unsubscribe that is honoured within 10 business days, with a subject line that matches the body? For bulk sends, are the mailbox providers' one-click unsubscribe headers set? | a newsletter, marketing or lifecycle email; a new email provider; a list import | [email-and-billing.md](email-and-billing.md) §1 |
| C6 | If anything renews automatically: are price, cadence and how to cancel shown next to the buy button, is consent affirmative (no pre-ticked box), and can the customer cancel online as easily as they signed up? | a subscription, free trial that converts, auto-reload, or a cancel flow | [email-and-billing.md](email-and-billing.md) §2 |
| C7 | If users can upload content others can see: do the terms say who owns it and grant us only the licence we need to host it, is there a takedown route, and (US) a DMCA agent registered with the Copyright Office? | an upload field, comments, profiles, galleries, a public share link | [content-and-access.md](content-and-access.md) §1 |
| C8 | Does the UI meet WCAG 2.2 AA on the pages people must use (sign up, buy, contact, the core task), checked with a tool **and** a keyboard-only pass? | any new page, form, modal, colour, image or custom control | [content-and-access.md](content-and-access.md) §2 |
| C9 | Is every dependency, font and asset under a licence that allows our use (closed-source SaaS, redistribution in an app bundle, web embedding), with any notice it requires shipped? | a new package, font, icon set, image, model or copied snippet | [licences.md](licences.md) |
| C10 | For each social post: is realistic AI image, video or voice labelled with the platform's own setting, is every other person's face or voice used with written consent, is the music from the platform's commercial library or licensed, and is any promotion or material connection disclosed in the post itself? | a content program, a posting script or scheduler, an AI video or voice tool, a testimonial or review on a page | [social-posting.md](social-posting.md) |

## What a "no" means

| # | A "no" means | Severity |
| --- | --- | --- |
| C1 | Each visitor's IP address goes to a third party without a legal basis. A Munich court awarded damages (€100) and an injunction for exactly this with Google Fonts in 2022; EU visitors make it a GDPR issue. Fix: self-host. | Fix before launch if any EU visitors are plausible; otherwise next PR |
| C2 | Exposure to wiretap claims (California's CIPA §631, which needs every party's prior consent and was left untouched by 2026's SB 690) and, in the EU, tracking without consent. Capturing sensitive fields removes the standing defence courts have accepted so far. | Block the PR; turn the tool off until consent and masking ship |
| C3 | EU/UK: storage without consent (or, in the UK, without the analytics exception's conditions) breaches the ePrivacy rules. US states with privacy laws, where their thresholds are met: a missing or ignored opt-out, including the browser's opt-out signal. A missing privacy notice fails several laws at once. | Fix before launch |
| C4 | COPPA liability for collecting a child's personal information (a cookie id or IP address counts) without verifiable parental consent; the 2025 amendments have bound since 2026-04-22. The UK code covers under-18s. | Block; ask a lawyer |
| C5 | Each non-compliant commercial email is a separate CAN-SPAM violation with a civil penalty. Separately, Gmail and Yahoo throttle or junk bulk senders without one-click unsubscribe (their rule, not the law's). | Fix before the next send |
| C6 | Federal (ROSCA) and state automatic-renewal law exposure (California, New York, Minnesota and others), plus chargebacks and complaints. The FTC's 2024 "click to cancel" rule was vacated, but ROSCA and the state laws still apply. | Block checkout changes; ask a lawyer before launch |
| C7 | Without a registered agent and a takedown process, we lose the DMCA safe harbour and answer for users' infringement ourselves. | Fix before uploads go public |
| C8 | DOJ says the ADA covers businesses' web offerings, and the EU Accessibility Act covers e-commerce and other services sold to EU consumers (microenterprises exempt). Mainly, people can't use the product. | Fix in the PR that introduced it |
| C9 | A copyleft licence (AGPL above all) may require publishing our source; an unlicensed font or asset is copyright infringement. | Block the dependency until resolved |
| C10 | Platform penalties (an auto label, lost reach or recommendations, muted audio, removal, demonetisation); a deceptive endorsement or a fake review is an FTC Act matter, and someone else's cloned voice can breach their publicity rights. | Hold the post until fixed; ask a lawyer before using anyone else's likeness or voice |

## Running a pass well

- **Evidence, not intent.** A check passes on what a browser actually fetched and stored
  (`performance.getEntriesByType('resource')` hosts, `document.cookie`, `localStorage` keys)
  before any click, and again after accepting and after rejecting consent.
- **Check both the live site and what is about to ship.** A rebuild can fix one hole and add
  another (self-hosted fonts, but an ungated analytics tag).
- **"Unverified" is a valid answer.** A check you could not run stays unverified; never round
  it up to pass.
- **Don't fix during a dry pass.** Report the list; the fixes go through the project's normal
  tracker and lanes.

## Related skills

- [first-customers](../first-customers/SKILL.md): outreach compliance by country and channel.
- [marketing](../marketing/SKILL.md): honest offers, trials and pricing pages (C6's UI).
- frontend (`awna-product:frontend`): building consent, forms and accessible components (C3, C8).
- data-analytics (`awna-product:data-analytics`): consent-first measurement (C3).
- design-assets (`awna-product:design-assets`): making the images and video that C10 checks.
- security-and-hardening (`awna-engineering:security-and-hardening`): upload safety, dependency
  intake (C7, C9).
- `game-design` (private): kid testers and recording (C4).
