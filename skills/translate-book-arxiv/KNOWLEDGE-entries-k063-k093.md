# KNOWLEDGE entries K63–K93

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K63

**`text-align: center` does not centre a display formula.** On a block
`<math>` it centres the inline content around the formula, not the formula, so
every display equation printed hard against the left margin -- x=51 on a page
whose centre is 297, in a stylesheet that had said `text-align: center` all
along. Measured across four candidates: `width: fit-content` + `margin: auto`
centres but shrink-wraps the element, which drags the equation number in from
the margin (330 instead of 531); `text-align: -webkit-center` centres the
paragraph and not the maths. ~~`display: flex; justify-content: center`
centres the formula AND keeps the element full width~~ -- it does both, and it
also silently drops content: see K151. Pad BOTH sides for the number, or the
formula sits 17pt left.
*Status: LOCKED, `DisplayMathCenteringTests`; 39 numbered equations, worst
|offset| 42pt against 212pt before.*

### K64

**Deleting `\cmidrule` cost the table its structure, not just a line.** It was
stripped because pandoc leaves its argument behind, so "4-6" printed in a cell.
But pandoc also uses a rule to find where a header ends: with them gone, SINQ's
main results table and three of AlphaQ's produced NO `<thead>` -- no rule under
the header, no header repeated across a page break, not one cell a `<th>`. Nine
numeric columns under nothing, and no check looks at rules. Two fixes: count
the header rows off the LaTeX (first `\midrule` with a row above it) and
promote them in the HTML, which works for every shape and for books already
converted; and at ingest keep a `\cmidrule` AFTER the header as a `\midrule`,
since that one separates row groups. CSS underlines a column group from its
`colspan`.
*Status: LOCKED, `TableHeaderPromotionTests`, `TableRuleTests`; 19/19.*

### K65

**A paper marks its row groups three ways and pandoc renders none of them.** A
rule between models, mere `\addlinespace` between the bit budgets nested inside
each one, and a `\midrule` above the Average block at the foot. AlphaQ's Table 1
uses the first two and its bit groups ran together; CafeQ's per-task table uses
the third and four averages followed sixteen benchmarks with nothing between.
Space cannot survive a one-row-tall HTML cell, so the softer boundary becomes a
lighter rule -- solid between models, hairline between bit groups -- keeping the
hierarchy, which was the point. The summary block is found in the HTML instead:
a table pandoc could convert took the markdown path, and pipe syntax carries no
rule. Scoped to the last third of a long table it fires once across three
papers, exactly where the source rules.
*Status: LOCKED, `SoftGroupRuleTests`, `SummaryRowRuleTests`.*

### K66

**Turning a table format off does not make a table safe; it makes it vanish.**
Grid tables mark columns by character position and pandoc lays them out by
DISPLAY width, so a Hangul cell collapses one (K52). Disabling `grid_tables`
looked like the fix and cost CafeQ a whole results table: it is pandoc's
only format for a spanning multi-deck header, and without it pandoc writes
the literal text `[TABLE]` in its place. Leave it on and convert at MERGE
time, once the translator is done and nothing can drift further -- reading
cells from the `|` separators, never from column positions, which are
exactly what has gone wrong by then. A row-spanning table has no pipe
equivalent, so copy it verbatim in ONE piece: bailing out line by line let
the scan re-enter mid-table and eat the borders it had just spared.
*Status: LOCKED, `GridTableConversionTests`; 8/8 CafeQ tables, 0 collapsed.*

### K67

**A stylesheet can be correct for one format and absent from the other two.**
Every table rule -- header underline, column-group underline, the two weights
of body rule -- was declared inside `@media print`. The PDF was right, and
that is the file that gets looked at. An e-reader never applies a print
sheet, so the EPUB showed a flat grid; worse, Calibre found no active rule
for `.rule-above` and deleted the class from the markup, so the built book
had zero of them and nothing in it recorded that anything was lost. Declare
structure in the base sheet and let the print block override; a background
fill is not a substitute, because print is designed never to rely on one.
Check a format by opening THAT format: `book_doc.html` had all 20 rules
while the EPUB beside it had none.
*Status: LOCKED, `TemplateRuleTests`; EPUB 29 hard / 26 soft / 54 header.*

