# KNOWLEDGE entries K1–K31

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K1

**Raw LaTeX tables vanish on the HTML path.** pandoc's markdown reader parses
`\begin{tabular}` (and any `\begin{table*}` float around it) as a *raw LaTeX
block*, and a raw block only survives into its own output format. On the HTML
path it is dropped with no warning. Feeding the whole float to
`pandoc -f latex -t html` does not help either, pandoc returns rc=0 and an
empty document for a `table*` float. The bare tabular converts fine, so the
float wrapper must be *replaced* (leaving `\begin{table*}` in place makes it
open a raw block that swallows the injected HTML) and `\caption{}` rendered
separately.
*Status: LOCKED, `RawLatexTableTests`. Measured: 5 tables, 89 of 109 math spans.*

### K2

**Never put a variable font in a CJK stack.** Chromium's PDF writer cannot
subset-embed one; it falls back to **one Type3 font object per glyph**. Text
stays extractable but the file explodes and the glyphs stop being real text.
Measured on one page of Korean: `Noto Serif KR` (VF) → 258 KB / 55 Type3
objects; `HCR Batang` (static) → 33 KB / 0. Check with `page.get_fonts(full=True)`,
`Type3` anywhere in the list means this happened.
To tell VF from static without rendering: a variable font has an `fvar` table.
*Status: LOCKED, `test_ko_stack_lists_no_variable_font`. Environment-specific:
which faces are installed varies per machine.*

### K3

**A shell heredoc / `printf` / `echo` collapses `\\` to `\`.** This silently
strips every row separator out of a LaTeX `tabular` (and mangles `\text`,
`\frac`, `\right` into control characters). The text still looks complete, so
nothing downstream notices. It hit a real translation run, and then hit the
author of the fix four more times while writing it.
**Write files with a file-writing tool or Python, never through the shell.**
*Status: GUARDED, `_validate_chunk_latex` fails the merge and names the chunk;
`LatexStructureGuardTests`. The guard deliberately does not compare raw
backslash counts, because the translation prompt allows deleting line-ending
backslashes.*

### K4

**An unscoped `max-width` media query fires while printing.** Chromium's print
layout sets the initial containing block to the *page area*: A4 with 18mm side
margins is 174mm = **657.6 CSS px**, which is under 768px. So a
`@media (max-width: 768px)` block matches and quietly drops headings, tables
and code to phone sizes. No A4 margin escapes this, even 15mm gives 680px.
Scope every responsive block to `@media screen and (...)`.
*Status: LOCKED, `test_responsive_blocks_are_scoped_to_screen`.*

### K5

**The print block must come last in the stylesheet.** At equal specificity the
later rule wins. The `@media print` block used to sit *before* the
math/figure/table rules, which silently overrode it.
*Status: LOCKED, `test_ebook_template_print_block_is_last`.*

### K6

**`--user-data-dir` is load-bearing for headless Chrome.** Without a distinct
profile, launching `chrome.exe` while the user's Chrome is running hands the
command line to that browser and **exits 0 having produced nothing**. Combined
with the fact that `--print-to-pdf` always exits 0, the exit code carries no
information at all, post-conditions are the only real check.
*Status: LOCKED, `test_user_data_dir_is_the_given_profile_dir`,
`test_fails_when_exit_zero_but_no_file`.*

### K7

**Do not probe a browser with `--version` on Windows.** A running Chrome
intercepts the command line, prints "opening in existing browser session" and
exits 0 without a version string, so the probe validates binaries that cannot
render and rejects nothing. Use `os.path.isfile`.
*Status: LOCKED, `test_does_not_probe_with_version`.*

### K8

**`chrome --headless --print-to-pdf` DOES honour `@page { size / margin }`.**
This is worth knowing because the CDP `Page.printToPDF` API does *not*, unless
`preferCSSPageSize: true`. Verified by rendering and reading `page.rect`:
594.96 × 841.92 pt = 209.9 × 297.0 mm. Default paper is Letter, so a missing
`@page` is how you get Letter output.
Chromium implements **no `@page` margin boxes** and no `target-counter()`, which
is why folios are stamped by PyMuPDF and TOC page numbers need a two-pass
render.
*Status: measured 2026-08-20, Chrome 149. Re-verify after a major Chrome bump.*

### K9

**arXiv PDFs routinely ship an empty `/Title`.** Any "first `#` heading"
fallback therefore names every paper after its own Introduction. The LaTeX
`\title{}` in `flat.tex` is authoritative and always available on the arXiv path.
*Status: LOCKED, `LatexTitleTests`.*

