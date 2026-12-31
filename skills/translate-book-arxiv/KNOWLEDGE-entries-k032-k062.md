# KNOWLEDGE entries K32–K62

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K32

**Counting reader-visible LaTeX means stripping `<annotation>` first.**
`--mathml` keeps the TeX source of every formula in
`<annotation encoding="application/x-tex">`. Counting `\begin{` in the raw HTML
reported 28 defects for AlphaQ, which actually had zero; they were correctly
rendered equations. Strip annotations, then tags, then count. Also remember
`<style>` content survives tag-stripping, so CSS comments mentioning a LaTeX
command show up as false positives.

### K33

**Resolving a reference has to absorb the word in front of it.** `\ref` leaves
the word the author typed ("See Tab.~\ref{tab:x}") and `\cref` generates it, so
pandoc emits nothing ("in ( (eq:y))"). Substituting only the label gives
"See Tab. 표 16" in the first case and "( (1))" in the second. Match word and
reference together and emit the target language's own. Watch the regex: an
optional leading word plus `\(` lets the OUTER bracket of "(Sec. (sec:x))" be
taken for the reference's own, capturing "(sec:x" as the label.
*Status: LOCKED, `CrossReferenceSubstitutionTests`.*

### K34

**Dry-run the build on UNtranslated chunks before spending any translation
effort.** Copy each `chunkNNNN.md` to `output_chunkNNNN.md` verbatim and run
`merge_and_build`. Every structural defect (numbering, floats, tables, math,
cross-references, crashes) shows up in minutes, against source text you can
still read, and none of it costs a re-translation. K26 through K33 were all
found this way, before a single chunk was translated.

### K35

**A pandoc *simple* table cannot survive translation into CJK.** Its columns
are character positions in the ruler line, so a translator must choose between
readable Korean and byte-exact padding, and CafeQ's header row was already two
columns out of step with its own rule in the SOURCE, so faithfully reproducing
it printed "적함수" for "목적함수". Emit pipe tables instead: add
`-simple_tables-multiline_tables+pipe_tables` to the markdown writer, and every
cell boundary becomes an explicit `|` that nothing about width can move.
*Status: set in `arxiv_backend._WRITER`; measured 2026-08-20, pandoc 3.10.2.*

### K36

**Strip `<annotation>` anywhere heading HTML becomes plain text.** `--mathml`
carries each formula's TeX source in
`<annotation encoding="application/x-tex">` for copy-paste. Removing tags alone
leaves the rendered glyph AND its source, so a heading with math in it reads
`γ\gamma의 데이터 없는 기본값` in the TOC, the PDF bookmarks and the print TOC,
three separate call sites, all making the same mistake. The same blind spot
inflates any count of "leftover LaTeX" (K32). There was a fourth: the sidebar
of `book.html`, built with bs4's `get_text()`, kept it until VAE's appendix
heading showed up there with its source.
*Status: LOCKED, `_ANNOTATION_RE` in merge_and_build.py and chromium_pdf.py; `WebTocTextTests`.*

### K37

**A `\label` after `\end{figure}` names the enclosing section, not the float.**
LaTeX scopes a float's `\refstepcounter` to the float. AlphaQ writes
`\subsection{...}` `\begin{figure}...\end{figure}` `\label{app:hill-derivation}`
and the paper prints "Appendix A.3" for it. Suspending the section context on
`\begin` and never restoring it left the reference unresolved and printing raw
mid-sentence. Suspend on `\begin`, restore on `\end`.
*Status: LOCKED, `test_a_label_after_a_float_names_the_enclosing_section`.*

### K38

**A paper can carry two reference lists.** SINQ inlines its precompiled `.bbl`
in main.tex AND ships the `.bib` that citeproc reads, so both rendered, 29
entries printed twice. CafeQ ships no `.bib`, so its inlined list is the only
one there is and must be kept. The deciding fact is the one arxiv_backend
itself uses to choose citeproc: does the source contain a `.bib`? The unpacked
source stays in the temp dir, so this is answerable at merge time without
re-ingesting. Separately, citeproc's list arrives with no heading, because
`strip_pandoc_divs` removes the `::: {#refs}` wrapper it came in.
*Status: LOCKED, `BibliographyTests`.*

### K39

