# KNOWLEDGE entries K187–K217

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K187

**Three of fifty equation numbers, and no rule behind them yet.**
2609.04930 issues 50 where its pages print 47: one surplus each in
sections 4, 6 and A, always the last number that section issues. Ruled
out by measurement: `\tag` (none), `subequations` (none), starred forms,
and a redistribution across section boundaries -- that last reading came
from counting `(4.26)` and `(B.31)` as markers when they are parenthesised
values in the prose. Two surplus displays sit inside a `corollary` and one
inside a `lemma`, but sections whose last display sits inside a `remark`
or a `proof` agree exactly, so that is not it either. Left unfixed on
purpose: 47 match here, six papers pass outright, and a guess risks both.
*Status: open, measured. `flat_equation_numbers`.*

### K188

**A singular `\begin{appendix}` cost a paper its whole appendix.**
`_TEX_NOISE` strips that wrapper because pandoc has no reader for it and
drops the block it wraps, but the rule listed `appendices` and
`subappendices` only. 2609.05354 uses the singular and carries no
`\appendix` command, so its appendix reached the markdown as ONE raw block
and the HTML writer dropped it, reported as a single finding exactly as
the comment above the rule predicted after Neural ODE lost one the same
way. The sixth place to need this fact, and the only one that loses
CONTENT rather than mis-numbering it. Safe because `flat.tex` is written
before `sanitize_tex` runs and every reader that letters an appendix reads
`flat.tex` -- checked, not assumed, since the alternative reverts K180.
*Status: fixed. Untraceable blocks 4 to 3, numbering unchanged.*

### K189

**A run-in heading counted as a missing one, and two books lost their numbers.**
The build refuses to number sections when too few headings can be located
in the original PDF, which is right when they are missing. amsart's
subsections are not missing: the class typesets them inside the paragraph
they open, so no heading line exists to find. Counted in the denominator
they put the bar out of reach -- 11 located of 30 against three fifths --
and both amsart papers shipped with no section numbers at all. The seventh
place to need this fact, and a refusal aimed at a paper whose headings are
absent landed on one whose headings are merely inline. Their own labels
stay empty and their titles print exactly as before; what changes is that
the located headings get their numbers.
*Status: fixed, `ARunInHeadingIsNotAMissingOne`.*

### K190

**The preflight asked whether the advisors exist, not whether they are the
ones that ship.**
`check_advisors` called `os.path.isfile` and nothing else, so four copies
installed once and never refreshed reported as "4 of 4 installed" while
the briefs beside them were edited four times. A referee brief corrected
on 09-06 had still not reached a session on 09-09. `install_advisors.py`
refuses to overwrite a file it did not put there, so between the two of
them nothing could tell a current install from a stale one. Now compared
byte for byte, and the remedy names `--force`, which is what a differing
file actually needs. The middle state is the one under test: a check that
only ever passes is worth nothing.
*Status: fixed, `TheAdvisorCheckNoticesASkippedInstall`.*

### K191

**A heading glued to the line above is not a heading, and nothing says so.**
pandoc reads `### Methods` with no blank line before it as a lazy
continuation of that paragraph: the `###` prints as literal text and the
section never exists. The markdown looks perfectly structured throughout.
It bites every paper read out of a PDF, because the extraction has no blank
lines and a translator told to mark the headings marks them where the title
sits. s41467-021-27672-z had 19 headings in `output.md`, 18 of them glued,
4 reaching the HTML, a 3-entry table of contents and ONE PDF bookmark
across 22 pages; a reader could not navigate the book at all. Normalising
at merge time inserts only blank lines, so it can add no word and merge no
block. After it: 22 headings, 21 entries, 19 bookmarks.
*Status: fixed, `AHeadingNeedsABlankLineOrItIsNotAHeading`.*

### K192

**A wrapped reference entry read as prose and failed the chunk.**
A bibliography extracted from a PDF has no `\bibitem` and no leading
number on a continuation line: an entry opens `48. Kroeger, T.` and runs
on with the article title, which reads like prose because it IS prose,
correctly left in English. `_is_reference_line` is per line, so the title
line failed `untranslated_block` and its words failed `glossary`. Two
fixes: a short gap BETWEEN two reference lines is filled, and the numbered
branch accepts an accented surname, which `[A-Z][a-z]+,` did not.
Flanking on both sides is what keeps a Methods section above the list from
being swallowed, the failure the older cut-at-a-position approach caused.
*Status: fixed, `AWrappedReferenceEntryIsStillAReference`.*

