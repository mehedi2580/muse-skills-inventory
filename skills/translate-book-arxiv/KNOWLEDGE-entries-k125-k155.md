# KNOWLEDGE entries K125–K155

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K125

**`meta_evidence` rejected a quote for a character the pipeline itself made.**
pandoc's reader smartens quotes and `_WRITER` ends in `-smart`, so the writer
never turns them back: the chunk says `Zhang’s` where `flat.tex` says
`Zhang's`. An agent copying the author faithfully fails a check whose whole
purpose is to catch text that was NOT copied, 166 right, one invisible
apostrophe wrong, and the price is a re-translation. Fold U+2013, U+2014 and
the four curly quotes on both sides; not the ellipsis, which the corpus shows
pandoc never makes in prose. It cannot excuse a bad quote: over all 246 metas
the four real failures keep their prefixes to the character (52/127, 23/111,
12/47 twice) folded or not. ~~An earlier count said 1055 exact, 0 absent~~:
that glob saw 131 of 246 and excluded the book whose quotes fail (K129, H37).
*Status: LOCKED, `tests/test_meta_evidence_typography.py`.*

### K126

**A heading with maths in it cannot be found by its own text.**
MathML sets `$y$` from the Mathematical Alphanumeric Symbols block, so the page
carries U+1D466 while the heading read back out of the HTML carries an ASCII
`y`. The two never compare equal, and shortening the probe cannot help, every
prefix starts with the character that differs. Maynard's three maths headings
were the three contents rows printed with a blank where the page number goes,
and the three bookmarks missing from the outline. The build said
`Print TOC: 8/11 page number(s) resolved`, which reads as a statistic rather
than a defect, and that is why it stood. NFKC folds the block back to letters.
*Status: LOCKED, `tests/test_toc_math_headings.py`.*

### K127

**A `\\` inside `\substack{}` is not a row of an align block.**
`source_probe` modelled rows as `body.count('\\\\') + 1`, and Maynard writes 74
`\substack{a\\b}` plus three nested `cases`. The probe claimed 167 numbered
equations about a paper that prints 106 and failed a book whose numbering was
never in question: K124's shape again, a check reading structure it should
have skipped. Rows break only at brace depth zero and environment depth zero.
That took 167 to 121; the remaining fifteen were all inside K128's `comment`
blocks, and the last one was `(6.15)`, which shares a line with its equation
and so was never extracted. Counted properly: 106 against 106.
*Status: LOCKED, `tests/test_align_rows.py`, `tests/test_printed_equations.py`.*

### K128

**A section the author commented out counts as one the translation lost.**
`\begin{comment}...\end{comment}` hides its contents as completely as a `%`
does, and `strip_tex_comments` only knew about `%`. Maynard leaves a 54-line
block holding `\section{Motivation}`, two theorems and fifteen numbered
equations, so the heading list came back 11 against the translation's 10 and
the build printed "refusing to guess" and shipped the whole book WITHOUT
section numbers, over a section the author had already deleted. Every caller
of `strip_tex_comments` reads flat.tex to learn structure and none of them
produces shipped content, so that is the right place to drop it.
*Status: LOCKED, `tests/test_comment_environment.py`.*

### K129

**Every `meta_evidence` failure the corpus has is markup, not memory.**
Four quotes across the whole store fail, all TinyVLA (2409.12514v5), and none
is a reconstructed sentence: two dropped an injected token that was part of the
chunk text (`⟦C0021⟧` and a `[@citekey]` bracket) and two are the SAME quote,
where the agent wrote `$\rightarrow$` into JSON without escaping the backslash,
so `\r` decoded to a carriage return and left `$ ightarrow$`. The intended text
matched byte for byte. ~~R2 read these as quotes retyped from memory~~ and the
guidance it produced, "whitespace is the only thing forgiven", addresses
none of the three causes. The brief is the place to fix them: keep injected
placeholders and citekeys inside the quote or cut short of them, and never put
a backslash in a JSON string you have not escaped.
*Status: measured 2026-09-02 over 246 metas in 21 temp dirs; see REFEREE.md R5.*