**Adding a heading changes the heading count.** Inserting "References" over the
rendered list before `number_sections` ran made the ladder 46 against flat.tex's
45, and numbering refused, correctly, for a reason that did not exist until
the step before. Anything that adds or removes a heading belongs AFTER the
ladder has been matched.

### K40

**A ⟦T####⟧ placeholder hides the table's caption and headers from the
translator.** The math guard wraps the whole `\begin{table*}` float so no
backslash can be damaged, and the caption and column headers go with it. SINQ
shipped 14 tables still in English inside an otherwise Korean book, AlphaQ nine
more, and nothing complained: every other check counts tables, images and
values, all of which were correct. Whether a paper is affected depends only on
how its floats are written, so check rather than assume:
`python tests/format_probe.py <temp_dir> --lang ko`. The pass that fixes it is
SKILL.md Step 4.6; the better answer, keeping `\caption{}` outside the
placeholder so it travels with the prose, is not yet done.
*Status: GUARDED, `check_table_language` in tests/format_probe.py.*

### K41

**`\resizebox` around a tabular makes pandoc throw the float's caption away.**
pandoc understands `\begin{table}` and tries to build a Table element; it
cannot parse `\resizebox`, so it emits the bare tabular as a raw block and
discards the `\caption`. `\begin{table*}` is not a standard environment, passes
through whole, and keeps its caption, so whether a paper silently loses
captions is decided by which of the two its authors used. AlphaQ lost six that
way, and one surviving table then displayed a neighbour's caption. Unwrapping
`\resizebox` before pandoc reads the source fixes it and, as a bonus, lets the
table come out as a real pipe table with its caption and label attached. The
print stylesheet already shrinks wide tables, so nothing is lost.
*Status: LOCKED, `ResizeboxTests` in tests/test_arxiv_backend.py.*

### K42

**Editing a `.math.json` sidecar does not invalidate `output.md`.** The merge
step is keyed on the mtimes of the `output_chunk*.md` files, so translating a
placeheld table's caption in its sidecar changes nothing until the merge is
forced. `--force-html` is not enough; it regenerates the HTML from the stale
`output.md`. Delete `output.md` and rebuild. Symptom: the sidecar reads Korean,
`format_probe --lang ko` reports it translated, and the PDF still shows English.

### K43

**Absorb the TARGET language's reference word, not just the English one.**
`\ref` leaves the word the author typed and `\cref` generates it, so the
substitution swallows "Tab." and "Eq.", but the translator writes the Korean
one, and that survived beside the emitted label: "식 식 (5)을 풀면", "표 표 12",
"부록 부록 A.1". 36 of them across three papers, and no check noticed because
the reference itself had resolved correctly. Build the lead pattern from the
language config's own labels, with a `(?<!\w)` guard so a compound like
"수식" is not split at "식".
*Status: LOCKED, `CrossReferenceSubstitutionTests`.*

### K44

**MathML Core has no `rowspacing`, so the rows of an `aligned` block touch.**
Measured 15.0pt and 18.0pt apart for 12pt math, a three-line equation reads as
one block. Chromium ignores `line-height` on `<mtr>`; what works is
`border-collapse: separate; border-spacing: 0 0.45em` (measured: 20.2/23.3pt).
Scope it with the child combinator, `math[display="block"] > semantics >
mtable`, because a matrix is an `<mtable>` too, nested inside an `<mrow>`
between its fences, and it should keep its tight rows (measured unchanged).
*Status: LOCKED, `test_multi_row_equations_get_row_spacing`; measured
2026-08-20, Chrome 149.*

### K45

**A translated term a reader cannot map back to its English is worse than the
English.** "두꺼운 꼬리" reads as ordinary words; "두꺼운 꼬리(heavy-tailed)" does
not. Gloss on first use only, and only for terms whose Korean is not
self-evident, glossing 비트 폭 or 퍼플렉시티 is noise. Measure rather than guess
which ones need it: count each glossary rendering and check whether the English
ever appears within ~40 characters of any occurrence. Watch for the same
English term rendered two ways in one paper (AlphaQ had 멱법칙 and 거듭제곱 법칙
for *power law*), the per-chunk translators cannot see each other.

### K46

