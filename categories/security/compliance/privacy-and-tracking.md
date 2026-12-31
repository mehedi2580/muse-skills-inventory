# Privacy and tracking (C1, C2, C3)

Sources read 2026-12-04 unless a line says otherwise. Not legal advice: see [SKILL.md](SKILL.md).
Analytics consent mechanics live in
data-analytics/site-measurement.md (`awna-product:data-analytics`, its `site-measurement.md`) §4; this file
says what the law asks and how to check it.

## 1. Third-party fonts, CDNs and embeds (C1)

**Why it matters.** A browser that fetches a font, script or image from another company's
server hands that company the visitor's IP address. In the EU an IP address can be personal
data, so the transfer needs a legal basis.

- **LG München I, 20 January 2022, 3 O 17493/20**
  ([judgment](https://www.gesetze-bayern.de/Content/Document/Y-300-Z-GRURRS-B-2022-N-612)):
  a site that loaded Google Fonts from Google's servers passed visitors' dynamic IP addresses to
  Google without consent. The court held the IP address is personal data for the site operator,
  rejected legitimate interest because the fonts can be used without connecting to a Google
  server when the page loads, ordered the site to stop, and awarded €100 in damages under GDPR
  Art. 82 for the plaintiff's loss of control. It relied on German federal case law for the IP
  point, not on the CJEU's *Breyer* ruling that commentary usually cites.
- **CJEU *Breyer*, C-582/14, 19 October 2016**: a dynamic IP address is personal data for a
  site operator that has legal means to identify the visitor through the ISP
  ([press release 112/16](https://curia.europa.eu/jcms/upload/docs/application/pdf/2016-10/cp160112en.pdf);
  the judgment text itself was not reachable).
- **The limit:** LG München I, 30 March 2023, 4 O 13063/22
  ([judgment](https://www.gesetze-bayern.de/Content/Document/Y-300-Z-GRURRS-B-2023-N-6354))
  refused claims from a sender of mass "Google Fonts" letters who used a crawler, as an abuse of
  rights. It left open whether the site itself broke the GDPR. The mass letters are dead; the
  underlying exposure is not.
- **Regulators:** the Bavarian commissioner's guidance for public bodies says externally loaded
  web fonts need valid consent and local hosting is the easy alternative
  ([AKI 42](https://www.datenschutz-bayern.de/datenschutzreform2018/aki42.pdf)). The EDPB's
  [Guidelines 2/2023](https://edpb.europa.eu/system/files/2024-10/edpb_guidelines_202302_technical_scope_art_53_eprivacydirective_v2_en_0.pdf)
  (v2.0, 7 October 2024) say the ePrivacy storage-and-access rule can reach IP-based tracking;
  they don't name fonts or CDNs.

**The pattern.**

- Self-host fonts (an `@fontsource` package or the files in the repo), and set the CSP
  `font-src 'self'` so a regression fails loudly.
- Bundle scripts and styles; no `<script src>` to a public CDN on a production page.
- Embeds (maps, video, social posts) load behind a click-to-load placeholder, or after consent.
- A host or CDN we contract with (Cloudflare, the hosting provider) is a processor: name it in
  the privacy notice. A free third-party service that isn't ours is not.
- **Check:** load the page in a real browser, read
  `performance.getEntriesByType('resource')` and list every host before any click.

## 2. Session replay and keystroke recording (C2)

**Why it matters.** Session replay tools (and some chat widgets) record what visitors type,
click and scroll, often in real time to a vendor. US plaintiffs sue under wiretap laws that need
the consent of every party; the EU treats it as tracking that needs prior consent.

- **California, CIPA Penal Code §631(a)** forbids learning the contents of a communication in
  transit "in any unauthorized manner" without all parties' consent, with a private right of
  action and statutory damages per violation (§637.2). Read through the Assembly Privacy
  Committee's [SB 690 analysis](https://apcp.assembly.ca.gov/system/files/2026-06/sb-690-caballero-apcp-analysis.pdf);
  the statute site refused automated reads, so the text is **unverified at leginfo**.
- ***Javier v. Assurance IQ*** (9th Cir., 31 May 2022, No. 21-16351,
  [memorandum](https://cdn.ca9.uscourts.gov/datastore/memoranda/2022/05/31/21-16351.pdf)), a
  session-recording case: §631(a) needs **prior** consent of all parties; agreeing to a
  privacy policy afterwards doesn't cure it. It is an unpublished memorandum, not binding
  precedent, but plaintiffs cite it widely.
- **SB 690** was signed on 30 September 2026
  ([signing message](https://www.gov.ca.gov/wp-content/uploads/2026/09/SIGN-msg-SB-690.pdf)).
  It ends private suits only under the pen-register section (§638.51) for website and app
  conduct, from 1 January 2027 (per the committee analysis). **It does not touch §631**, the
  section session-replay suits use; the "commercial purpose exemption" in early drafts was
  struck.
- **Pennsylvania (WESCA):** *Popa v. Harriet Carter Gifts*, 52 F.4th 121 (3d Cir. 2022,
  [opinion](https://www2.ca3.uscourts.gov/opinarch/212203p.pdf)) held there is no direct-party
  exception and the interception happens at the visitor's browser.
- **Standing is the main defence so far, not a safe harbour:** *Cook v. GameStop*, 148 F.4th
  153 (3d Cir. 2025, [opinion](https://www2.ca3.uscourts.gov/opinarch/232574p.pdf)) and *Popa
  v. Microsoft* (9th Cir. 26 August 2025, No. 24-14,
  [opinion](https://cdn.ca9.uscourts.gov/datastore/opinions/2025/08/26/24-14.pdf)) dismissed
  replay suits where no sensitive data was captured. Recording a field that holds health,
  financial or personal details removes that defence.
- **Federal Wiretap Act**, [18 U.S.C. §2511(2)(d)](https://www.govinfo.gov/content/pkg/USCODE-2023-title18/html/USCODE-2023-title18-partI-chap119-sec2511.htm):
  one-party consent, unless the interception is for a criminal or tortious purpose.
- **France (CNIL), recommendation adopted 8 October 2026**
  ([PDF](https://cnil.fr/sites/default/files/2026-11/rejeu_session_recommandation.pdf)):
  session replay needs prior consent with no exemption; tools should mask forms, text fields,
  dynamically filled fields and chatbot content by default, mask everything when unconfigured,
  and offer a way to block collection of passwords and bank data.
- No FTC guidance specific to session replay was found (an absence in search, not proof).

**The pattern.** Don't run session replay on a public surface unless there's a decision
recorded for it. If one is approved: load it only after opt-in consent; mask all inputs by
default (allow-list fields to record, never the reverse); exclude checkout, account, health
and message pages entirely; name the vendor and purpose in the privacy notice; set the
shortest retention the vendor allows.

## 3. Cookie consent (C3)

### EU: opt-in before anything non-essential

- **ePrivacy Directive Art. 5(3)**, as replaced by
  [Directive 2009/136/EC](https://publications.europa.eu/resource/celex/32009L0136): storing or
  reading information on the visitor's device needs consent "having been provided with clear and
  comprehensive information", except for transmission or what is "strictly necessary" for the
  service the user asked for. It covers cookies, local storage, pixels and fingerprinting alike.
- **CJEU *Planet49*, C-673/17, 1 October 2019**
  ([judgment](https://publications.europa.eu/resource/celex/62017CJ0673)): a pre-ticked box is not
  valid consent; the rule applies whether or not the data is personal; the information given
  must include how long cookies last and whether third parties can access them.
- **GDPR** ([text](https://publications.europa.eu/resource/celex/32016R0679)): consent is "freely
  given, specific, informed and unambiguous" by "a clear affirmative action" (Art. 4(11)), and
  "It shall be as easy to withdraw as to give consent" (Art. 7(3)).
- **EDPB Cookie Banner Taskforce report**, 17 January 2023
  ([PDF](https://www.edpb.europa.eu/system/files/documents/2023-01/edpb_20230118_report_cookie_banner_taskforce_en.pdf)):
  a vast majority of authorities treat a banner with no reject option on a layer that has an
  accept button as an infringement; a reject link buried in text doesn't count; an alternative
  button made near-unreadable is "manifestly misleading". It is a common position of
  regulators, not a binding rule.

### UK: PECR as amended by the Data (Use and Access) Act 2025

- In force since **5 February 2026** ([SI 2026/82](https://www.legislation.gov.uk/uksi/2026/82/made)).
  The Act's [Schedule 12](https://www.legislation.gov.uk/ukpga/2025/18/schedule/12) adds
  exceptions to the consent rule, including **statistical purposes** (analytics to improve the
  service) and **appearance and functionality**, each only if the user gets clear information and
  "a simple means of objecting, free of charge".
- The [ICO](https://ico.org.uk/for-organisations/direct-marketing-and-privacy-and-electronic-communications/guidance-on-the-use-of-storage-and-access-technologies/what-are-the-exceptions/)
  reads the analytics exception narrowly: aggregate statistics only, no tracking of individual
  visitors, a third-party analytics provider must be a processor, and advertising never
  qualifies. A GA4-style tag with advertising features doesn't fit it.

### United States: opt-out, not opt-in, for most adults

- **California (CCPA as amended by CPRA)** applies to a for-profit business that meets one of
  three thresholds in Civil Code §1798.140(d)(1): annual gross revenue over the CPI-adjusted
  figure ([$26,625,000 from 2025-01-01](https://cppa.ca.gov/regulations/cpi_adjustment.html)),
  buying, selling or sharing the personal information of 100,000 or more consumers or
  households, or making half its revenue from selling or sharing it
  ([statute](https://cppa.ca.gov/pdf/20260101_ccpa_statute.pdf)). Most of our surfaces are
  under all three today; re-check before each launch.
  - If it applies and the business "sells" or "shares" (sharing means disclosing for
    cross-context behavioral advertising, paid or not, §1798.140(ah)), it needs a homepage link
    titled "Do Not Sell or Share My Personal Information" (§1798.135(a)(1)), and must treat an
    opt-out preference signal as a valid opt-out for that browser
    ([11 CCR §7025](https://cppa.ca.gov/regulations/pdf/ccpa_statute_eff_20260101.pdf)) and show
    whether it processed it. The regulation names no product; Global Privacy Control
    (`Sec-GPC: 1`, `navigator.globalPrivacyControl`) is the signal browsers send today.
- **Other states honour a universal opt-out signal** for targeted advertising or sale, each with
  its own applicability threshold: Colorado from 2024-07-01
  ([SB21-190](https://leg.colorado.gov/bill_files/54661/download)), Connecticut from 2025-01-01
  ([AG](https://portal.ct.gov/ag/sections/privacy/the-connecticut-data-privacy-act)), Oregon
  from 2026-01-01 ([DOJ FAQ](https://www.doj.state.or.us/consumer-protection/for-businesses/privacy-law-faqs-for-businesses/),
  which names GPC). Texas and the others were not read.

### The pattern (decline by default)

1. Ship with **no** non-essential cookie, storage key or third-party tag. Many small sites can
   stop here: cookieless, self-hosted analytics, no banner (confirm per market;
   site-measurement.md (`awna-product:data-analytics`, its `site-measurement.md`) §4).
2. If a tag is needed: load nothing until consent. The banner's first layer has **Accept** and
   **Reject** as equal buttons, plus a link to settings; no pre-ticked boxes; the choice is
   stored; a footer link reopens it so withdrawing is as easy as consenting.
3. Read `navigator.globalPrivacyControl` (and the `Sec-GPC` header server-side). When it is
   true, treat the visitor as opted out of sale, sharing and ad tags, and say so on the page.
4. **Check it like a tester:** in a clean browser profile, load the page and record request
   hosts, cookies and storage keys before any click; then after Reject (nothing new may
   appear); then after Accept. Repeat with GPC on.

## 4. The privacy notice (C3)

Every surface that collects personal data (a contact form counts) needs a privacy notice linked
from every page footer and next to the form. Under GDPR
([Art. 13](https://www.legislation.gov.uk/eur/2016/679/article/13/adopted), as adopted) it gives,
when the data is collected: who the controller is and how to reach them, the purposes and legal
basis, the recipients, any transfer outside the EU and its safeguards, how long data is kept,
the visitor's rights (access, erasure, objection, withdrawing consent, complaining to a
regulator) and whether giving the data is required. Planet49 adds cookie lifetimes and
third-party access for any cookie. Where the CCPA applies, its privacy policy has its own
required contents (not read for this skill: read the statute first). California's online privacy-policy law (CalOPPA, Bus. & Prof. Code §22575 and
following) also applies to commercial sites that collect personal information from Californians,
but its text was **not read** (leginfo refused automated reads): read it before relying on any
detail of it.

Write it from the evidence of §1–3 (the hosts, cookies and processors you actually found), not
from a template; a notice that lists a tool the site doesn't run, or misses one it does, is
itself a finding.
