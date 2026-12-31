# Commercial email and auto-renewal (C5, C6)

Sources read 2026-12-04 unless a line says otherwise. Links to law.cornell.edu are an unofficial
reproduction; the statute quotes here were re-read at govinfo.gov, the CFR ones were not. Not legal advice: see [SKILL.md](SKILL.md).
Cold outreach (first contact with people who never signed up) is
[first-customers/compliance.md](../first-customers/compliance.md); this file covers email to
people who did sign up, and money that renews.

## 1. Commercial email (C5)

### The law: CAN-SPAM (United States)

CAN-SPAM applies to commercial email, business recipients included. A message whose primary
purpose is transactional or relationship (a receipt, an account notice) "may not contain false
or misleading routing information, but is otherwise exempt from most provisions"
([FTC compliance guide](https://www.ftc.gov/business-guidance/resources/can-spam-act-compliance-guide-business)).

| Rule | Source |
| --- | --- |
| A "valid physical postal address of the sender" in every commercial message | [15 U.S.C. §7704(a)(5)(A)(iii)](https://www.govinfo.gov/content/pkg/USCODE-2023-title15/html/USCODE-2023-title15-chap103-sec7704.htm) |
| The address may be a street address, a PO box the sender has registered with USPS, or a private mailbox registered with a commercial mail agency under USPS rules | [16 CFR 316.2(p)](https://www.law.cornell.edu/cfr/text/16/316.2) |
| A working opt-out; it must keep working for at least 30 days after the send | §7704(a)(3)(A)(ii) |
| Honour an opt-out within 10 business days of receiving it | §7704(a)(4)(A)(i) |
| Opting out costs nothing and needs no more than the email address and preferences, by reply email or a single web page | [16 CFR 316.5](https://www.law.cornell.edu/cfr/text/16/316.5) |
| No subject line likely to mislead a recipient about the content | §7704(a)(2) |
| Clear identification that the message is an advertisement or solicitation, unless the recipient gave prior affirmative consent to receive it (the usual case for a list people signed up to) | §7704(a)(5)(A)(i) and (B) |
| You stay responsible for a provider that sends for you | FTC guide |

Penalties are civil, per email, and inflation-adjusted every year (16 CFR 1.98). Read the
current figure there before quoting one; the FTC guide's own note on its figure was stale when
checked.

**CAN-SPAM does not require a one-click unsubscribe.** The statute, the rule and the FTC guide
all allow a reply email or a single web page. "One-click" comes from the mailbox providers below.

### The mailbox providers: Gmail and Yahoo bulk-sender rules (deliverability, not law)

Breaking these gets mail throttled or junked, not fined.

- **Gmail** (from 2024-02-01, [sender guidelines](https://support.google.com/a/answer/81126?hl=en)):
  every sender needs SPF or DKIM. Senders of close to 5,000 or more messages a day to personal
  Gmail accounts ([FAQ](https://support.google.com/mail/answer/14229414?hl=en)) need SPF, DKIM
  and DMARC (`p=none` is enough) with the From domain aligned, a spam rate under 0.30%, and
  one-click unsubscribe on marketing and subscribed messages through
  `List-Unsubscribe-Post: List-Unsubscribe=One-Click` (RFC 8058). The FAQ recommends honouring
  an unsubscribe within 48 hours. Transactional messages are excluded.
- **Yahoo** ([best practices](https://senders.yahooinc.com/best-practices/),
  [FAQ](https://senders.yahooinc.com/faqs/)): SPF and DKIM, a DMARC policy that passes, spam
  rate under 0.3%, and "Honor unsubscribes within 2 days". The RFC 8058 POST method is "highly
  recommended" and mailto is "acceptable". Yahoo states no volume threshold.

### The pattern

- Use an email provider that adds the RFC 8058 headers and keeps one suppression list; check
  a sent message's raw headers once per provider change.
- Put the postal address and an unsubscribe link in the shared footer template, not per email.
- Keep the From name, subject and body honest; mark ads as ads.
- Outreach to people who never signed up follows first-customers, which is stricter.

## 2. Auto-renewal and subscriptions (C6)

### Federal: ROSCA is the law in force; the FTC's "click to cancel" rule is not

- **ROSCA** ([15 U.S.C. §8403](https://www.law.cornell.edu/uscode/text/15/8403)) applies to a
  negative-option sale online. Before taking billing information, the seller "clearly and
  conspicuously discloses all material terms"; it "obtains a consumer's express informed
  consent before charging"; and it "provides simple mechanisms for a consumer to stop
  recurring charges".
- **The 2024 "click to cancel" amendments to the Negative Option Rule are gone.** The Eighth
  Circuit vacated the whole rule on 2025-07-08 because the FTC skipped its preliminary
  regulatory analysis (*Custom Communications, Inc. v. FTC*, 142 F.4th 1060;
  [opinion](https://ecf.ca8.uscourts.gov/opndir/25/07/243137P.pdf)). The FTC removed the
  amendments and restored the old rule, which covers only prenotification plans for goods,
  effective 2026-02-12 ([91 FR 6507](https://www.govinfo.gov/content/pkg/FR-2026-02-12/html/2026-02866.htm)).
- **The FTC restarted rulemaking** with an advance notice on 2026-03-13 that floats readopting
  parts of the 2024 rule ([91 FR 12318](https://www.govinfo.gov/content/pkg/FR-2026-03-13/html/2026-04952.htm)).
  No proposed rule was found as of 2026-12-04 (searched ftc.gov and the Federal Register; an
  absence in search, not proof). **Re-check this status before relying on it.**

### California Automatic Renewal Law (Bus. & Prof. Code §17600 and following)

Applies to California consumers. Read 2026-12-04 from a reproduction of the official code
([california.public.law, §17602](https://california.public.law/codes/business_and_professions_code_section_17602)),
because leginfo.legislature.ca.gov refused automated reads: **unverified at the official site**.
As amended for contracts made, amended or extended on or after 2025-07-01 (§17602(j)):

- Show the renewal terms clearly and conspicuously before the purchase, and get the consumer's
  express affirmative consent to them ((a)(1), (a)(4)).
- Send an acknowledgment with the terms and how to cancel ((a)(3)).
- Keep proof of consent for at least three years, or one year after the contract ends if longer
  ((a)(6)).
- Let a customer who signed up online cancel online, at will, without obstruction: a
  prominently placed direct link or button, or an immediately available termination email (d).
  A "click to cancel" link is required by (e)(2) only when you show a save offer during online
  cancellation.
- Annual reminder for annual plans ((h)(1)); notice of a price change 7 to 30 days before it
  takes effect ((g)(2)); for a free trial over 31 days, notice 3 to 21 days before it ends
  ((b)(1)).

### Other states (examples, not a full list)

- **New York** [GBL §527-a](https://www.nysenate.gov/legislation/laws/GBS/527-A): cancelling
  must be "as easy to use as the mechanism that the consumer used to provide consent"; a price
  increase needs new consent or a 14-day cancel-and-refund right; material changes need notice
  5 business days to 30 days ahead. Re-read the renewal-notice subsection before relying on it.
- **Minnesota** [§325G.57](https://www.revisor.mn.gov/statutes/cite/325G.57) and
  [§325G.60](https://www.revisor.mn.gov/statutes/cite/325G.60): a yearly notice for continuing
  service; notice before a free trial over 30 days ends; the cancel option is clear and
  conspicuous on the website and asks only for what processing the cancellation needs. Its
  effective date was not read.

### The pattern (meets all of the above as read)

1. Next to the buy button: price, billing cadence, when the first charge happens, that it
   renews until cancelled, and how to cancel.
2. An unticked checkbox or a clearly labelled button for consent; store what was shown and when.
3. A confirmation email with the same terms and a cancel link.
4. Cancel online in the account, in no more steps than signing up; any save offer is skippable
   and the cancel path stays visible.
5. Reminders before trials convert, before annual renewals, and before price changes.

The UI and the honesty of the offer are [marketing](../marketing/SKILL.md)
([pricing-and-offers.md](../marketing/pricing-and-offers.md)); the billing code's own failure
handling is integrations (`awna-engineering:integrations`).
