# KNOWLEDGE reference

Symptom-by-symptom index, environment notes and run book in full.
`KNOWLEDGE.md` carries compressed versions; entry links point there.

## Symptom index

| If you see… | Entry |
|---|---|
| Content present in `output.md` but missing from the PDF | [K1](KNOWLEDGE.md#k1), [K3](KNOWLEDGE.md#k3) |
| A build step prints "OK" while output is visibly wrong | [K1](KNOWLEDGE.md#k1), [K16](KNOWLEDGE.md#k16) |
| PDF is enormous (megabytes per page) | [K2](KNOWLEDGE.md#k2) |
| CJK text is not selectable / searchable in the PDF | [K2](KNOWLEDGE.md#k2) |
| A translated chunk's table lost its rows | [K3](KNOWLEDGE.md#k3) |
| Headings, tables or code render at phone size in print | [K4](KNOWLEDGE.md#k4) |
| A print CSS rule is simply ignored | [K5](KNOWLEDGE.md#k5) |
| Chromium exits 0 and produces no PDF | [K6](KNOWLEDGE.md#k6) |
| Browser/binary detection accepts something that cannot work | [K7](KNOWLEDGE.md#k7) |
| Page size comes out Letter when A4 was asked for | [K8](KNOWLEDGE.md#k8) |
| Every paper is titled after its own first section | [K9](KNOWLEDGE.md#k9) |
| `[@key]` or `(fig:x)` printed literally | [K10](KNOWLEDGE.md#k10) |
| Short CJK headings never resolve in a page lookup | [K11](KNOWLEDGE.md#k11) |
| Measured margins disagree with the CSS by ~1mm | [K12](KNOWLEDGE.md#k12) |
| Deciding body size / measure / leading for CJK print | [K13](KNOWLEDGE.md#k13) |
| Section breaks eat a lot of paper | [K14](KNOWLEDGE.md#k14) |
| A literal `</span>` or `</mi>` appears on the page | [K15](KNOWLEDGE.md#k15) |
| A green gate while the output is wrong | [K25](KNOWLEDGE.md#k25), [K16](KNOWLEDGE.md#k16) |
| Abstract or keywords missing from the output | [K17](KNOWLEDGE.md#k17) |
| An IEEE macro printed as literal code | [K18](KNOWLEDGE.md#k18) |
| A word rendered in math italic | [K19](KNOWLEDGE.md#k19) |
| Section letters off by one | [K20](KNOWLEDGE.md#k20) |
| Wondering whether to go 2-column for CJK | [K21](KNOWLEDGE.md#k21) |
| One caption of many not picked up | [K22](KNOWLEDGE.md#k22) |
| Images or tables missing from DOCX but fine in PDF | [K23](KNOWLEDGE.md#k23) |
| A logged mistake happening again | [K24](KNOWLEDGE.md#k24) |
| Section numbers wrong, or missing where the original has them | [K26](KNOWLEDGE.md#k26), [K29](KNOWLEDGE.md#k29) |
| A table row torn mid-token | [K27](KNOWLEDGE.md#k27) |
| A table cell shows the wrong text, or a row is short | [K35](KNOWLEDGE.md#k35), [K27](KNOWLEDGE.md#k27) |
| A whole formula printed as its LaTeX source | [K28](KNOWLEDGE.md#k28) |
| Build stops after book.html; no DOCX/EPUB/PDF | [K30](KNOWLEDGE.md#k30) |
| A multi-panel figure lost panels, or figure numbers drift | [K31](KNOWLEDGE.md#k31) |
| Counting LaTeX leftovers gives an implausible number | [K32](KNOWLEDGE.md#k32) |
| "See Tab. 표 16", the reference word twice | [K33](KNOWLEDGE.md#k33) |
| About to translate a paper for the first time | [K34](KNOWLEDGE.md#k34) |
| A heading reads as its own glyph plus its LaTeX | [K36](KNOWLEDGE.md#k36) |
| A reference to an appendix or section will not resolve | [K37](KNOWLEDGE.md#k37) |
| The reference list appears twice, or has no heading | [K38](KNOWLEDGE.md#k38) |
| Numbering refuses after a change that added a heading | [K39](KNOWLEDGE.md#k39) |
| Body is translated but tables are still in English | [K40](KNOWLEDGE.md#k40) |
| A table shows the wrong caption, or none | [K41](KNOWLEDGE.md#k41) |
| A sidecar edit does not reach the PDF | [K42](KNOWLEDGE.md#k42) |
| A reference label printed twice ("식 식 (5)") | [K43](KNOWLEDGE.md#k43) |
| Rows of a multi-line equation touch | [K44](KNOWLEDGE.md#k44) |
| A translated term reads as ordinary words | [K45](KNOWLEDGE.md#k45) |
| A reference says "식 (5)" but no equation is numbered | [K46](KNOWLEDGE.md#k46) |
| A figure's caption and the sentence pointing at it disagree | [K47](KNOWLEDGE.md#k47) |
| A figure is missing and it is not a tikz plot | [K48](KNOWLEDGE.md#k48) |
| A figure shows the wrong plot, or the same plot twice | [K48](KNOWLEDGE.md#k48) |
| A table's cells split in the middle of a formula | [K49](KNOWLEDGE.md#k49) |
| A repaired chunk gets re-translated on the next run | [K50](KNOWLEDGE.md#k50) |
| A check is green and the book is still wrong | [K51](KNOWLEDGE.md#k51) |
| A table renders as one column of text with `|` in it | [K52](KNOWLEDGE.md#k52) |
| A table has empty columns after every row | [K53](KNOWLEDGE.md#k53) |
| A group label column is blank in every row | [K53](KNOWLEDGE.md#k53) |
| A page holds one picture and nothing else | [K54](KNOWLEDGE.md#k54) |
| A unit in brackets renders as nothing | [K55](KNOWLEDGE.md#k55) |
| The DOCX is missing tables the PDF has | [K56](KNOWLEDGE.md#k56) |
| Every check passes and the book is still wrong | [K57](KNOWLEDGE.md#k57) |
| A particle disagrees with the number in front of it | [K58](KNOWLEDGE.md#k58) |
| A sentence in the book makes no sense, and nor does the original | [K59](KNOWLEDGE.md#k59) |
| Clicking the floating TOC does nothing | [K60](KNOWLEDGE.md#k60) |
| A fix I just added made something else wrong | [K61](KNOWLEDGE.md#k61) |
| A table caption carries no number | [K62](KNOWLEDGE.md#k62) |
| Display equations print at the left margin | [K63](KNOWLEDGE.md#k63) |
| A table has no line under its header | [K64](KNOWLEDGE.md#k64) |
| Rows in a table run together with no grouping | [K65](KNOWLEDGE.md#k65) |
| A whole table is replaced by the word [TABLE] | [K66](KNOWLEDGE.md#k66) |
| A table looks right in the PDF and plain in the EPUB | [K67](KNOWLEDGE.md#k67) |
| A caption check passes on a book with no captions | [K68](KNOWLEDGE.md#k68) |
| A Word table loses its header after a page break | [K69](KNOWLEDGE.md#k69) |
| A sub-agent says it translated the chunk | [K70](KNOWLEDGE.md#k70) |
| A table's numbers changed while it was being translated | [K71](KNOWLEDGE.md#k71) |
| The translation is fluent but a term reads oddly | [K72](KNOWLEDGE.md#k72) |
| A reference in the text is hard to spot | [K73](KNOWLEDGE.md#k73) |
| A reference list is not detected, or prose is treated as one | [K74](KNOWLEDGE.md#k74) |
| Translation is slow and expensive on a paper that looks small | [K75](KNOWLEDGE.md#k75) |
| One chunk renders a term differently from every other | [K76](KNOWLEDGE.md#k76) |
| A label is printed twice: "3.2절 절을" | [K77](KNOWLEDGE.md#k77) |
| A float is in output.md but not in the book | [K78](KNOWLEDGE.md#k78) |
| A term lost its English between two versions | [K79](KNOWLEDGE.md#k79) |
| Clicking a table reference does nothing | [K80](KNOWLEDGE.md#k80) |
| A figure has no number but the text cites one | [K81](KNOWLEDGE.md#k81) |
| A raw `@citationkey` is printed | [K82](KNOWLEDGE.md#k82) |
| A table lost a value or a column span | [K83](KNOWLEDGE.md#k83) |
| A table row's numbers are gone and its label is still there | [K84](KNOWLEDGE.md#k84) |
| A formula prints `^{}` or an italic runs from one formula to another | [K85](KNOWLEDGE.md#k85) |
| A table's group column is empty and its rows repeat identically | [K86](KNOWLEDGE.md#k86) |
| A footnote marker has nothing explaining it | [K87](KNOWLEDGE.md#k87) |
| Paragraphs between two tables are missing from the book | [K88](KNOWLEDGE.md#k88) |
| A table cell lost its citation, its header or its colour | [K89](KNOWLEDGE.md#k89) |
| A heading breaks across lines, or a matrix overlaps itself | [K90](KNOWLEDGE.md#k90) |
| The book has citations but no reference list | [K91](KNOWLEDGE.md#k91) |
| The references heading sits inside the reference list | [K92](KNOWLEDGE.md#k92) |
| A figure's caption explains a panel it is not under | [K93](KNOWLEDGE.md#k93) |
| A figure lost its number and its caption reads as prose | [K94](KNOWLEDGE.md#k94) |
| The title page carries no author | [K95](KNOWLEDGE.md#k95) |
| Markup meant to be invisible prints to the reader | [K96](KNOWLEDGE.md#k96) |
| Every count agrees and the content is still gone | [K97](KNOWLEDGE.md#k97) |
| Markup of a shape the scan was never told about | [K98](KNOWLEDGE.md#k98) |
| A table nested inside a cell of another table | [K99](KNOWLEDGE.md#k99) |
| A formula refused over something that is not maths | [K100](KNOWLEDGE.md#k100) |
| A guard that tells "ours" from a folder name | [K101](KNOWLEDGE.md#k101) |
| Table numbers run one high and the last has none | [K102](KNOWLEDGE.md#k102) |
| A figure reaches the page with no caption | [K103](KNOWLEDGE.md#k103) |
| The front matter is translated and never printed | [K104](KNOWLEDGE.md#k104) |
| The arXiv source has no LaTeX in it | [K105](KNOWLEDGE.md#k105) |
| pandoc dies on a macro definition and takes the paper | [K106](KNOWLEDGE.md#k106) |
| Reference entries are dispatched for translation | [K107](KNOWLEDGE.md#k107) |
| A chunk fails a check for following its instructions | [K108](KNOWLEDGE.md#k108) |
| A formula or a heading prints as raw source | [K109](KNOWLEDGE.md#k109) |
| A whole appendix or acknowledgement is missing | [K110](KNOWLEDGE.md#k110) |
| A table is in the source and in no scan's results | [K111](KNOWLEDGE.md#k111) |
| A chunk fails for leaving code alone | [K112](KNOWLEDGE.md#k112) |
| Theorem numbers are wrong, or off by a constant | [K113](KNOWLEDGE.md#k113) |
| Cross-references print the label key instead of a number | [K114](KNOWLEDGE.md#k114) |
| A formula prints as source and the command is not standard LaTeX | [K115](KNOWLEDGE.md#k115) |
| A passage comes back half translated, half raw | [K116](KNOWLEDGE.md#k116) |
| The whole reference list prints as raw LaTeX | [K117](KNOWLEDGE.md#k117) |
| Reference entries are dispatched to a translator | [K198](KNOWLEDGE.md#k198), [K117](KNOWLEDGE.md#k117) |
| A math pass is written correctly and never fires | [K118](KNOWLEDGE.md#k118) |
| The book numbers equations 1..N and the paper prints 2.1 | [K119](KNOWLEDGE.md#k119) |
| Every citation prints as `[@key]` with no number | [K120](KNOWLEDGE.md#k120) |
| A collaboration paper's own macros have no definitions | [K121](KNOWLEDGE.md#k121) |
| A table cell is empty and the source clearly has text in it | [K122](KNOWLEDGE.md#k122) |
| The author's affiliation is missing and nothing reported it | [K123](KNOWLEDGE.md#k123) |
| The build warns about unrendered math that is on the page | [K124](KNOWLEDGE.md#k124) |
| An evidence quote is rejected and looks identical to the source | [K125](KNOWLEDGE.md#k125) |
| A contents row prints with no page number beside it | [K126](KNOWLEDGE.md#k126) |
| The probe counts far more equations than the paper prints | [K127](KNOWLEDGE.md#k127) |
| The build refuses to number sections over a heading count | [K128](KNOWLEDGE.md#k128) |
| An evidence quote fails and the agent says it copied it | [K129](KNOWLEDGE.md#k129) |
| Every theorem number in the book is one the paper never prints | [K130](KNOWLEDGE.md#k130) |
| The paper says 5.44 and the book says 44 | [K131](KNOWLEDGE.md#k131) |
| A formula prints as source over the paper's own one-character shorthand | [K132](KNOWLEDGE.md#k132) |
| Removing a stray command broke the formulas beside it | [K133](KNOWLEDGE.md#k133) |
| Pseudocode prints `\right\rangle` where it means an indent | [K134](KNOWLEDGE.md#k134) |
| A paper's own abbreviation prints as `\ie` in the finished book | [K135](KNOWLEDGE.md#k135) |
| A formula with a table in it prints as source | [K136](KNOWLEDGE.md#k136) |
| A caption says `\subref{...}` beside the panel it means | [K137](KNOWLEDGE.md#k137) |
| An `\icml` author block loses a name or prints a key | [K138](KNOWLEDGE.md#k138) |
| The book's author line reads "Unknown Author" | [K139](KNOWLEDGE.md#k139) |
| A rewrite silently skips every macro in one stretch of prose | [K140](KNOWLEDGE.md#k140) |
| A macro definition nothing collects still prints its own name | [K141](KNOWLEDGE.md#k141) |
| A maths macro takes an argument, so nothing expands it | [K142](KNOWLEDGE.md#k142) |
| Two EPUBs from the same source differ in size | [K143](KNOWLEDGE.md#k143) |
| The census reports more papers than were ingested, or a fraction reads high | [K144](KNOWLEDGE.md#k144) |
| No book at all, and pandoc exited 25 on a bibliography file | [K145](KNOWLEDGE.md#k145) |
| `--arxiv-id` was passed and the calibre backend ran anyway | [K146](KNOWLEDGE.md#k146) |
| A formula prints as literal TeX and pandoc warned it could not convert it | [K147](KNOWLEDGE.md#k147) |
| An appendix figure is numbered 9 where the paper prints A1 | [K148](KNOWLEDGE.md#k148) |
| A reference reads "그림 그림 1" | [K149](KNOWLEDGE.md#k149) |
| A chunk of only URLs or footnote markers fails as untranslated | [K150](KNOWLEDGE.md#k150) |
| A display equation prints without its left-hand side | [K151](KNOWLEDGE.md#k151) |
| A size measured on one element changes nothing in the book | [K152](KNOWLEDGE.md#k152) |
| A code comment became a top-level heading with a TOC entry | [K153](KNOWLEDGE.md#k153) |
| A table caption prints a label in brackets | [K154](KNOWLEDGE.md#k154) |
| A doubled label survives, but only in the appendix | [K155](KNOWLEDGE.md#k155) |
| A code listing's first line is typeset as body prose | [K156](KNOWLEDGE.md#k156) |
| A check reports findings against a book that is correct | [K157](KNOWLEDGE.md#k157) |
| A new check fires on books that were already correct | [K163](KNOWLEDGE.md#k163), [K157](KNOWLEDGE.md#k157) |
| The paper's own rows print like every baseline's | [K158](KNOWLEDGE.md#k158) |
| Text that should be on the page is in the stylesheet instead | [K159](KNOWLEDGE.md#k159) |
| The book opens on its table of contents, with no title page | [K160](KNOWLEDGE.md#k160) |
| A sub-agent's finished edit is gone and every check still passes | [K161](KNOWLEDGE.md#k161) |
| Half a table caption is translated and the language check passes | [K162](KNOWLEDGE.md#k162) |
| The text cites [1] and the reference list has no numbers | [K164](KNOWLEDGE.md#k164) |
| CJK table headers come out Type3, or half a header row is bold | [K165](KNOWLEDGE.md#k165) |
| Inline maths sits above or below the words beside it | [K166](KNOWLEDGE.md#k166) |
| A grep of output.md disagrees with the finished PDF | [K167](KNOWLEDGE.md#k167) |
| A CJK line opens with 。 or 、 after an inline formula | [K168](KNOWLEDGE.md#k168) |
| source_probe says a float number disagrees with the paper | [K169](KNOWLEDGE.md#k169) |
| A caption check counts one more table than the book has | [K170](KNOWLEDGE.md#k170) |
| A Chinese book prints 第 第3.2节 节, or a probe reads it as Korean | [K171](KNOWLEDGE.md#k171) |
| The DOCX carries fewer tables than the EPUB | [K172](KNOWLEDGE.md#k172) |
| The referee remembers a run as clean that was not | [K173](KNOWLEDGE.md#k173) |
| A command dies with UnicodeEncodeError, or passes only in one shell | [K174](KNOWLEDGE.md#k174) |
| Equation numbers drift after a gather or alignat block | [K175](KNOWLEDGE.md#k175) |
| A results table keeps English headers though its caption is translated | [K176](KNOWLEDGE.md#k176) |
| verify_tables refuses a table whose rows were never dropped | [K177](KNOWLEDGE.md#k177) |
| An empheq or dmath display takes no number, or thead splits a cell | [K178](KNOWLEDGE.md#k178) |
| source_probe and the build disagree on how many equations there are | [K179](KNOWLEDGE.md#k179) |
| Appendix sections number 11 and 11.5 where the paper prints A and A.5 | [K180](KNOWLEDGE.md#k180) |
| Sections print I, II, III, or equations print 2.1, and we say 3 and 2 | [K181](KNOWLEDGE.md#k181) |
| A cross-reference names an earlier formula, or a section instead of one | [K182](KNOWLEDGE.md#k182) |
| Every reference to a table says 1 where the paper prints TABLE I | [K183](KNOWLEDGE.md#k183) |
| source_probe passes but leaves many references not located | [K184](KNOWLEDGE.md#k184) |
| The book numbers equations 1, 2, 3 where the paper prints 2.1 | [K185](KNOWLEDGE.md#k185) |
| Appendix equations are numbered 8.1 where the paper prints A.1 | [K186](KNOWLEDGE.md#k186) |
| A section issues one more equation number than the paper prints | [K187](KNOWLEDGE.md#k187) |
| A whole appendix is absent from the book and one block is reported | [K188](KNOWLEDGE.md#k188) |
| The build refuses to number sections and prints none at all | [K189](KNOWLEDGE.md#k189) |
| doctor says the advisors are installed and the briefs are a week old | [K190](KNOWLEDGE.md#k190) |
| A section heading prints as ### text and the book has no outline | [K191](KNOWLEDGE.md#k191) |
| A cited paper's title fails the glossary or untranslated check | [K192](KNOWLEDGE.md#k192) |
| The referee raises CHRONIC on checks a dry run always fails | [K193](KNOWLEDGE.md#k193) |
| An icon, logo or label disappears from a PDF-sourced book | [K194](KNOWLEDGE.md#k194) |
| A page of the built book is a column of blank rectangles | [K194](KNOWLEDGE.md#k194) |
| The book has dozens of headings the paper does not have | [K195](KNOWLEDGE.md#k195), [K197](KNOWLEDGE.md#k197) |
| Axis labels and tick numbers print as prose between sentences | [K195](KNOWLEDGE.md#k195), [K196](KNOWLEDGE.md#k196) |
| A figure's caption prints but nothing was extracted for the figure | [K196](KNOWLEDGE.md#k196) |
| The same section heading appears three or more times | [K197](KNOWLEDGE.md#k197) |
| An appendix after the references is treated as a reference | [K198](KNOWLEDGE.md#k198) |
| A reference entry is dispatched to a translator | [K208](KNOWLEDGE.md#k208), [K198](KNOWLEDGE.md#k198) |
| Reading-order fidelity drops after an extraction change | [K199](KNOWLEDGE.md#k199) |
| A table column header prints as a heading (`# Trials`) | [K200](KNOWLEDGE.md#k200) |
| A translated sentence states the opposite of the paper | [K201](KNOWLEDGE.md#k201) |
| A glossary alias means something different from its term | [K201](KNOWLEDGE.md#k201) |
| A table is absent and the build says only "1 FAILED" | [K202](KNOWLEDGE.md#k202), [K203](KNOWLEDGE.md#k203) |
| Column letters (`@p 0.30 p`) print as prose where a table should be | [K202](KNOWLEDGE.md#k202) |
| pandoc exits 0 and returns one character | [K203](KNOWLEDGE.md#k203) |
| An appendix prints G, H, J where the paper prints A, B, D | [K204](KNOWLEDGE.md#k204) |
| pandoc refuses the whole document over one heading | [K205](KNOWLEDGE.md#k205) |
| Body sections are lettered as if they were the appendix | [K206](KNOWLEDGE.md#k206) |
| A figure reference names a number two too high | [K207](KNOWLEDGE.md#k207) |
| A figure is dropped and its caption left over blank space | [K209](KNOWLEDGE.md#k209) |
| A shape the corpus has met is reported NEVER SEEN | [K210](KNOWLEDGE.md#k210) |
| A bold table cell prints `97.9 0.4` where the paper prints `97.9 ± 0.4` | [K211](KNOWLEDGE.md#k211) |
| `(tab:a,tab:b)` printed raw while the check reports zero unresolved | [K212](KNOWLEDGE.md#k212) |
| A probe fails a book whose numbers are right | [K213](KNOWLEDGE.md#k213), [K216](KNOWLEDGE.md#k216), [K227](KNOWLEDGE.md#k227) |
| A section, equation or figure the paper does not print is counted | [K214](KNOWLEDGE.md#k214) |
| The paper numbers its sections and the book prints none | [K215](KNOWLEDGE.md#k215) |
| Every heading of a Springer (llncs) paper below subsection is "not found" | [K215](KNOWLEDGE.md#k215) |
| PDF bookmarks nest sibling headings inside each other | [K217](KNOWLEDGE.md#k217) |
| A whole formula printed as raw TeX over one command (`\notag`, `\color`, `\verb`, `\emph`) | [K218](KNOWLEDGE.md#k218) |
| Equation numbers right up to some point, then one late | [K219](KNOWLEDGE.md#k219) |
| An align of several rows prints one number, or its labels all name equation 1 | [K220](KNOWLEDGE.md#k220) |
| A cited work missing from the reference list, or two citations folded into one parenthesis | [K221](KNOWLEDGE.md#k221) |
| An abstract, a footnote, a theorem or a quoted block simply absent | [K222](KNOWLEDGE.md#k222) |
| A figure with the wrong number, no caption, or turned into a table | [K223](KNOWLEDGE.md#k223) |
| Every table after some point left unconverted | [K224](KNOWLEDGE.md#k224) |
| A section title printed twice and only the first has its number | [K225](KNOWLEDGE.md#k225) |
| No authors on the title page | [K226](KNOWLEDGE.md#k226) |
| Writes refused after the first batch of translators | [K228](KNOWLEDGE.md#k228) |
| Wondering whether a fix generalises beyond the paper that found it | [K229](KNOWLEDGE.md#k229) |
| No affiliations on the title page, or affiliation marks printed without affiliations | [K230](KNOWLEDGE.md#k230) |
| Citations resolved against the wrong reference list (several `.bbl` files) | [K231](KNOWLEDGE.md#k231) |
| `\citeauthor`, `\citeyearpar` or `\citet` printed raw inside a table | [K232](KNOWLEDGE.md#k232) |
| A chunk fails as untranslated over a university or institute name | [K233](KNOWLEDGE.md#k233) |
| A brace group closed early or read too far around `\{` or `\}` | [K234](KNOWLEDGE.md#k234) |
| KNOWLEDGE.md write refused under a plugin install | [K235](KNOWLEDGE.md#k235) |
| Two figures in one float printed as panels of one; a label lost to the next float | [K236](KNOWLEDGE.md#k236) |
| A drawn plot (gnuplot `picture`) missing; raw `\sbox` on the image line | [K237](KNOWLEDGE.md#k237) |
| Table caption printed twice, `[fig:x]` key in a table caption, `****` in DOCX captions | [K238](KNOWLEDGE.md#k238) |
| Blank lines vanish from prose after a formula; `$a$$b$` | [K239](KNOWLEDGE.md#k239) |
| pandoc stops: `unexpected \and`, `unexpected <`, `unexpected [`; all footnotes lost | [K240](KNOWLEDGE.md#k240) |
| `\halign` table missing; tabular inside an equation dropped | [K241](KNOWLEDGE.md#k241) |
| Figure printed as body text, boxed text missing, text/table figure unnumbered | [K242](KNOWLEDGE.md#k242) |
| `\color{..}` printed in monospace | [K243](KNOWLEDGE.md#k243) |
| Equation numbers off (lettered groups, macro-built equations, `\tag`) | [K244](KNOWLEDGE.md#k244) |
| `\over`, `\mathchoice`, `\boldmath`, `\bfseries` or a text box breaks a formula | [K245](KNOWLEDGE.md#k245) |
| Original-title gloss shows braces or a footnote; heading not found on a wrapped line | [K246](KNOWLEDGE.md#k246) |
| A probe misreads `(11a)`, `Fig. 1.` in a caption, `3.1`, `G.1`, `<0.1%` | [K247](KNOWLEDGE.md#k247) |
| Footnotes all on the last page | [K248](KNOWLEDGE.md#k248) |

---

## Environment notes

Facts that depend on the original machine (Korean Windows), not the
pipeline. Re-check on a new host.

- Korean faces that embed cleanly (static, 0 Type3): **HCR Batang** (함초롬바탕,
  serif, ships with Hancom Office), NanumBarunGothic, Hancom Gothic,
  NanumGothic, Malgun Gothic. Batang and Gulim embed but have no bold face.
- Korean faces that **fail** (variable): Noto Serif KR, Noto Sans KR.
- **Japanese: no Mincho at all on this Korean Windows.** Only Gothic ships
  (msgothic, YuGoth*), so the `ja` stack reached the generic `serif` keyword
  and the browser answered with Yu Gothic: the body set in a SANS, cleanly
  embedded, with every check passing and nothing saying so. `doctor.py` reports the absence. Source Han Serif JP was installed and measured as the
  portable answer and **rejected**: it is CFF and this Chromium emits it as
  Type3, so naming it would trade a clean Gothic for a Type3 serif.
- **Chinese: FangSong is absent outside China, SimSun is present** and is a
  real serif, so `zh` degrades acceptably. SimSun is now named in the stack
  rather than left for the generic keyword to guess at.
- Latin partner faces present: Noto Serif / Noto Sans (with real italic + bold),
  Cambria Math (the only face with an OpenType `MATH` table on stock Windows).
- Monospace: Consolas is installed; **Fira Code and Monaco are not**. DotumChe
  covers Hangul in code at a matching fixed advance.
- Font stacks are resolved **per character**, so a Latin-only face listed first
  captures Latin while CJK falls through, that is what gives embedded English
  real italics when the CJK face has none.

### Tooling on this machine

Neither pandoc nor Calibre is on PATH. The scripts find them anyway
(`resolve_pandoc` checks `%LOCALAPPDATA%\Pandoc`, `find_calibre_convert`
checks `C:\Program Files\Calibre2`), so a build works, but a command you type
yourself needs them exported first, and forgetting that looks exactly like
"pandoc is missing" when it is installed:

```bash
export PATH="$PATH:<pandoc dir>:<calibre dir>"   # neither is on PATH by default on Windows
PY="<python 3.8+ executable>"   # `python scripts/doctor.py` finds all of these
```

- python 3.12: `%LOCALAPPDATA%\Programs\Python\Python312\python.exe`
- Chrome 149: `C:\Program Files\Google\Chrome\Application\chrome.exe`
- pip packages present: PyMuPDF, python-docx, lxml, Markdown, pypandoc.
  **beautifulsoup4 is NOT installed**, so `add_toc` takes its regex path.
- **Python through Git Bash: 0.08 s per invocation (2026-10-10).** An
  earlier measurement here was ~270 s (271.8 s, 266.5 s, against 1.078 s
  through PowerShell), and the advisor briefs told agents to use PowerShell.
  That no longer holds, and PowerShell is refused under the skill's
  `Bash(python ...)` rules (K228): the briefs now say the Bash tool. If Git
  Bash is slow again, measure `python -c "print('x')"` before changing a
  brief.

## Run book: a new paper start to finish

```bash
# 1. Ingest. --allow-network is what enables the arXiv LaTeX backend, which is
#    the only path that keeps equations, figures and captions intact.
$PY scripts/convert.py "<paper>.pdf" --olang ko --allow-network \
    --temp-root "<output_dir>"

# 2. Glossary. Sample ~5 chunks, write glossary.json by hand (v2 schema), then:
$PY scripts/glossary.py count-frequencies "<temp_dir>"
$PY scripts/run_state.py plan "<temp_dir>"

# 2.5 DRY RUN -- build the paper with NOTHING translated (K34). Do not skip
#     this. Structural defects are all decided before translation, and after
#     it a re-convert moves every chunk boundary, so the fix costs a whole
#     re-translation and loses any review already done on the prose.
$PY tests/dry_run.py "<temp_dir>" --lang ko

# 3. Translate. One sub-agent per chunk, foreground batches (K228).
#    A chunk that is the paper's bibliography (\begin{thebibliography}) is
#    copied through verbatim: author names and paper titles must stay in the
#    original, and it is the most backslash-dense text in the document.
#    Paste each chunk's term table into its prompt (K228). Tell every agent:
#    write the output file with a file tool or Python, NEVER a shell
#    heredoc (K3).

# 4. Merge state + glossary, once per batch.
$PY scripts/run_state.py record "<temp_dir>" chunk0001 ...
$PY scripts/merge_meta.py prepare-merge "<temp_dir>" > prep.json
# resolve the decisions, write them to a file, then apply it:
$PY scripts/merge_meta.py apply-merge "<temp_dir>" --decisions "<temp_dir>/merge_decisions.json"

# 5. Build.
$PY scripts/merge_and_build.py --temp-dir "<temp_dir>" \
    --title "<translated title>" --author "<author>" --lang ko \
    --print-profile a4-book

# 6. Verify: all of them. Each sees something the others cannot.
$PY -m unittest discover -s tests -p 'test_*.py'
$PY tests/layout_probe.py --strict            # is the page what was asked for
$PY tests/layout_probe.py --stress --strict   # pagination under load
$PY tests/format_probe.py "<temp_dir>" --lang ko --strict   # docx == epub == pdf
$PY tests/source_probe.py "<temp_dir>" --strict             # == the ORIGINAL
$PY tests/consistency_probe.py "<temp_dir>" --lang ko --strict  # the words
$PY tests/table_probe.py "<temp_dir>" --lang ko --strict    # the countable half
                                                            # of step 7.5
$PY scripts/verify_tables.py check "<temp_dir>" --strict    # tables survived 4.6

# 7. Copy the finished files where the user reads them. The --export-name
#    aliases are written INSIDE the temp dir; a rebuild will not refresh a
#    copy you made elsewhere, and a stale one looks exactly like a fresh one.
```

Repairing a book that is already translated: patch the source chunk and the
translated chunk together, re-hash `manifest.json`, `run_state.py record` the
chunk, and confirm `run_state.py plan` is empty before rebuilding (K50).

Conventions in use: work dirs and finished copies both under one output
directory, named `<Paper>_ko.{pdf,docx,epub,html,md}`.
`--print-profile` only takes effect together with `--force-html` or
`--build-only`, because HTML regeneration is keyed on output.md's mtime.