### K10

**A paper with a precompiled `.bbl` and no `.bib` leaves `[@key]` unresolved**:
citeproc has nothing to read. But the inlined `\bibitem` list *is* the
numbering, and `flat.tex` keeps every `\label` in float order, so both citations
and `(fig:x)` / `(tab:x)` resolve deterministically. No guessing from filenames.
Resolve nothing rather than guess: a wrong figure number is worse than a visible
unresolved marker.
*Status: LOCKED, `ReferenceResolutionTests`.*

### K11

**Short CJK headings defeat a naive text search.** Korean section names are
routinely two characters (서론, 방법, 실험, 결론). A minimum-length filter drops
them; searching for them blindly matches prose. Match against *heading-sized*
lines instead: collect span sizes, take the modal body size, and consider only
lines above ~1.12× it.
*Status: in `chromium_pdf._heading_index`. Behavioural, not unit-testable
without a rendered PDF.*

### K12

**PyMuPDF block bboxes are glyph EM boxes, not ink.** A heading with tight
`line-height` reports a top margin ~1mm smaller than what actually prints,
because the font ascent overshoots its own line box. For "does this look right
on paper", rasterise and scan for non-white pixels. `layout_probe` reports both
and uses ink for pass/fail, except the bottom margin, where the stamped folio
lives by design, so that one comes from the line boxes.

### K13

**Korean print typography, for A4.** Aim for **35–45 Hangul per line**; beyond
that the eye loses the line. Hangul advance in a typical face is ~0.966 em, not
1.0, the measure arithmetic depends on it. Korean needs *looser* leading than
Latin: syllable blocks fill ~0.95 em of ink with no ascender/descender rhythm,
and many CJK faces already have a ~1.44 em natural line box, so `line-height:
1.5` is nearly set solid. Current default: 11.5pt / 1.75 / 18mm sides → 44.4
chars per line, 36 lines per page (both confirmed by measurement).
**Do not justify.** Chromium implements no `text-justify`, and hyphenation
cannot fire under `lang="ko"`, so all slack lands in word spaces, a wrapped
long Latin term can open a 4× river. Ragged right has no such failure mode.
Use `word-break: keep-all` with `overflow-wrap: break-word` (not `anywhere`:
`anywhere` shreds English headers and measurements mid-token in table cells).

### K14

**In this pipeline `h1` is every top-level section, not a chapter.** A paper's
Introduction / Method / Experiments are all `h1`, so `break-before: page` on
`h1` cost 4 extra pages on a 17-page paper and left ~4.7 pages of trailing
whitespace (vs ~0.9 without). Hence `section_break` defaults to **off**.
*Status: `layout.PRINT_PROFILES`. Measure before assuming a heading level means
what its name suggests.*

### K15

**A bare backslash inside injected HTML eats the next `<`.** The markdown reader
still applies backslash escapes inside a raw HTML block, so `<mi>\</mi>` became
a literal `</mi>` on the page. Two causes worth knowing: pass `--mathml` to
fragment conversions (without it pandoc emits raw TeX inside a span), and escape
backslashes as `&#92;` in anything injected: MathML keeps the original TeX in
`<annotation>`, so the block is full of them.
*Status: LOCKED, `test_backslashes_are_escaped_in_injected_html`.*

### K16

**A fidelity gate that counts the wrong thing is worse than none.** The table
check counted only *markdown* tables, so it printed "1 table, OK" while five
raw-LaTeX tables were being dropped. When adding a gate, ask what it does *not*
count.

### K17