### K130

**"pandoc numbers it, so it is out of reach" was about pandoc, not the book.**
`**정리 1**` is characters in `output.md`, and the build rewrites that line as
routine, `number_sections` and `resolve_references` already do. K113 waved
`[within]` away on that reasoning; K119 had caught the same reasoning once and
carved theorem-likes out anyway. Worse, `_NEWTHEOREM_RE` captured only the
LEADING optional argument, so `[section]` was never ignored; it was invisible,
and the test pinning the claim asserted a group that was always None. Maynard:
35 references disagreed with the paper and none agreed. Both halves have to
move together; fixing references alone leaves prose saying 정리 1.1 over a
declaration saying 정리 1. Free catch: `\newtheorem*` prints no number and
pandoc invents one, six in Maynard that no check could see.
*Status: LOCKED, `tests/test_theorem_statements.py`; 0 agree → 34 of 35.*

### K131

**One chapter of a book, shipped alone, still numbers everything `5.x`.**
randmat is `\documentclass{book}` with `\setcounter{chapter}{5}` before its
first section and no `\chapter{}` at all. Its own text writes "Theorem 5.39",
"Section 5.4.3", "(5.25)" (258 dotted references, not one plain) and the
pipeline had nothing that could produce the `5`, so every number came out flat
and all 157 disagreed. The prefix is in the SOURCE, not only in the PDF. Apply
it only when the counter is set and never advanced: a document that really
uses `\chapter{}` has a prefix that moves, and pinning it would be worse than
leaving it flat.
*Status: LOCKED, `tests/test_fixed_chapter_prefix.py`; 0 agree → 157 of 157.*

### K132

**"Not defined in this document" is the wrong test for "readable".**
The alias rule drops a macro whose body is a single command not itself defined
here, written for `\let\gev\GeV`, which swaps one unreadable name for another.
`\def \< {\langle}` has exactly that shape and points at a command texmath
knows perfectly well, so the rule deleted the definition it exists to protect:
randmat printed 48 formulas as source over `\<` and `\>`. Nine papers lose
macros to it and 17 of the 22 distinct targets render. Shape cannot separate
the two cases and only the target can, so ask pandoc, one batched call,
cached; when pandoc is absent every answer is False and the old, conservative
behaviour returns.
*Status: LOCKED, `tests/test_math_macros.py`; randmat 48 unrendered → 0.*

### K133

**Removing a command from a raw inline leaves a code-span delimiter.**
pandoc hands `\index{...}` through as `` `\index{Condition number}` ``. Dropping
the command the ordinary way leaves an empty pair of backticks, and an empty
pair opens a code span that runs to the next one, swallowing the `$` on either
side. randmat's 79 markers went from printing as literal text to taking 29
formulas down with them, a repair that broke more than it fixed.
`arxiv_backend.strip_latex_cruft` already knew this (`_EMPTY_CODE_RE`); the
span has to go with the command. Dropping the terms is a REDUCTION (the paper
has an index, the book does not) so the build says so rather than letting one
more loss pass unremarked (K110).
*Status: LOCKED, `tests/test_index_terms.py`.*

### K134

**Inside `tabbing`, `\>` is a tab stop, and pandoc expands it anyway.**
The environment rebinds `\>`, `\=`, `\<`, `` \` `` and `\'` for its own length.
Shor's preamble says exactly why he had to work around that,
`\newcommand{\tab}{\>}` with the comment "making tabbing environments
accessible despite ket notation", then `\renewcommand{\>}{\right\rangle}`. Our
conversion knows no scope, so all 29 tabs in his three algorithm listings
became `\right\rangle` and the pseudocode shipped reading
`\right\rangle for {\it i} = 0 to {\it l}`. Only a REDEFINED tab command can be
damaged, which is the guard; one paper in the corpus trips it. Four spaces is
what `unwrap_tabbing` makes of a stop anyway.
*Status: LOCKED, `tests/test_tabbing_tabs.py`.*