### K68

**Count the thing only the builder writes, never the thing a reader says.**
The caption check matched `표\s*\d+` and deduplicated -- which also matches
every cross-reference in the prose. CafeQ's 19 hits collapsed to 8 distinct
numbers, exactly the caption count, so it printed 8 of 8; deleting a caption
outright did not move it, because the prose still mentioned that table. Only
`number_table_captions()` writes the full badge `표 5 (Table 5)`, so that is
the anchor, built from the same `table_label` the builder uses. Never
deduplicate: the duplicate IS the finding when a caption is stamped twice.
With an English target the badge is only "Table 5", which is also how the
prose refers to it -- no anchor exists, and the check says so rather than
report a number it cannot stand behind. Break a new check five ways first.
*Status: LOCKED, `CaptionNumberTests`; 5 injected faults, 5 caught.*

### K69

**pandoc marks one Word header row, or none.**
`<w:tblHeader/>` is what makes Word repeat a header after a page break, and
pandoc sets it only where it found a single header row. Every table with a
two-deck spanning header -- 13 of SINQ's 19, and precisely the tables a
reader most needs labelled -- broke across a page in Word with bare numbers
below the fold, while the ebook built from the same `table_structures()` plan
had it right. `mark_docx_header_rows()` marks the rest after pandoc has
written the file, in schema order (`w:tblHeader` follows `w:trHeight`, and
Word rejects the whole document if trPr children are out of order). It never
unmarks: where the source is silent, pandoc's answer stands.
*Status: LOCKED, `DocxHeaderRowTests`; 19/19, 8/8, 12/12 full depth.*

### K70

**A sub-agent reports success by finishing, and so does a broken one.**
Nothing asked whether a translated chunk was in the target language. The two
checks that existed ran at the MERGE -- placeholders and image refs -- hours
after every chunk had been paid for, and `run_state record` only asked
whether the file was non-blank. `verify_chunk.py` compares the output against
the source, the glossary the agent was handed, and the chunk it was told to
quote from; never against its own account. Calibrated on three reviewed
books, 40 chunks, 0 false positives, and every check proven by breaking a
real chunk twenty ways. That is how `check_neighbor_leak` was found reading
`previous`/`next` instead of `prev_excerpt`/`next_excerpt`: incapable of
finding anything, and passing everything, until a test demanded a catch.
*Status: LOCKED, `test_verify_chunk.py`, both directions.*

### K71

**Translation changes words. Anything else it changed is a defect.**
Step 4.6 has agents edit raw LaTeX in place, then asked them to confirm their
own `&` and `\\` counts -- the same report from an agent that miscounted as
from one that did not. The invariant is exact: the multiset of numbers, the
row count, the `&` count per row and every `\multicolumn` span must survive
a translation untouched, while captions, header cells and `\textbf{}`
wrappers may change freely. `verify_tables.py snapshot` must run BEFORE the
agents and `check` after; check refuses without a snapshot, because a
baseline rebuilt from the edited files is not one. Proven by corrupting a
real SINQ table four ways, with a legitimate rewording left silent.
*Status: LOCKED, `test_verify_tables.py`, 15 tests both directions.*

### K72

**A glossary that omits the hard words has not deferred the decision, it has
distributed it.** AlphaQ's held 79 terms and none of its statistics
vocabulary, so fifteen sub-agents each chose 절단/섭동/정식화 alone: the book
said 절단 멱법칙 and 절단된 멱법칙 on different pages, and used 적합 for
"fit", "suitable" and "overfit" at once. Everything passed -- placeholders
intact, counts equal, prose fluent. Three treatments, decided per term and
recorded: settled Korean kept (꼬리, 고윳값, 우도 -- do NOT over-English),
stiff calques reworded (정식화 -> 정의), rare renderings left in English
(perturbation, truncated power law, surrogate). Two rules are not taste: one
word may not carry two senses, one term may not have two spellings.
*Status: LOCKED, `test_term_consistency.py`; drift fails, homographs
report only (they cannot prove a collision without sentence alignment).*