**pandoc silently drops any LaTeX environment it treats as metadata.**
`\begin{abstract}` goes into document metadata, and converting to markdown
without `--standalone` discards it -- so every arXiv paper lost its abstract,
1500+ characters of the most-read part, with no warning and no gap in the
output to notice. `\begin{IEEEkeywords}` goes the same way. Rewrite them into
`\section*{...}` before conversion so they stay content. Starred, because a
numbered Abstract makes the Introduction section II.
*Status: LOCKED, `FrontMatterTests`.*

### K18

**`\IEEEPARstart{T}{raining}` is a word, not decoration.** IEEE's drop-cap
macro splits the first letter from the rest, so passing it through untouched
loses a real word from the first sentence and prints the macro as code.
Multi-line commands need brace-balanced removal too: `\markboth{...}` wraps
across two lines, and dropping only its first line left `FEB 2025}` stranded
mid-page.
*Status: LOCKED, `LatexLeftoverTests`.*

### K19

**`\[x\]` in generated markdown is an escaped bracket, not display math.**
pandoc's markdown *writer* escapes a literal `[object]` as `\[object\]`; the
*reader* then sees `\[...\]` and, with `tex_math_single_backslash` enabled,
re-reads it as display math -- so the word printed in math italic. Unescape
only when the content is plainly not math; this paper uses `$...$` exclusively,
so nothing real was at risk.
*Status: LOCKED, `test_escaped_brackets_stop_being_display_math`.*

### K20

**Strip LaTeX comments before reading structure out of a `.tex`.** This paper
has a `%\subsection{...}` the authors commented out. Counting it consumes a
letter and shifts every heading after it, so "D." silently becomes the wrong
section. The same applies to floats. And when the reconstructed ladder does not
line up 1:1 with the translation, label *nothing*, a heading numbered D that
is really E is worse than an unnumbered one.
*Status: LOCKED, `SectionNumberingTests`.*

### K21

**A 2-column Korean translation of a 2-column paper is not possible on A4.**
Hangul advance is ~0.966 em against ~0.5 em for Latin, so a column that holds
45 English characters holds 21 Hangul, half the 35–45 comfort band. Reaching
35 in an 84 mm column needs ~7 pt type. Restore *navigability* instead: the
original's section numbering (I./A./1)) plus the English heading in
parentheses lets a reader find the same section in the source.

### K22

**Do not infer document structure from formatting.** Nine of ten captions
arrived as `**Bold lead-in.** rest` because their LaTeX opened with
`\textbf{}`; the tenth did not, and a bold-based detector dropped it. Whether a
float has a caption is a fact recorded in the source, read `flat.tex` and look
it up. Same lesson as K10: resolve from the source or not at all.
*Status: LOCKED, `CaptionSourceLookupTests`.*

### K23

**Raw HTML survives the HTML path and nothing else.** pandoc drops it when
writing DOCX, so anything injected as HTML silently disappears there. This bit
twice in one session: figure captions as `<figure>` emptied book.docx of all
ten images (5.4MB -> 25KB), and tables as `<table>` left it with **zero**
tables while every check printed OK, the table gate reads the HTML. Prefer a
native markdown construct (`implicit_figures`, pipe tables) so every writer
sees real structure; inject HTML only where the HTML path alone needs it, and
build the other path its own copy.
*Status: LOCKED, `tests/format_probe.py` checks tables and images in DOCX,
EPUB and PDF; verified against the reintroduced bug.*

### K24

**Writing a finding down does not stop it happening.** K3 (shell heredocs eat
backslashes) was already in this log, with a merge-time guard, and it still
fired four more times in one session, destroying a test fixture outright,
because the guard sits at *merge* and the mistake is made at *authoring*. A
lesson only holds where the mistake is made: put the check in the authoring
step, or remove the sharp edge. Treat a repeat of a logged finding as evidence
that the mechanism is in the wrong place, not that someone forgot.

### K25

**Verify each output format, not the one you happened to look at.** The layout
probe measures the PDF, thoroughly, and that is exactly why two DOCX
regressions shipped unnoticed. A gate that covers one artifact reads as
coverage. When adding a check, ask which artifacts it does *not* look at
(see K16 for the same mistake at the level of what a check counts).