### K193

**A dry run feeds the referee as if it were a translation run.**
`dry_run.py` stages every source chunk as its own output and builds that,
so `untranslated` and `untranslated_block` fail on every chunk by
construction. The build records the tally, and after two dry runs on the
same day the referee raised CHRONIC on both checks: "fired in 3 runs,
nobody has fixed it". Two of those three were dry runs where the firing
means nothing. The signal that exists to separate a repeat from an
accident is the one being fed noise, and it is the referee's most serious
verdict. The tally itself is right; what it is counting is not.
*Status: open, measured. `referee.py history` shows the three runs.*

### K194

**A one-colour image can be real content: look for its soft mask.**
Dropping every image with a single distinct colour removed the seven solid
fills a journal PDF's typesetter had left behind. It also removed 13 real
ones: DeeR-VLA's padlock icons, TinyVLA's `latency` label, OpenVLA's teaser
logos. An icon is often one flat colour whose entire SHAPE lives in an
`/SMask`, so its base pixmap is uniform and looks exactly like a fill.
Across the nine PDFs on hand the separation is total: `colours == 1 and
smask == 0` is junk, `colours == 1 and smask != 0` is content. Count on the
COMPOSITED pixmap and do NOT flatten the alpha afterwards, or the icon
collapses back to one colour and is deleted anyway. Size decides nothing:
the dead ran 18x24 to 301x341 px, a real figure was 282x238.
*Fixed: `pdf_text._image_is_dead` reads the smask xref from `info[1]`.*

### K195

