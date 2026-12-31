# Children: COPPA and age gates (C4)

Sources read 2026-12-04. Not legal advice: see [SKILL.md](SKILL.md). **Anything aimed at
children goes to a lawyer before it collects anything.** This file is for spotting the problem,
not for designing the consent system.

## When COPPA applies

- A **child** is an individual under 13
  ([15 U.S.C. §6501(1)](https://www.govinfo.gov/content/pkg/USCODE-2023-title15/html/USCODE-2023-title15-chap91-sec6501.htm);
  [16 CFR §312.2](https://www.ecfr.gov/current/title-16/part-312)).
- It binds "an operator of a website or online service directed to children, or any operator
  that has actual knowledge that it is collecting personal information from a child"
  ([§6502(a)(1)](https://www.govinfo.gov/content/pkg/USCODE-2023-title15/html/USCODE-2023-title15-chap91-sec6502.htm)).
- **Directed to children** is a multi-factor test: subject matter, visual content, animated
  characters or child-oriented activities, the age of models, music, ads on the service,
  audience evidence (§312.2). A mixed-audience service isn't treated as child-directed for
  visitors it has not identified as under 13, provided it age-screens before collecting.
- The Rule defines a child-directed service as "a commercial website or online service, or
  portion thereof, that is targeted to children" (§312.2). Whether a free, non-commercial family
  project falls outside it is a question for a lawyer; don't assume it does, and the UK code
  below has no such limit.
- **Personal information** includes, by the Rule, a persistent identifier that can recognise a
  user over time and across sites, such as a cookie id or an IP address, plus photos, video or
  audio of the child, and (since 2025) biometric identifiers (§312.2). A chat box, a username
  that is an email, a profile photo or an analytics cookie can all be collection.

## What it requires

- **Verifiable parental consent before collecting**, by a method in §312.5(b)(2): signed form,
  a card or payment with notice of the transaction, a toll-free call or video call with trained
  staff, a government ID checked then deleted, knowledge-based questions, or ID plus face match.
  "Email plus" and "text plus" are allowed only for an operator that does not disclose
  children's data.
- **Separate consent for disclosure to third parties** that isn't integral to the service
  (§312.5(a)(2)); ad networks are the FTC's example, but the rule isn't limited to ads.
- **A written data-retention policy**, published in the online notice; no indefinite
  retention (§312.10).
- **A written information security program** with a named coordinator, annual risk assessment
  and testing (§312.8(b)).
- **The exception for persistent identifiers:** collecting only an identifier, used solely to
  support internal operations (running the service, analytics on how it functions, contextual
  ads, frequency capping), needs no consent but does need the online notice; never behavioural
  advertising, contact or profiling (§312.5(c)(7)).
- These amendments took effect 2025-06-23; **compliance has been required since 2026-04-22**
  ([90 FR 16918](https://www.federalregister.gov/documents/2025/04/22/2025-05904/childrens-online-privacy-protection-rule)).

## Age gates (general-audience surfaces)

From the FTC's [COPPA FAQ](https://www.ftc.gov/business-guidance/resources/complying-coppa-frequently-asked-questions):

- A general-audience site **need not ask ages at all** (H.1, A.12). The duty starts at actual
  knowledge; then it must get consent or delete (H.6).
- If you do screen, **ask neutrally at the point you invite personal information** (H.3): a
  free-entry month and year of birth. Not neutral: a drop-down that starts at 13, an "I am
  over 12" checkbox, or telling visitors under-13s can't join. Blocking under-13s is allowed;
  FTC staff suggest a cookie so the back button can't be used to change the answer.
- **FTC policy statement, 25 February 2026**
  ([release](https://www.ftc.gov/news-events/news/press-releases/2026/02/ftc-issues-coppa-policy-statement-incentivize-use-age-verification-technologies-protect-children)):
  no COPPA enforcement against general- or mixed-audience operators that collect data only to
  determine age, if they use it for nothing else, delete it promptly, keep it secure, give
  notice and use reasonably accurate tools. It lasts until the rule is amended or the statement
  withdrawn.

## Outside the US

- **UK Children's Code** (Age Appropriate Design Code) covers anyone **under 18**, on online
  services "likely" to be accessed by children
  ([ICO scope](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/childrens-information/childrens-code-guidance-and-resources/age-appropriate-design-a-code-of-practice-for-online-services/services-covered-by-this-code/)).
  A UK player in a kids' world brings it in.

## The pattern

- A surface not meant for children: say so in the terms, collect no date of birth unless
  needed, and if a user reveals they are under 13, delete their data and close the account.
- A surface meant for children: **collect nothing** that is personal
  information until a lawyer has signed off the design. Prefer designs that need no accounts,
  no free-text chat stored on a server, no photos or voice, and no third-party analytics or ads.
  Kid playtests follow the `game-design` skill's playtest section, where you have it.
