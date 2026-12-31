# User uploads and accessibility (C7, C8)

Sources read 2026-12-04. Not legal advice: see [SKILL.md](SKILL.md). Links to law.cornell.edu are
an unofficial reproduction of the US Code and CFR. Safe handling of the
uploaded bytes (type checks, size limits, scanning, storage) is
security-and-hardening (`awna-engineering:security-and-hardening`); this file covers the legal side.

## 1. User uploads (C7)

### United States: the DMCA safe harbour

A service that stores material at a user's direction is not liable for its copyright
infringement **only if** all of these hold
([17 U.S.C. §512](https://www.law.cornell.edu/uscode/text/17/512)):

- It has no actual knowledge of the infringement, and isn't aware of facts that make it
  apparent (§512(c)(1)(A)).
- On a valid notice it "responds expeditiously to remove, or disable access to" the material
  (§512(c)(1)(C)).
- It has a **designated agent** to receive notices, shown on its website where the public can
  find it **and** filed with the Copyright Office (§512(c)(2)).
- It has adopted, reasonably implemented and told users about a policy of terminating repeat
  infringers in appropriate circumstances (§512(i)(1)(A)).

**Registering the agent:** online only, through the
[DMCA Designated Agent Directory](https://www.copyright.gov/dmca-directory/). The fee is "$6 per
designation, amendment, or resubmission"
([FAQ](https://www.copyright.gov/dmca-directory/faq.html)). **A designation expires three years
after registration** unless amended or resubmitted, which starts a new three years
([37 CFR §201.38(c)(4)](https://www.law.cornell.edu/cfr/text/37/201.38)). Put the renewal date
on a calendar the day you register.

**Other content:** [47 U.S.C. §230(c)(1)](https://www.law.cornell.edu/uscode/text/47/230)
generally keeps a service from being treated as the publisher of what its users post. It does
not "limit or expand any law pertaining to intellectual property" (§230(e)(2)), so the DMCA
steps above still matter.

### European Union: the Digital Services Act

Applies from 17 February 2024 to services offered to people in the EU
([Regulation 2022/2065](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065)):

- **Every hosting service, whatever its size,** must let anyone notify it of illegal content
  by electronic means, easily (Art. 16), and must name a single electronic point of contact
  for authorities (Art. 11) and one for users that isn't only automated (Art. 12).
- The micro and small enterprise exemption (Art. 19) covers only the extra duties of online
  platforms in Section 3; it does **not** exempt anyone from Articles 11, 12 or 16. Micro and
  small providers are also exempt from transparency reports (Art. 15(2)).

### Terms of service (practice, not a statute)

No law dictates the ownership clause. The common pattern: **the user keeps ownership** of what
they upload and grants us a non-exclusive, worldwide, royalty-free licence limited to hosting,
displaying, copying and formatting it to run the service, ending when they delete it (except
copies already shared or in backups); the user promises they have the rights to upload it.
Have a lawyer draft or review these terms; don't let a template claim ownership of users' work.

### The pattern

- Before uploads go public: terms with the licence above, an acceptable-use rule, a repeat-
  infringer policy, a takedown form or address on the site, and the DMCA agent registered (US)
  and contact points named (EU).
- A way to remove content fast, and a log of notices and actions taken.

## 2. Accessibility (C8)

### The bar: WCAG 2.2 AA

[WCAG 2.2](https://www.w3.org/TR/WCAG22/) became a W3C Recommendation on 5 October 2023
([announcement](https://www.w3.org/WAI/news/2023-10-05/wcag22rec)); the current dated version
is 12 December 2024. AA conformance is our bar for every surface. The US and EU rules below
point to 2.1 AA today; meeting 2.2 AA covers nearly all of it (2.2 dropped one 2.1 criterion,
4.1.1 Parsing).

### United States: the ADA

- **Businesses (Title III):** the Department of Justice's
  [guidance of 18 March 2022](https://www.ada.gov/resources/web-guidance/) says the ADA's
  requirements apply to all the goods and services public accommodations offer, web included,
  and that DOJ has no regulation setting a technical standard; it calls WCAG helpful guidance.
  Lawsuits and demand letters use WCAG as the yardstick.
- **State and local governments (Title II):** the 2024 rule adopts WCAG 2.1 AA
  ([ada.gov](https://www.ada.gov/resources/2024-03-08-web-rule/),
  [28 CFR §35.200](https://www.law.cornell.edu/cfr/text/28/35.200)). An interim final rule of
  20 April 2026 moved compliance to **26 April 2027** for entities of 50,000 people or more and
  **26 April 2028** for smaller ones and special districts. Relevant only if we build for a
  public body.

### European Union: the European Accessibility Act

- Applies from **28 June 2025** ([Directive 2019/882](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32019L0882),
  Art. 31(2)) to services including **e-commerce**, consumer banking, e-books, electronic
  communications, audiovisual media access and passenger transport (Art. 2(2)).
- **Microenterprises providing services are exempt** (Art. 4(5)): fewer than 10 people **and**
  annual turnover or balance-sheet total of EUR 2 million or less (Art. 3(23)). The exemption
  doesn't cover products.
- Conformity is shown against the harmonised standard EN 301 549. ETSI published a fourth
  edition (v4.1.1) in September 2026; as of 7 September 2026 v3.2.1 remained the legal reference
  ([EU accessibility centre](https://accessible-eu-centre.ec.europa.eu/content-corner/news/european-accessibility-standard-en-301-549-has-been-updated-2026-09-07_en)).
  Check which edition is cited in the Official Journal before relying on either.

### The pattern

- Run an automated checker (axe or Lighthouse) on the must-use pages and fix every error; it
  catches roughly the mechanical part only.
- Do a keyboard-only pass: every control reachable and operable, visible focus, no traps, a
  skip link, modals that return focus.
- Check page titles, one `h1` and a logical heading order, `lang`, labels on every input, alt
  text that says what the image shows, contrast (design-guide), target sizes, and text that
  reflows at 400% zoom.
- Publish an accessibility statement with a contact for problems once the product sells to EU
  consumers or a public body.
- UI mechanics: frontend (`awna-product:frontend`) (its UI/UX reference has the WCAG-AA floor
  for interactive UI); colours: design-guide (`awna-product:design-guide`).