### K135

**The paper's own shorthand, resolved from the `.sty` it ships.**
A `.sty` is never `\input`, so pandoc never sees the definition and the name
reaches the book: resnet printed `\ie` mid-sentence 5 times where its PDF
prints "i.e." 5 times. Handing pandoc the definitions is WORSE, measured:
dtrt.sty's real `\parhead` made it emit nothing for 13 headings, and
`\onedot`'s `\futurelet` came out `*i.e*..`. `scripts/paper_macros.py` resolves
instead, refusing on machinery, on a discarded argument, and on what pandoc
reads better: `\cite`, `\url`, `\newblock`, Shor's `\tab` (a tabbing STOP;
deleting it flattens three listings). One definition per conditional branch is
settled by the PRINTED paper: spectre's 14 author notes go, its PDF having 0.
*Status: done 2026-09-02. 1418 calls, 17 papers, no prose word lost.*

### K136

**"A lone trailing backslash is never valid LaTeX"; it is: `\ `.**
`math_guard`'s row-separator repair restores a `\\` that pandoc's reader
truncated to `\`, and its pattern allowed whitespace before the newline on
that written justification. The control space is exactly that shape, and Shor
writes `R_j \ = \ ` before an `array`. The repair made it a row separator
inside an `equation`, texmath refused, and both his gate-transition tables
printed as source in a shipped book. Bisected: the stray `\\` was the sole
cause, `\\*[.5ex]` renders. Corpus-wide the loose form matched two spans and
both were this; the narrow form (nothing between backslash and newline) keeps
all thirteen real repairs in the same paper. A claim of provable safety in a
docstring is still a claim.
*Status: LOCKED, `tests/test_row_separator_repair.py`; Shor 21 unrendered → 0.*

### K137

**A panel takes its letter from `\caption`, not from its position.**
Two faults in one caption. `build_subfigure_letters` scanned only `figure`,
while `_label_token_re` in the same file already accepts
`SC|wrap|sideways|long|floating`, so Neural ODE's `wrapfigure` yielded no
panels and all three `\subref` printed as LaTeX beside the plots they point
at. Lettering by position then gave the last panel `d`: `subcaption` steps the
sub-counter on `\caption`, and the third of the four panels is a legend with
none. The paper prints (a) (b) (c), read out of its own PDF. Both halves are
the same lesson, a float scanner that knows fewer spellings than its
neighbour, and a counter modelled by position instead of by what advances it.
*Status: LOCKED, `tests/test_panel_letters.py`; 3 unresolved → 3 resolved.*

### K138

**The content is in a different argument for each `\icml` command.**
`\icmlauthor{#1}{#2}` sets `\mbox{\bf #1}` and reads #2 as affiliation KEYS;
`\icmlaffiliation{#1}{#2}` keys on #1 and stores #2, read out of
`icml2026.sty`, because backwards an affiliation key prints where a name
belongs. Anything without exactly two arguments is refused, and the enclosing
`icmlauthorlist` goes with them (K110).
~~SINQ's authors appear zero times in its own book.~~ **Wrong, and the mistake
is the lesson:** that was counted in `output.md` (the BODY) while the
pipeline routes authors to the METADATA, which is why `\twocolumn[...]` is
dropped. SINQ's PDF prints "Lorenz K. Müller" and its EPUB `dc:creator` carries
all six. Measure the artefact, not the intermediate.
*Status: LOCKED, `tests/test_icml_front_matter.py`.*

### K139

**Eight books say "Unknown Author" about papers that name everybody.**
The title page takes the author from the source PDF's metadata, and arXiv's
GenPDF routinely leaves `/Author` empty; the names are in flat.tex either way.
An author BLOCK is free-form LaTeX with a convention per class, so this reads
the simple forms and REFUSES the rest; refusing costs nothing, the page keeps
saying what it says today. The refusal has to be ALL-OR-NOTHING: dropping only
the fragments that would not parse printed seven of Attention's eight authors
(`{\L}ukasz Kaiser`) and seven of GAN's eight (a dagger on Sherjil Ozair), and
a list missing someone is as wrong as one naming the wrong person and harder to
notice. Accepted and checked name-by-name against the source PDFs: ddpm, gpt3,
higgs_atlas, maynard, palm, planck, randmat, shor, unet, SINQ.
*Status: LOCKED, `tests/test_latex_authors.py`.*

### K140

**An offset measured in one string, applied to another, lines up by luck.**
`paper_macros` protects each definition site so a rewrite cannot turn
`\newcommand{\etal}{et~al.\ }` into `\newcommand{et al. }{...}`, and it used
the span recorded when the definition was READ, out of whichever `.sty` or
`.tex` it came from, to index the document being rewritten. In the pipeline
those two are the same string, so every span landed and nothing looked wrong.
Where they differ the span covers an arbitrary stretch of prose, and every
macro inside it is skipped without a word, invisible in exactly the way
K110's swallow is. A position belongs to the text it was found in; find it
again in the target.
*Status: LOCKED, `tests/test_paper_macros.py`.*

### K141

**Two definition forms `read_definitions` does not read, both silently.**
It recognises `\newcommand`, `\renewcommand`, `\providecommand`,
`\DeclareRobustCommand` and `\def`: every form ending in a `{body}`.
`\let\foo\bar` binds a NAME to another and has no body; xparse writes its
signature as `{ s O{} m }`, not `[n][d]`. Neither is collected.
**Measured on the artefact and declined.** Five papers hold 399 `\let`
bindings; 19 names are called in a body and 6 reach an artefact, every one a
command pandoc reads itself, a layout directive correctly dropped, or front
matter already handled. None is an author's shorthand: classes `\let` in
PREAMBLE machinery, so the census reads 14 of 21 and the page cost is nil.
*Status: declined on measurement 2026-09-04; xparse is 1 paper. Reopen only
with a paper whose `\let` name reaches a page.*

### K142

**The argument-taking maths macro gap is two tokens in one paper.**
`read_math_macros` drops any body containing `#` (`merge_and_build.py:1192`)
and `paper_macros._take_args` is exactly the expander that gap asks for, so
routing one into the other looks obvious. Measured over the finished
artefacts instead: 219 such tokens survive, of which 188 are SINQ's
`\ours`/`\others` (table-cell colour, already resolved) and the rest are
`\url`, `\doi`, `\natexlab` and bibliography plumbing that pandoc reads or
that is never expanded on purpose. One is a formula: ddpm's `\Eb`, twice.
The definitions named as the cost (unet `\vec`, planck `\tens`, ddpm `\kl`)
reach no artefact, so those formulas already render.
*Status: measured 2026-09-03, not attempted, the trade is K121's maths path against two tokens.*

### K143

**The EPUB is not byte-reproducible, and only the cover moves.**
Three builds from identical inputs gave 770,118, 745,918 and 868,155 bytes.
`book.pdf` came out byte-identical every time and so did every HTML, so the
first reading, that the build is unstable, is wrong. Unzipped and compared
entry by entry, 31 of the 32 are identical and the whole swing is
`cover_image.jpg`, 198,149 against 101,048. `--cover` is optional and was not
passed, so Calibre draws one from the metadata itself and its rasterisation
varies run to run. Nothing a reader reads is affected. Worth knowing before
someone checksums two EPUBs and goes hunting for a defect in the text.
*Status: measured 2026-09-03. Pass `--cover` for a stable one.*

### K144

**A store keyed on a raw arXiv id holds two rows for one paper.** The census
had 24 rows for 21 papers: a caller passing `--arxiv-id 2509.22944` and
detection returning `2509.22944v4` each opened their own, and all three such
pairs agreed marker for marker AND count for count. `digest` prints
`len(users)/len(papers)`, so a doubled paper inflates the numerator of every
shape it carries and the denominator of every shape it does not: `\let` read
16 of 24 shipped style files and reads 14 of 21. `paper_id` strips the
version only when the rest is shaped like an arXiv id, so `planck` and `adam`
keep their names. The folder path already collapsed `_temp_dryrun` to one
key; the arXiv path had been left out of the same rule.
*Status: LOCKED, `test_both_spellings_of_one_id_are_one_paper`; store
migrated 24 -> 21 rows, three merges, no count differed.*

### K145

**A brace fault in the paper's own `.bib` stops the whole conversion, while
that paper still builds on arXiv.** 2609.02862's `cas-refs.bib` ends line
3002 with `Br.\}`, an ESCAPED brace, so `School = {` never closes and pandoc
meets `@Article` where the entry's own brace belonged, exiting 25. BibTeX
forgives it; 2 of the 376 entries fail to balance. Not a stray template
file: 22 of the 50 keys the body cites live only there. Repair by hand does
not help either, because the work directory is rmtree'd and re-unpacked
before every run, so the edit is gone before pandoc reads it.
*Status: open, measured 2026-09-04, pandoc 3.10.2. The failure now names
whose file it is and says the edit will not survive. Nothing today keeps
both the equations and the citations of such a paper.*

### K146

**The guard against a silent downgrade read the wrong variable, so the one
flag it was written for slipped past it.** `convert.py` refuses to fall back
to calibre when the arXiv backend was chosen deliberately, and it tested
`args.backend`. `--arxiv-id` never sets that: it reaches BACKEND_ARXIV inside
`select_backend`, with `requested` still `auto`. So a caller who passed the id
alone got the calibre path and a book with no equations in it. 2609.02668
came out that way, 13 chunks and 26 display spans off pdftohtml, no inline
maths at all. Two places were deciding one judgement; now `backends` owns the
predicate and `convert.py` asks it.
*Status: LOCKED, `ArxivWasExplicitTests`; the same command now exits 1 and
writes nothing. Fixed 2026-09-04.*

### K147

**texmath drops a whole formula over an accent whose argument is a command.**
`\widetilde\mathbf{A}` is what LaTeX accepts and typesets; pandoc wants a
brace, refuses the entire span, and prints it as literal TeX. Measured
against pandoc 3.10.2: `\widetilde`, `\widehat`, `\bar`, `\vec` and `\tilde`
each fail on `\accent\style{x}` and each render on `\accent{\style{x}}`, so
the fault is the missing brace and not the one command a paper happened to
use. VLA-Adapter printed six equations that way and `leak_probe` counted 75
fragments of them. The rule runs AFTER the legacy font pass, because
`\bar\cal{C}` only becomes `\bar\mathcal{C}` there.
*Status: LOCKED, `AccentArgumentBraces`; VLA-Adapter 6 raw spans to 0, 12
arguments braced, `leak_probe` PASS.*

### K148

**A paper can letter its appendix floats by declaring it, not by scoping the
counter.** VLA-Adapter gives each of its nine appendix sections a
`\renewcommand{\thefigure}{A\arabic{figure}}` and a `\setcounter{figure}{0}`,
lettering A to I, so its Figure A1 is that counter's ninth figure. Section
scoping, which prints `Table 3.1`, was already read; this shape was not.
Numbering straight through sent 17 cross-references at the wrong float while
the book stayed self-consistent: only `source_probe`, reading the number off
the original PDF, could see it. Read what the source declares, never evaluate
TeX: a prefix that is itself a command is skipped. Blast radius measured, 0
floats move in the 9 other papers on disk.
*Status: LOCKED, `tests/test_appendix_float_numbers.py`; source_probe went
41 agree / 17 disagree to 58 / 0.*

### K149

**A prefix label doubles too, and the code said it could not.**
`drop_doubled_labels` handled `4.1절 절과` and skipped every prefix format on
a note claiming the two could not collide. The source writes `Figure
(Figure_teaser)`, `resolve_references` replaces the parenthesised key alone,
and the label word in front of it survives: VLA-Adapter shipped `그림 그림 1`
and `표 표 2` twenty times. The old note held only while translators left
that word in English. The digit is what separates a real doubling from
`그림 1 그림자`, so the prefix rule anchors on it. K33's shape, in the half
that was never covered.
*Status: LOCKED, `test_a_prefix_label_doubles_in_front_of_the_number`;
20 to 0, and the old guard still passes.*

### K150

**A chunk of machine tokens can only come back identical.** VLA-Adapter's
last chunk is three footnote definitions holding one bare URL each. Nothing
in it is prose, so `untranslated` failed it and asked for a re-translation
that could only produce the same bytes and fail again. Third instance of one
rule: `is_all_references` and `has_no_prose` already encode it, and
`_strip_verbatim` already knows which regions are correctly Latin, so what it
leaves is what a translator was actually asked to render.
*Status: LOCKED, `NothingToTranslateTests`.*

### K151

**A flex container drops the first child of a formula wider than itself.**
`math[display="block"] { display: flex }` centred display equations correctly
for a year. VLA-Adapter's equation (3) is as wide as the text column, and
printed starting at a bare `=`: `\widetilde{\mathbf{A}}^1_t` was absent from
the PDF content stream -- no glyph, not even a zero-width one -- while the
MathML handed to Chromium held it. Short equations are unaffected, which is
why no book caught it. Centring `math > semantics` instead (fit-content,
`margin: 0 auto`) keeps the element full width for the number's `right: 0`
and paints the formula whole; measured identical to flex on a three-row
`aligned` block and on a matrix. Supersedes the advice in K63.
*Status: LOCKED, `DisplayMathCenteringTests`.*

### K152

**Re-rendering an element on its own does not reproduce its layout in the
book.** A probe was built to choose a font size that would keep a wide
formula clear of its equation number. Alone on a page, carrying the book's
own stylesheet, equation (3) shrank with its size exactly as arithmetic says
-- 463pt to 410pt at 0.94em. In the book the same element at the same size
did not move at all: there the formula is wider than its box, Chromium
compresses the spacing to fit, and the painted width stays pinned at the box
width from 1.0 down to 0.90. The probe certified 0.94em, the build log
announced a reduction, the page was unchanged. K138 says measure the
artefact, not the intermediate; an isolated re-render of part of the artefact
is an intermediate too.
*Status: LOCKED, `SteppingDownUntilItFits`; `equation_fit` measures book.pdf.*

### K153

**The merge stripped the indentation off each chunk's first line.** A chunk
boundary can land inside a code listing: VLA-Adapter's chunk0012 begins
`            # RoPE`. The translator kept all twelve spaces; `content.strip()`
at the join took them, and at column zero `#` is a heading. The book shipped
an H1 reading "RoPE", with a table-of-contents entry, between two halves of
one class definition. Source and translation were both correct, so nothing
that reads a single chunk could see it -- the defect exists only at the seam.
Section numbering had been refusing for the same reason: the extra heading
was what made the count disagree with flat.tex.
*Status: LOCKED, `TrimmingAChunk`, `TheJoinedDocument`.*

### K154

**A `\ref` inside a protected float reaches pandoc, which prints the key.**
Table floats never meet `resolve_references`, so twenty captions read
`[TableD1]`, `[AppendixG]`, `[Figure_LIBERO]`. Substitute the number only --
every one already had a Korean label word in front of it, written by the
translator -- and take that number from the label index rather than the key:
this paper labels its appendix H `AppendixG`, so reading the letter off the
name prints a confident wrong G. A key that resolves to nothing stays visible.
*Status: LOCKED, `SubstitutingTheNumber`, `WhereTheNumbersComeFrom`.*

### K155

**Anchoring a doubled-label rule on a bare digit misses the whole appendix.**
`drop_doubled_labels` collapsed `그림 그림 1` in the body and left all sixteen
`그림 그림 A1`, because appendix floats print a letter before the number. The
check written in the same hour reported zero doubled labels for exactly the
same reason. Accept `[A-Za-z]?\d`; the digit is still what separates a
reference from a word that merely starts with the label word.
*Status: LOCKED, `DoubledLabels`.*