**Heading detection by font produced 222 headings on a 28-page paper.**
The rule looked sound and was measured on the paper that prompted it: find
the fonts setting under 5% of the document whose runs start a line, and
call those headings. On the source paper it returned exactly its ten real
sections. On AlphaQ it returned 222 and on OpenVLA 141 -- `## ViT`,
`## Weights`, `## November 26, 2025`. The cause is not the font rule, it is
[K196](#k196): those papers draw figures in vector, so no image rectangle
exists, the axis labels are never dropped, and the font rule then promotes
them. Heading detection by typography cannot be safe until figure regions
are known on a page with no raster image.
*Reverted. `pdf_text._SECTION_NAMES` matches section names as whole lines
instead, and abstains on everything else.*

### K196

**`is_figure_text` is a no-op on a paper whose figures are vector.**
Dropping text that lies inside a raster image rectangle removes axis
labels and panel letters completely -- 218 blocks on the source paper. It
also does nothing at all on 7 of the 9 PDFs on hand, each of which has at
least one page carrying a `Figure N` caption, hundreds of vector drawing
operations and ZERO rasters. CafeQ has no raster image in 21 pages, so
every tick label and legend entry of every figure goes straight into the
prose there. The test for such a page: `page.get_images()` empty,
`len(page.get_drawings()) > 20`, and text matching `fig(ure)?\.?\s*\d`.
*Status: open. A known limit, and the blocker for [K195](#k195).*

### K197

**A section name repeated across pages is a table column header.**
`Method` is a section name and also the first column of every results
table in a machine-learning paper. Matching section names by text gave
eight `## Method` headings on AlphaQ and seven on MoLe-VLA, each one a
table header reprinted on a new page. No real section name in any of the
nine papers occurred more than twice, so the count is the discriminator.
*Fixed: `pdf_text.section_names_used` refuses a name occurring 3+ times.*

### K198

**A paper that declares `References` must decide its own extent.**
`segment_blocks_by_bibliography` closes a run when a block stops looking
reference-dense. Read out of a PDF this journal's entries arrive as `1.` on
one line, the authors on the next and the journal on a third, so barely a
third of the lines match: the run closed on the first entry, 398 of 7663
characters were exempted, and the other 47 references were dispatched to be
TRANSLATED. A heading declares where the section starts and the next
heading of its rank where it ends; density may not overrule the paper about
its own structure, and now closes only a citeproc list carrying no marker.
The opener must be the SECTION kind: a bare `\bibitem` says an entry
starts, not where the run ends, and swallowed a trailing appendix.
*Fixed: `convert._BIB_SECTION_RE` and the `marked` flag.*

### K199

**`sentence_fidelity` marks down a correct heading.**
The score counts how many of the paper's own sentences survive contiguously
in the extraction. Inserting `## References` between `Received: 20 April
2021;` and `1.` splits a run the score had counted as one hit, so the score
fell from 92/95 to 90/95 while every word stayed. Both lost sentences
straddled a newly inserted heading, and a direct before/after comparison
gave `lost=2 gained=0` with every word verified present. Budget roughly one
sentence per heading, and do not read a small drop as content loss without
checking which sentences moved.
*Status: open, harmless here. The gate is 0.6 and the score is 0.95.*

### K200

**A PDF line beginning with `#` becomes a markdown heading.**
`# Trials`, `# Successes`, `# Modules` and `# LLM layers` are table column
headers reading "number of". Emitted into markdown verbatim they are
headings, and on OpenVLA they outnumbered the real ones. The paper's own
punctuation is not markup.
*Fixed: `pdf_text.escape_markdown` escapes a leading `#`.*

### K201

**An alias can invert the term it is filed under.**
Three of eleven translators stopped on the same defect in one glossary.
"visual-based" was filed as an alias of "non-visual" (비시각), turning "most
of them are visual-based" into its opposite; "testing dataset" was filed
under "training dataset", which reports the accuracy on the wrong split;
"tactile array" and "olfactory array" under "sensing array" erase the
distinction the paper is about. Nothing checks an alias against the sense
of its term, and `consistency_probe` enforces one term one spelling, which
this satisfies perfectly. An alias sharing a word stem is not an alias
sharing a meaning, and a negation's aliases must be negations. It was
caught only because translators questioned a table they were told to obey.
*Fixed in this book's glossary. No check exists for it yet.*

### K202

**pandoc abandons a tabular at a column spec it cannot read.**
`\begin{tabular}{@{}p{0.30\textwidth}p{0.64\textwidth}@{}}` and
`\multicolumn{2}{@{}l@{}}{...}` both defeat pandoc 3.10.2. It does not
error: it emits `<div class="tabular">` with the column letters printed as
PROSE, `expand_raw_latex_tables` sees no `<table>`, and a 24-row notation
table was absent from the book. Fixing only the preamble left it just as
absent; the multicolumn spec was the one that mattered. Width and spacing
are presentation and an HTML table uses neither, so `_clean_colspec` keeps
the alignment letters and drops the rest.
*Fixed: `merge_and_build.normalise_tabular_preambles`, both call sites.
`_latex_fragment_to_html` now also prints pandoc's exit code and stderr,
because throwing the reason away is what made this cost an afternoon.*

### K203

**The colour rewriter swallowed a `$` and deleted the whole table.**
`{\color{red} X}` scopes to its brace; a bare `\color{red} X` in a cell
scopes to the `&`, which is what `_cell_end` finds. Inside maths that is
too far: the `&` sits past the closing `$`, so the rewrite pulled that `$`
into `\textcolor{red}{...}`. Brace counts still balanced, so no check saw
it; pandoc abandoned the tabular and the table vanished. The clue was
pandoc exiting 0 with ONE character of output, which is what an unbalanced
maths span produces.
*Fixed: the scope is clamped to the maths it opened in.*

### K204

**A macro refused for its layout hides the structure inside it.**
`paper_macros` refuses a macro whose body carries commands it cannot
resolve, and checked that against `_PANDOC_READS` alone. `_STRUCTURAL`
names are deliberately never expanded, so meeting one counted as a reason
to refuse. `\beginappendix` is `\clearpage\appendix\section{...}\sffamily`:
refused for the layout, it hid the `\appendix` from the numbering, and a
paper whose appendix prints A, B, D came out G, H, J with fifteen
cross-references disagreeing with the printed paper.
*Fixed: the check reads `_NEVER_EXPAND`, and `_drop_body_layout` removes
the presentation first. Font SHAPE stays: bold and italic carry emphasis.*

### K205

**A font-group rewrite dropped the braces its command needed.**
`_apply_font_groups` turns `{\bfseries X}` into `\textbf{X}` and replaced
the group without keeping its braces. Harmless in prose, fatal as an
argument: `\section*{\sffamily\bfseries Appendix}` became
`\section*\textbf{Appendix}`, and pandoc refused the whole document rather
than one heading. It surfaced only once [K204](#k204) let that macro expand
at all.
*Fixed: the outer braces stay. They are redundant in prose and
load-bearing as an argument, so keeping them is free.*

### K206

**A definition is not an occurrence.**
`\renewcommand{\beginappendix}{...\appendix...}` puts an `\appendix` in the
preamble, and the four walks that letter an appendix read it as the start
of one: everything after the DEFINITION was lettered, so body sections 4,
5.1 and 5.3 printed D, E.1 and E.3. Every structural walk is open to the
same trap, a `\begin{figure}` in a definition included, which is why the
mask went where all of them already pass rather than into the appendix
readers one at a time. A counter format is exempt: `\def\theequation{...}`
declares a convention and `read_counter_parents` exists to read it.
*Fixed: `strip_tex_comments` masks definition bodies by default;
`theorem_declarations` and `read_one_argument_macros` ask to keep them.*

### K207

**`\caption` steps the counter, so a float without one takes no number.**
`float_units` says this in its own docstring and still counted an
`algorithm` nested in a `figure`: the caption belongs to the algorithm's
counter, not the figure's. A paper laying two algorithms side by side in
one uncaptioned `\begin{figure}` numbered two figures it never prints, and
every later figure reference named a number two too high while the captions
under the plots stayed right.
*Fixed: `_nested_counter_spans`, beside the subfigure exemption that was
already there for the same reason.*

### K208

**A corporate author takes no comma.**
`_BIB_LINE_RE` opens an entry on `Surname, F.`, and citeproc writes
`OpenAI. 2024. Title.` for an organisation. One such entry sat between two
reference chunks, split the bibliography run in half, and was dispatched to
a translator as if it were the author's own prose. Google, Anthropic,
DeepMind and every model card cite this way now.
*Fixed: a branch requiring CAPITALISED name words, a year and a full stop,
which is what keeps "The model works well. 2024." out.*

### K209

**`\graphicspath` is a preamble declaration, and the resolver never saw it.**
`\graphicspath{{figures/}}` is how a paper says a bare
`\includegraphics{plot.pdf}` means `figures/plot.pdf`. Of one paper's seven
figures, the five written with the prefix resolved and the two without it
were dropped with a warning, their captions left over blank space. The
first fix read the declaration from `resolve_images`'s own argument, which
is the markdown pandoc already produced: by then the preamble is long gone.
Only two of nine papers on hand declare it, and the other lost nothing.
*Fixed: read from `flat.tex`, which the backend writes for exactly this.*

### K210

**A census must not un-learn a shape when the source is gone.**
`corpus_census.record` surveys `flat.tex` and the style files, and rebuilds
the row from scratch. Re-recording a paper whose temp dir had since been
cleaned surveyed no style files, dropped the `macro in style files` group,
and `xparse-command` went from classified-and-seen to classified-but-never
-seen, which is the state `test_source_lint` exists to fail on. The census
answers whether the corpus has EVER met a shape; absence of the source is
not evidence of absence of the shape.
*Fixed: a known group is merged forward, never replaced by an empty one.*

### K211

**Maths split out of a text group must be reopened with `\ensuremath`.**
`split_nested_math_text` rewrites `\text{A$X$B}` as `\text{A}X\text{B}` so no
flat `$`-scanner mis-closes on the nesting, and X then lands in whatever mode
the group was in. The two are opposite: inside a formula X needs no
delimiters and `$X$` would close the formula it stands in; in a table cell X
needs them, or `\pm` is a text-mode command pandoc drops without a word.
Looped flows shipped `97.9 0.4`, `58.8 1.8` and `12.2 1.9` in table 1, the
three cells that were bold, beside a correct `86.7 ± 1.1` that never nested.
Telling the modes apart needs a scanner that knows every display a paper can
open; `\ensuremath` asks where the answer is certain, and both readers honour
it (LaTeX in a cell, `$$`, `\[`, equation, align; texmath in the prose).
*Status: LOCKED, `test_nested_math_text`. Measured 2026-09-23, pandoc 3.10.2.*

### K212

**`\Cref{a,b}` is one reference to two labels, and both sides read one.**
pandoc hands the list over inside a single bracket, so `resolve_references`
looked up `a,tab:b` as a name and left the reference alone, while
`consistency_probe`'s pattern required a label ALONE inside its parentheses,
which the comma defeats. Twelve raw labels printed across four pages of
Looped flows while the check reported `unresolved references: 0`: the defect
was invisible because the resolver and its check shared one blind spot.
Measured across 27 built books, counting a colon label wherever it stands
adds exactly those twelve and nothing anywhere else.
*Status: LOCKED, `test_merge_and_build.test_multi_label_reference_*`.*

### K213

**A probe that reads the source PDF its own way reads the wrong characters.**
`source_probe` opened the original with a bare `get_text` while `pdf_text.py`
already knew what page furniture is, so a page number joined the stream
between two sentences and was read as a table number. With that fixed it read
`A`: the context that locates a reference site deletes every brace group, but
`\paragraph{Additional inference-time metrics.}` is a run-in heading the page
prints. Either way the probe FAILED a book whose numbers were right, which is
the one thing a check may not do. Both fixed, the references it can verify
rose across eight builds (SINQ 36 to 47) and sections, equations and float
numbers came out identical on every one.
*Status: fixed in `pdf_text.lines_without_furniture`, `source_probe._KEPT_ARG_RE`.*

### K214

**`\iffalse ... \fi` hides a passage as surely as a `comment` environment.**
TeX skips it and so does pandoc, so AdamX's translated text never carried the
disabled "Strongly Convex Losses" subsection. Every reader that counts from
flat.tex did: `strip_tex_comments` removed `comment` blocks and nothing else,
so the heading list gained a section and the equation count read 25 against
the 20 the paper prints. Skipping follows TeX: nested `\if...` levels, an outer
`\else` kept, `\iff`, `\ifthenelse` and `\newif\ifx` not openers, and an
unmatched `\iffalse` deletes nothing. Measured over the eight sources on disk:
the only other body-hiding form is `comment`; `\ifdebug` and `\ifnum\withnotes`
toggle preamble macros.
*Status: LOCKED, `test_comment_environment.FalseConditionalsAreSkipped`.*

### K215

**A section number on its own line above the title is still its number.**
PyMuPDF extracts `1` and `Introduction` as two lines whenever the class sets
them apart with a wide skip, and only `1 Introduction` was read, so those
headings counted as unnumbered and the book printed none. Looped flows, the
demo book, shipped without a section number while its prose said "(5.1절)".
AlphaQ, CafeQ and VLA-Adapter read the same way, which is where K26's "print
no heading numbers" came from. Reading the line above admits table cells
(`11.1` above a row labelled `Looped flows`), so a split number must have one
part per heading level, page furniture goes first, and a title used twice
takes its numbers in order (CafeQ's `2` and `A` "Related work"). Every paper
now reads a sequence matching its LaTeX structure. llncs sets run-in from L3.
*Status: LOCKED, `test_split_line_prefixes`, `test_class_conventions`.*

### K216

**A window unique on one side names a site on that side only.**
`source_probe` locates a reference by the words before it, and required them to
occur once in the PDF. 2609.11716 writes "A detailed derivation is given in
App." twice; the second site's window was unique in the PDF only because an
equation number stood in front of it there, so the probe read the first site's
C.4 against a C.5 the paper's own contents print. The window must also occur
at most once in the source. Captions the same way: AdamX's two bar plots share
their first sentence, the probes were identical, and the second read the
first's "Figure 1". A probe two floats share now locates neither.
*Status: fixed in `source_probe.check_references` and `check_floats`.*

### K217

**A bookmark's depth is the number of headings still open above it.**
PyMuPDF refuses a depth that jumps by more than one, and papers jump all the
time: `\paragraph` headings are h4 directly under an h1 section. The outline
clamped each entry to one below the PREVIOUS entry, which chains siblings:
h1, h4, h4, h4 came out 1, 2, 3, 4, and Looped flows' bookmarks put "Flow and
diffusion models" inside "Looped models". The HTML had them right as siblings;
only the outline was wrong, so no check that reads the HTML could see it.
*Status: LOCKED, `test_outline_depths`.*