**Number the displayed equations, or the resolved references point at nothing.**
Once `(eq:ilp)` becomes "식 (5)", the equation has to show "(5)". What is
numbered is not a judgement call (LaTeX numbers a math environment unless it
is starred, and `\nonumber` drops a row's number inside `align`) and counted
that way all three papers matched the `(N)` markers printed in their own PDFs
exactly (7 / 5 / 27). Check that before labelling anything. Two render paths,
because they share nothing: HTML/PDF/EPUB take a `data-eqno` attribute the
stylesheet sets flush right (x=531 against a 544pt margin), while DOCX, built
by pandoc from prepared.md, takes it inside the formula after `\qquad`. Inside
the math on the HTML path it lands mid-column (x=177) and sticks to any copy.
*Status: LOCKED, `EquationNumberTests`; placement verified against flat.tex by
content, 0 mismatches.*

### K47

**LaTeX numbers a float when `\caption` runs, not when the environment opens.**
Counting `\begin{figure}` instead is wrong twice over, and both shipped. A
commented-out float numbers nothing: SINQ hides two behind `%` and every figure
after the first was one too high. One float can also carry two numbers: AlphaQ
puts two `minipage`s with their own `\caption` inside one `table*`, so every
later table was two too low. It stayed invisible because the caption side of
the pipeline stripped comments and the cross-reference side did not, the
caption under the plot read "그림 6" while the sentence pointing at it read
"그림 7", and each looked right on its own. `float_units()` is now the single
reader both sides use; a `\caption` inside a `subfigure` is a subcaption and
numbers nothing.
*Status: LOCKED, `ReferenceResolutionTests`; verified against all three source
PDFs, 0 disagreements.*

### K48

**pandoc reads a fixed set of figure constructs; anything else is dropped in
silence.** `resolve_images` only rewrites images pandoc already emitted, so a
construct pandoc has no reader for takes its `\includegraphics` down with it,
caption still printed, plot gone, no warning. Three did this: `\subfloat`
(subfig) cost SINQ its Figures 4 and 5; `\begin{SCfigure}` (sidecap) cost
CafeQ its Figure 1; and `\includegraphics[page=N]` on a multi-page figure PDF
lost the page number with the option list, so CafeQ's Figure 3 showed page 1
three times, one wrong plot and one duplicate, which is worse than a gap
because it looks like a figure. All three are unwrapped or rewritten at ingest
now. Count figures against the original PDF before believing a missing one is
tikz.
*Status: LOCKED, `FigureSurvivalTests`, `GraphicPageTests`, `GraphicStemTests`.*

### K49

**A position-delimited table cannot survive placeholder restoration.** pandoc's
simple and multiline tables mark columns by character position, and a cell
holds `⟦M0093⟧` while the chunk is translated but real LaTeX after the merge
restores it. The columns then fall wherever they like: a header cell came out
reading `w$ Wiki2 ↓\downarrow`, split through the middle of a math span, and
another lost its first three characters (`**B**` → `*B**`). The writer emits
`+pipe_tables-simple_tables-multiline_tables` for exactly this reason; the
damage is only visible in the built HTML, so check header cells there for a
stray `$`, `\cmd` or `**` rather than trusting the markdown.
*Status: GUARDED, writer flags in `arxiv_backend._WRITER`; 0/39 damaged
headers across the three books after repair.*

### K50

**A source chunk's hash is what decides re-translation, so repairing one in
place has to re-hash it.** Patch a chunk and leave `manifest.json` alone and
the next run quietly re-translates it, paying again for text that was already
right, and discarding any review done on it. After any in-place repair: re-hash
the entry, `run_state.py record` it, then confirm `run_state.py plan` reports
an empty `translation_chunk_ids` before rebuilding. The same reasoning makes
the glossary something to settle *before* a run: every edited term
re-translates each chunk that uses it.
*Status: GUARDED, `run_state.py plan` reports it; nothing enforces the order.*

### K51

**Every check here compares the build against itself, except one.** Section,
figure, equation and cross-reference numbers are all reconstructed from
`flat.tex`, and a reconstruction can be perfectly self-consistent and wholly
wrong: an early version numbered SINQ's headings `I. / A. / 1)` because that
is what IEEEtran does, while the paper prints `1. / 2.1.`: 41 headings
labelled confidently, every other probe green. `source_probe.py` reads the
numbers the original PDF actually prints and compares. It found K47 after the
books had already been built, verified, and reported as correct.
*Status: LOCKED, `tests/source_probe.py`; `ProbeContextTests` covers the
context matching, which is where its false positives came from.*

### K52

**pandoc measures a grid or simple table by DISPLAY width, so translating one
into a wide script breaks it.** A Hangul syllable is two columns. Pad a cell to
the same *character* count -- what a sub-agent naturally does -- and the row
runs 59 display columns against a 54-wide border, so the `|` stop meeting the
`+`; pandoc abandons the table and emits one cell per line with the pipes left
in as text. Nothing notices, because it is still a `<table>` with rows and
cells: table counts, image counts and value probes all pass while the reader
sees `방법 | UNIFORM | ...` as prose. CafeQ shipped three that way and its
all-ASCII table was fine, which is the tell. `_WRITER` now disables grid tables
too, leaving pipe tables, which have no alignment rule to drift; the cost is
that a column span flattens into its first column.
*Status: LOCKED, `CollapsedTableTests` + the format probe's collapsed check.*

### K53

**pandoc rewrites a raw table's shape on the way out, twice over.** It expands
`*{9}{r}` when reading, then emits the ORIGINAL spec plus the expansion --
`{l l l*{9}{r}rrrrrrrrr}`, 21 columns where the paper has 12. Ten of SINQ's
nineteen tables rendered with nine empty columns after every row, the numbers
squeezed into half the page, and every count still tallied. Separately it drops
`\rotatebox{90}{..}` and `\multirow{4}{*}{..}` whole, argument included, so the
label a narrow column carries disappears. Both are handled at ingest now, and a
book already converted keeps its tables as raw LaTeX in the math sidecars, so
both repair there without touching prose. Check column counts against the
tabular preamble, not against each other.
*Status: LOCKED, `ColumnSpecTests`, `BoxedLabelTests`; SINQ 10 ragged -> 0.*

### K54

**A figure panel drawn at full text width cannot share a page with anything.**
Measured: a panel fills about 125mm against a 257mm text block, so two never
fit and every panel of a multi-panel float got its own page. SINQ ran 36 pages
of which seven held one picture and fourteen characters, the three panels of
one figure three pages apart and useless as a comparison. Panels are now sized
by how many the float has -- the largest width that still fits one page: 80%
for two, 55% for three, 38% beyond. SINQ came to 31 pages, one sparse page
left. That remainder is inherent: each panel is its own unbreakable block, so
text above pushes the last one over, and closing it would mean one HTML block
per float, which is what empties the DOCX (K1).
*Status: LOCKED, `PanelWidthTests`; 38% of 174mm is 66mm, wider than the
~40mm the same panels get in the printed original.*

### K55

**Our own reader turns an escaped bracket back into display maths.** pandoc's
markdown writer escapes a literal `[` as `\[`, and PANDOC_FROM carries
tex_math_single_backslash, so `\[..\]` is read back as a formula. SINQ's
`\textbf{Overhead [\%]}` -- the units of a column -- became a display formula
holding one `%`, which renders as nothing: the header read "오버헤드" and
stopped. Neither side is wrong on its own, which is why it survived three
builds and two sweeps. The guard is now content-based: a formula carries a
command, an operator, a relation, a subscript or a Greek letter, and a unit in
brackets carries none of those.
*Status: LOCKED, `EscapedBracketTests`, and `unbracket` accepts `%`/`°`.*

### K56

**`pandoc -t markdown` picks the table style itself, and its choice can lose
the table.** The DOCX path renders each raw LaTeX table to markdown, because
pandoc drops raw HTML when writing DOCX (K1). For anything wide or spanned the
plain writer chooses a SIMPLE table -- columns by character position, no `|`
anywhere -- which `_is_markdown_table` cannot recognise, so the table fell
through to plain text. Nine of AlphaQ's twelve tables and one of SINQ's
nineteen were prose in the Word file while every count agreed with itself,
because the HTML path had all of them. Pin the writer to pipe tables and turn
the `::: table*` div off with it.
*Status: LOCKED, `FragmentWriterTests`; AlphaQ DOCX 3 -> 12 tables,
181 -> 201 equations.*

### K57

**Nothing in this pipeline fails; it disagrees.** Every defect shipped so far
lived at a boundary between two tools that were each correct. pandoc escapes a
literal `[` as `\[`, our reader reads `\[..\]` as maths (K55); pandoc lays a
grid table out by display width while a translator pads by character count
(K52); pandoc expands `*{9}{r}` and re-emits it beside the expansion (K53).
None logged anything, because none had a problem. The corollary is about
checks: counting agrees with itself. When nine of twelve tables fell out of
the Word file, the table count, the image count and the value probes all
passed -- the HTML had all twelve, and three is not zero (K56). A count is
evidence only against something the same code path did not produce.
*Status: measured over three reviews of three books; the ordering it implies
is in AGENTS.md, "How this pipeline breaks".*

### K58

**Resolving a reference changes the sentence after the translator has left.**
Korean picks a particle by how the preceding syllable is pronounced, and the
sub-agent wrote one after `(fig:dual_scale)` -- it never saw the number this
pass would substitute in front of it. Twelve shipped: "그림 1를", "표 9은",
"그림 9과". A Korean reader stops at every one, because 1 is read 일 and ends
in a consonant. No probe saw it: the reference resolved, the number is right,
the markup is valid. The fix belongs where the substitution happens, not in
the translation prompt -- the translator cannot know. Only `ko` turns it on.
*Status: LOCKED, `ParticleAgreementTests`; 12 -> 0 across three books. The
key is declared for every language so the config stays answerable, and a test
checks it is declared ONCE: a duplicate silently wins and turns it off.*

### K59

**Papers ship broken sentences, and the translation takes the blame.** CafeQ's
published PDF reads "...particularly in the attention modules. which in
contrast, aims to quantize an already-trained model" -- a relative clause with
no antecedent, evidently the tail of a deleted sentence. Translate it
faithfully and the Korean has a pronoun pointing at nothing; repair it quietly
and the book says something the paper does not. Do both: translate faithfully
and add `*[역주: …]*` right after, naming the problem as the original's.
`dry_run.py` reports these before translation starts, which is the only moment
the choice is cheap. Detect only RELATIVE pronouns opening a sentence --
"While", "Since" and "Because" open one perfectly well, and including them
buried the single real hit under fifteen false ones.
*Status: LOCKED, `SourceSanityTests`; 1 real instance in three papers.*

### K60

**Every link in the web TOC was dead, on all three books.** The generator built
`<h2>text</h2>` and str.replace()-d it to add an id, but pandoc writes
`<h2 id="slug">`, so the string never matched and no anchor was ever created --
while the sidebar happily linked to `#heading-1`, `#heading-2` and so on. The
one heading it did rewrite was the sidebar's own `<h3>목차</h3>`, which has no
attributes. Nothing noticed because the file exists, the TOC renders, and the
links look fine until clicked. It now reuses the anchor a heading already has
and only invents one when there is none.
*Status: LOCKED, `WebTocAnchorTests`; 123 links across three books, 0 dead.*

### K61

**A fix landed on Tuesday is a defect on Wednesday unless something re-reads
it.** The particle pass (K58) turned a correct "8로" into "8으로" on its first
outing: 으로/로 is the one pair that does not follow the coda rule, because a
final ㄹ takes 로 -- and 일, 칠, 팔 all end in ㄹ. It shipped. The empty-span
rule, added the same day, destroyed a ``double-backtick span`` and rewrote
inside fenced code. Both were found by feeding the new code its own edge cases
and DIFFING what it changed on real text, which is the check that turns a
plausible rule into a verified one. Do that before rebuilding, not after.
*Status: LOCKED, `ParticleAgreementTests`, `EmptyCodeSpanTests`.*

### K62

**Number the table captions too, and take the caption from the right half of
the float.** Figures carried a number and tables did not, so the body said
"표 5에서 보듯이" over a caption with nothing to match -- the gap equations had
before K46. Do it on the merged markdown: that is the last point where a raw
LaTeX table still has its `\caption{}` and a pandoc table still has its `: `
line, so one pass covers both output paths. Walk CAPTIONS, not tables: AlphaQ
puts two minipages with their own caption inside one `table*` (K47), and
walking tables stamped both badges onto the first. The same float exposed a
second bug -- `_extract_caption` returned the float's FIRST caption for both
tabulars, so table 3's text was nowhere in the book. Each tabular takes the
caption above it.
*Status: LOCKED, `TableCaptionNumberTests`, `FloatCaptionOwnershipTests`;
19/8/12 captions numbered 1..N, checked against each source PDF.*