### K73

**A reference nobody can see is a reference nobody follows.**
Every 그림 N, 표 N and 식 (N) was black body text: the book carried 48 link
annotations -- its contents page and ten URLs -- against the source
preprint's 332, and a reader scanning for the figure under discussion had
nothing to catch the eye. Anchor the targets, then link the prose, and
only where the target is certain: figures, tables and numbered equations
resolve exactly, while citations and appendix subsections have no anchor
to resolve to and get colour alone -- a citation pointing at the wrong
paper is worse than one pointing nowhere. Two ordering traps: the pass
must run AFTER equation numbering (it ran before and anchored none of 27),
and a caption is a label, not a reference.
*Status: LOCKED, `test_xref_links.py`; 0 unlinked prose refs, #001473.*

### K74

**A bibliography arrives in three shapes and only one of them is delimited.**
`\begin{thebibliography}` (SINQ, CafeQ) is exact -- inside it every line is a
reference whatever shape it has, including "Tom Brown, Benjamin Mann" author
lines that no surname pattern matches. A `## References` heading is reliable
when present. AlphaQ has NEITHER: citeproc emitted bare paragraphs and the
heading is added later, during the build. Any check written against one form
silently misses the others, and the ones it misses are whole papers. Two
shapes also read as citations without being any: a footnote (`[^2]: … Martin
et al. 2021`) and a sentence opening on a connective ("Second, AlphaQ relies
on … Mahoney 2019") both carry a year and an author-comma-capital.
*Status: LOCKED, `test_convert_bibliography.py` covers all three shapes;
`ReferenceExemptionTests` covers the two false ones.*

### K75

**A third of what the translators were given came back unchanged.**
Measured on three papers: the reference list was 27%, 32% and 34% of the
characters handed to the sub-agents, and it is kept in the original language
by decision, so all of it was paid for twice -- once to send, once to receive.
It was also the LARGEST chunk in two of the three (CafeQ: 25,296 characters,
a third of the paper in one chunk), so it set the wall-clock floor as well:
no scheduling change can help a batch that waits on it. For scale, the build
stage is 22.3 s and all four verification probes together are ~1 s, so the
cost of a run is essentially the agent calls and nothing else.
*Status: measured 2026-08-25 on SINQ, CafeQ, AlphaQ.*

### K76

**A hyphenated compound and its spaced form are one term; `re.escape`
says they are two.** The glossary held `power law`; AlphaQ writes
`power-law mapping`; the matcher escaped the source verbatim, so
chunk0010's term table came out with ZERO rows for it. That sub-agent,
never shown the canonical rendering, wrote 거듭제곱 법칙 while every other
chunk said 멱법칙 -- and sub-agents cannot see each other, so nothing
local was wrong. The same trap waits on bit-width, heavy-tailed,
zero-shot and every compound in this field, and on U+00A0, which arXiv
puts between a name and its year. Space, hyphen and non-breaking space
are one separator between the words of a term -- flexible, never
optional: `power law` must not match `powerlaw`.
*Status: LOCKED, `SeparatorFlexibleMatchingTests`; 0 rows -> 1.*

### K77

**In Korean, a check that stops at `(?![가-힣])` stops at the common case.**
`check_doubled_labels` refused any label followed by a Hangul syllable, to
avoid matching 표 inside 표현/표시/표준. But Korean attaches a particle to
almost every noun, so `3.2절 절을 따라`, the reference already carries its
label and the translator added another, was invisible, and the probe
reported zero doubled labels on a build that had one. The guard is still
needed; it just needs the other branch: the second label may be followed by
a PARTICLE, and by nothing else. Any check written against Korean text has
this shape of hole, because the thing you want to exclude and the thing you
want to allow both look like "more Hangul".
*Status: LOCKED, `DoubledLabelTests`; 8 particles, 3 look-alike words.*

### K78

**pandoc deletes a raw LaTeX block on the HTML path, and no count notices.**
`⟦T####⟧` restores a float verbatim into the markdown. The pipeline converts
`tabular` itself, so tables survive; everything else goes to pandoc as raw
TeX, which pandoc emits only for LaTeX output. Every `algorithm` float this
pipeline handled was deleted between output.md and book.html while the build
reported success: the checks count tables, images, equations and captions,
and nothing counted the float. Two papers shipped without the algorithm that
is the point of the paper. A check that counts what it knows about cannot
see what it does not; its replacement asks the artifact whether each
raw-LaTeX block still has prose on the page.
*Status: LOCKED, `test_algorithm_float.py`, 35 tests; fires on both real
books before the fix, silent on all three after.*

### K79

**A check with a ceiling and no floor moves the book one way.**
`check_glosses` failed a term glossed three times; nothing asked whether a
term was glossed at all. Between two versions the term tables grew from ~74
to ~128 entries, sub-agents stopped annotating terms the table had already
decided for them, and three books lost about half their `한글(English)`
first-use annotations. Every probe stayed green: the only gloss number
printed was a collision count, and it went down. A reader caught it. When a
check bounds something from one side, print the other side too, even where,
as here, no threshold is defensible and the honest output is a count to
compare against the last build.
*Status: LOCKED, `test_gloss_first_use.py`; prompt floor, merge dedupe,
`check_gloss_coverage` reporting a count rather than a ratio.*

### K80

**A float that carries its own `\label{}` never got the number anchor.**
The label arrives as the element's HTML id, an element holds one id, and
`_add_id` returns a tag that already has one untouched, so no `tab-N` was
created, while every reference had already been rewritten to `#tab-N`. A
dead in-page link does not error, does not print, and changes no count: six
of CafeQ's eight tables and five of SINQ's nineteen shipped that way, in the
first build as well as the second, and the only reason it surfaced at all
was that a v1-vs-v2 diff put the link totals side by side. The id stays
where the source put it; the number goes on the caption, which is inside the
float and where the reader lands.
*Status: LOCKED, `test_anchor_targets.py`; every announced target must be
an id that exists in the document.*

### K81

**An image was not a figure because something followed it on the same line.**
The pattern required the line to end at the closing parenthesis, and CafeQ's
figure 1 arrived as ``![image](…png) `{-2em}`{=latex}``: a spacing directive
the source parked there. So the float was never recognised: no number, no
printed label, no anchor, and its caption left behind as ordinary prose,
while three cross-references went on saying "그림 1". The previous build of
the same paper kept all three, because there the directive happened to land
on the next line. When a pattern anchors on "nothing else on this line",
ask what the converter is entitled to put there.
*Status: LOCKED, `test_figure_spacing_span.py`; a trailing brace-wrapped raw
span is allowed in, one carrying real content is not.*

### K82

**The resolver matched `[@key]` and the reader was shown `@key`.**
`\citep{}` comes out of pandoc bracketed, `\citet{}` comes out BARE (the
author's name is meant to carry the sentence) and the substitution pattern
only saw the bracketed form. So every author-in-text citation printed a raw
bibtex key: CafeQ shipped five, one of them standing beside a citation that
had rendered perfectly, in a build where all 61 labels had been harvested
from the paper's own `.bbl` and were sitting in the map the resolver held.
Nothing failed and no count moved; one pattern was narrower than its input.
~~`@A [@B]` is a split `\citep{A, B}`, so the halves are rejoined.~~ It is
`\citet{A, B}`; rejoined, one citation folded into another. See [K221](#k221).
*Status: LOCKED, `test_citation_intext.py`; bare and bracketed forms, the
in-parenthesis case, and email / unknown-key / escaped-`@` safety.*

### K83

**Two checks looked at the tables and neither looked at the paper.**
`source_probe` does read the original, and counts NUMBERING: section,
figure, equation and reference numbers, not one cell. `verify_tables`
compares each table against a snapshot of OUR OWN files, so a value the
conversion dropped before the snapshot was taken is recorded as correct and
passes forever. CafeQ shipped twelve values short in table 1 and six in
table 5, its group headers over the wrong columns, and both checks green.
Every table defect here was found by a person reading the page.
*Status: LOCKED, `tests/table_probe.py` asks what neither asked: does the
built table still say what the source `tabular` says? Fires on all three
pre-fix books, 9/34/10 findings, each matching the hand audits.*

### K84

**`\mathbf` is math-mode only, and a `tabular` cell is text mode.**
`normalize_math_commands` modernised every `{\bf ...}` in the document. In
CafeQ's table 4 that turned `{\bf 46.6}` into `\mathbf{46.6}`, the renderer
could not parse the cell, and the row, three numbers the paper reports,
was dropped while the build printed `8 converted, 0 failed`. v1 shipped
those numbers and v3 did not. Scoping the rewrite to math document-wide is
not available either: that needs `$` to pair, and in CafeQ's prose five
Korean sentences parse as formulas. The line is drawn at the raw table,
which this module can find exactly. The pass had no test at all.
*Status: LOCKED, `tests/test_math_font_scope.py`, both directions.*

### K85

**pandoc reads markdown inside raw HTML, and a formula is full of `*`.**
`markdown_in_html_blocks` is on by default. The raw-LaTeX tables are emitted
as finished HTML with MathML inside, so a literal `*` in one formula paired
with the next one down the table and spliced an `<em>` through the middle of
both. CafeQ's table 3 printed `45.6^{}` where the paper prints `45.6*`, and
the asterisk its own caption explains was gone. Five formulas in CafeQ, one
each in SINQ and AlphaQ. Every count balanced: 225 asked for, 225 delivered.
Nothing in these blocks is markdown, so the parsing has nothing to do but
damage.
*Status: LOCKED, reader flag off, and `find_spliced_math` fails the build.
`tests/test_math_splice.py`.*

### K86

**A band label is written as one box inside another, and one pass misses it.**
`unwrap_rotatebox` handled `\rotatebox` alone and `\multirow` alone. SINQ
writes all 32 of its labels nested (`\multirow{4}{*}{\rotatebox{90}{...}}`)
and a single pass took the outer call, then stepped the cursor past the whole
group, so the inner one started behind the cursor and was skipped. pandoc
then dropped it with its body. Nine of nineteen tables lost their group
column: table 1 printed the same four method rows twice with nothing saying
which block was 3-bit and which was 4-bit.
*Status: LOCKED, the unwrap runs to a fixed point;
`tests/test_rotatebox_nesting.py`.*

### K87

**`threeparttable` is two commands pandoc has no reader for, and it eats both.**
`\tnote{$\dagger$}` marks a row; `tablenotes` says what the mark means.
pandoc drops each call with its body, so SINQ's tables carried 17 daggers in
the source and 4 on the page, and all four note blocks were missing
entirely, a marker with nothing anywhere explaining it. The float span is
replaced wholesale by the rendered table, so anything in the float that is
not the tabular or the caption is simply not carried over.
*Status: LOCKED, `\tnote` becomes a superscript and the notes are emitted
under the table, deduped per float.*

### K88

**A float span that reaches too far does not mislabel; it deletes.**
The expander writes `md[cursor:start]`, then the table, then sets cursor to
`stop`. `_widen_to_float` searched back 4000 characters for a `\begin{table}`
without testing whether that float had already closed, found the PREVIOUS
one, then searched forward and found the NEXT one's `\end`. SINQ's table 5
came back with a span 22,038 characters wide, and the prose inside it was
skipped: 316 Korean words gone from SINQ, 194 from AlphaQ. Every table was
still counted and every number was still in its cell. CafeQ, whose spans
never overlapped, lost nothing, which is what pinned the cause down.
*Status: LOCKED, `tests/test_float_span.py`; the loss measured at zero on
all three books by running the expander step alone.*

### K89

**A protected float is carried verbatim, so every pass that mends the body
skips it.** The float is kept exactly as flat.tex wrote it, which is what
saves its table from pandoc, and also means the citation resolver, the
leftover-command pass and the colour rewrite never see inside. Three things
were being deleted there, none of them counted: `\citep{}` (CafeQ's table 6
lost all sixteen sources it exists to record), `\text{PQE}` (table 7 printed
no header over the column it is sorted by), and `{\color{red} 17.14}` (SINQ's
captions tell the reader to look for red; twelve marked values printed
black). Anything the body gets, the float has to be given again explicitly.
*Status: LOCKED, `tests/test_table_fragments.py`; red now matches the
original exactly, 12 values, no more and no fewer.*

### K90

**Math that is display where it should be inline breaks the line it is on.**
Two of them. `Constraints on $\tx$` expands to `$\ensuremath{M}$`, and
wrapping that body in dollars again gives `$$M$$`: pandoc emits a centred
block, and one heading printed across three lines with a lone `M` in the
middle of the page. Separately, a matrix written inline gets Chromium's
compact style and its rows close to 7.5pt at 12.1pt type, so a 2×2 overlaps
itself and a worked example cannot be read. Neither is a missing element;
both are elements laid out as the wrong kind of box, which no count can see.
*Status: LOCKED, `tests/test_heading_math.py`; matrix rows measured
7.5pt → 14.2pt, against 12.7pt for the display form.*

### K91

**A whole reference list can go missing, and a test can hold the door open.**
Where the source inlines its own `.bbl` and ships no `.bib`, nothing else
renders the references, and the code kept the `thebibliography` environment
exactly as it was, which hands pandoc raw LaTeX on the HTML path. All 61 of
CafeQ's entries reached output.md and none reached the book: 19 in-text
citations pointed at a list that was not there, and no check counts a
reference. A test asserted precisely that behaviour, docstring naming CafeQ,
so the suite was green the whole time. `\newblock` compounds it, pandoc
takes the group after it as an argument, so `{FrameQuant}: Flexible…` prints
as `: Flexible…`, the method's name gone from its own title.
*Status: LOCKED, the entries are rendered here; `tests/test_merge_and_build.py`
now asserts the list reaches the page, and 61 of 61 do.*

### K92

**Walking a list backwards, one odd entry ends the walk.**
The heading over a citeproc bibliography is placed by finding where the run
of entries begins, walked back from the last one while the blank lines
between entries stayed regular. One long preprint entry carrying a blank
line inside it stopped the walk at once, so of AlphaQ's 52 references the
run kept one: `참고문헌` printed between the last two entries, six pages
after the list began, and the contents page sent the reader there. The edge
of a list is a heading or a paragraph of prose, not a count of blank lines.
*Status: LOCKED, heading and first entry now share a page in both books
that have a rendered list.*

### K93

**One float, one caption, and no width on the panels.**
A multi-panel figure arrives as one image per paragraph, so the markdown
reader makes every panel its own `<figure>`. The float's caption then prints
under whichever panel carried it in the source: SINQ's figure 2 explained
panel (a) from beneath panel (c), a page later. Group the panels in a fenced
div and close it with the caption. The second half matters as much: an
inline `width:33%` on a panel image is 33% of that panel's OWN box, so the
row never divides and each panel takes a line to itself, one float spread
down a whole page. Drop the width and let the row share itself out.
*Status: LOCKED, read on the page for all three books; SINQ went from 33
pages to 29 and lost all three of its near-empty pages.*