### K26

**Section numbering belongs to the document class, so it cannot be derived from
the .tex, read it off the source PDF.** Four papers, four answers: IEEEtran
prints `I.` / `A.` / `1)`, ICML's article prints `1.` / `2.1.` / `2.1.1.`
(appendix `A`, `A.1`), ~~and CafeQ and AlphaQ print no heading numbers at all
while their body still says "Section 4.1", the class hides the number, `\ref`
still returns the counter~~ (wrong: both print `1`, `2.1`, `A.1` on a line of
their own, which only the joined form missed; see [K215](#k215)). The
hard-coded IEEE ladder mislabelled all 41 of
SINQ's headings. `config.txt` records the input PDF; match each heading title
against it and use whatever prefix the page shows, `''` included.
*Status: LOCKED, `SectionNumberingTests` in tests/test_merge_and_build.py.*

### K27

**Strip presentation-only LaTeX before pandoc WRITES the markdown, not after.**
`\cellcolor` does not merely print as literal text. pandoc emits wide tables as
*simple tables*, whose columns are the positions of the dashes in the ruler
line; a cell carrying `` `\cellcolor{customblue!30}` `` overruns that ruler, and
reading it back splits the row at the ruler column instead, inside the
command, tearing it in half (`\cellcolor{cus` | `tomblue!30}`). Cleaning it
downstream cannot help: the damage is in the layout. Watch for macro
*definitions* too: SINQ has `\newcommand{\ours}[1]{\cellcolor{...}#1}`, two
definitions that pandoc expanded into 326 occurrences.
*Status: GUARDED, `sanitize_tex` in arxiv_backend.py, applied to the copy
handed to pandoc; flat.tex keeps the original as the fidelity reference.*

### K28

**pandoc's TeX reader implements none of the pre-LaTeX2e font switches and
fails the WHOLE formula on one.** `{\rm max}` does not degrade to "max": the
entire `$...$` fails to parse and reaches the page as literal source. CafeQ:
20 occurrences, 13 unrendered formulas, 90 visible backslash-commands.
Rewrite to `\mathrm{...}` (or to the bare operator, since `\mathrm{\min}` is
not valid TeX either).
*Status: LOCKED, `normalize_math_commands` tests.*

### K29

**`\paragraph` and `\subparagraph` are heading rungs.** pandoc turns them into
`####`, so a reader that counts only `\section`/`\subsection` comes up short
and the 1:1 ladder check refuses to number anything. This silently disabled
section numbering on all three of SINQ (42 vs 45), CafeQ (17 vs 25) and AlphaQ
(33 vs 39). They take no number of their own (every class here leaves them
below `secnumdepth`) but they occupy a rung.
*Status: LOCKED, `read_tex_headings` tests.*

### K30

**A `re.sub` replacement built from document text is a template, not a
literal.** A heading carrying math (`$\ell_2$`) put a backslash into the
generated TOC, and `re.error: bad escape \e` killed the build *after*
book.html was written and *before* the DOCX, EPUB and PDF existed. Two of three
papers produced no PDF at all. Always pass a callable. This is the second time
this exact bug has appeared in this file (see K24: fixing it in one call site
does not stop it in another).
*Status: GUARDED, every `re.sub` with a computed replacement in scripts/ now
takes a callable; audited 2026-08-20.*

### K31

**One image is not one figure.** A multi-panel float is ONE figure with panels
(a)(b)(c). Treating each image as its own figure made the caption-finder take
the *next panel's image line* as the current panel's caption and fold it into
the alt text (two of SINQ's thirteen images vanished from every output) and
consumed three figure numbers for one float, so every later figure was numbered
too high. Map panels to floats by FILENAME, never by position: SINQ has 17
`\includegraphics` and 13 image files, because tikz pictures and unresolved
graphics leave nothing behind.
*Status: LOCKED, `figure_panels` tests; figure numbers verified against the
source PDFs (14 checked, 0 mismatches).*
