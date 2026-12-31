# KNOWLEDGE entries K94–K124

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K94

**Three symptoms, one residue on the image line.**
CafeQ printed `{-2em}` in monospace, its figure 1 carried no `그림 1` label,
and its caption read as ordinary prose. One cause: `\vspace*{-2em}` survives
as a raw inline at the end of the image line, an earlier pass takes only its
`{=latex}` marker, and the figure formatter, widened to tolerate a trailing
RAW span, stops recognising the line as an image at all. Page geometry with
nothing in it to read costs far more where it sits than what it prints.
*Status: LOCKED, the label, the caption and the leak all come back
together when the whole span goes.*

### K95

**The book named no one.**
All three title pages went from the title straight to the abstract. The
authors were known the entire time: `apply_template_to_html` wrote them into
a `<meta name="author">` and nothing ever laid them out, because the template
spends `$title$` on `<head>` alone. A paper that does not say who wrote it is
not a paper, and the data was already in hand, so there was nothing to
weigh. The fix is a byline after the title heading, before the TOC is added.
Now only half the story: the byline is placed from `<body>` rather than by
scanning the file (K159), it carries the full list while `author` stays the
catalogue form, and there is a real title page for it to sit on (K160).
*Status: LOCKED, byline on the title page of all three books.*

### K96

**A lookbehind cannot see across a slice boundary.**
A `{=latex}` orphaned by a lost code span is markup with nothing left to
mark, and dropping it is right. `` `<!-- -->`{=html} `` is load-bearing --
pandoc puts it between `$\times$` and `7B` so a closing `$` before a digit
still reads as maths -- and the two are told apart ONLY by the character in
front. The rule went into the pass that clears empty spans, which runs on
the slices BETWEEN code regions: a slice can begin at `{=html}` with the
backtick that owns it in the previous slice, so the lookbehind saw a string
start and stripped a live marker. The comment became an ordinary code span,
which pandoc escapes, and printed 21 times in AlphaQ.
*Status: LOCKED, the orphan rule runs on the whole text before any slicing;
`tests/test_raw_inline_markers.py` holds both shapes apart.*

### K97

**A check built from our own output cannot see a shared absence.**
Every probe here compared two artifacts this pipeline made, our snapshot
against our output, the spans in our markdown against the `<math>` in our
HTML. Those find a disagreement between stages and nothing else. CafeQ
shipped 61 references in `output.md` and none in the book while every count
agreed with every other, because no count was about references: the defect
was not a disagreement but a blind spot every stage shared. A check has to
start somewhere the pipeline did not write. `flat.tex` says how many floats
there are, how many `\bibitem`, whether an author is named, and asking
whether any of it reached the page needs nobody to have named the check.
*Status: LOCKED, `tests/inventory_probe.py`. Calibrated on the pre-fix
books: 4/2/1 findings there, silent on all three fixed ones.*

### K98

**A list of what has gone wrong is always one build behind.**
The page scan grew an entry per accident (`{=latex}`, `{-2em}`, `:::`,
`(tab:x)`, `??`, `↩︎`) and then `<!-- -->` printed 21 times in AlphaQ while
it called the book clean, because nobody had met that shape. A reader found
it. Ask what a sentence is made of instead: Hangul, letters, digits and
ordinary punctuation, never `{ } < > \ $ & | ^ ~`. One of those ALONE is
content (the bars of a norm, the braces of a set, the `&` between two
authors) and attached to anything else it is markup. Name the exceptions,
not the offences.
*Status: LOCKED, `tests/leak_probe.py`: silent on all three fixed books,
firing on the pre-fix ones.*

### K99

**A cell can be a table, and the first `\end{tabular}` is not the last.**
A multi-line header is written as a `tabular` inside a cell, so scanning for
the first end cuts the outer table off inside that cell. Three of DeeR-VLA's
tables arrived as fragments pandoc could not read and its eleven tables were
counted as fourteen. Three papers of the same shape had never nested one, so
nothing had tested it. Match ends by depth, and note the scan breaks out of
its loop when an end cannot be found, so one unbalanced `\begin` would cost
every table after it.
*Status: LOCKED, `tests/test_nested_and_math.py`; 11/11 convert, and the
three older books are unchanged.*

### K100

**Most "unsupported maths" is not maths.**
texmath refused all eight of DeeR-VLA's equations. Seven were refused over
`\setlength\abovedisplayskip{3pt}`: a spacing directive written inside the
display with nothing in it to read. The eighth used `\sideset`, which is
real notation, and even that had an equivalent the supported subset can
say: `\sideset{}{_X}\sum` is `\sum\nolimits_{X}`, which the same equation
already used further along. The boundary is not where a command is
unimplemented; it is where no equivalent exists, and that is much smaller.
Remove the whole LINE of a spacing command, the command alone leaves a
blank line, that ends the display block, and the `$$` print anyway.
*Status: LOCKED, 8/8 render; `tests/test_nested_and_math.py`.*

### K101

**A guard that recognises "ours" by a folder name.**
The figure resolver skipped any reference starting `images/`, meaning
"already extracted". DeeR-VLA keeps its own figures in a folder of that
name, so all seven were taken for finished work: none was extracted, the
refs still pointed inside `arxiv_src`, and the build stopped. What marks a
reference as ours is the `figNNNN_` name the resolver writes. The same
afternoon gave a second of the kind: chunking emitted a zero-byte chunk,
which sends a sub-agent to translate a blank file and then fails the merge
with the blank it hands back.
*Status: LOCKED, `tests/test_conversion_edges.py`; 7/7 figures extracted.*

### K102

**A caption the author commented out is still a caption to a scanner.**
`float_units` takes comment-stripped text, so the side that COUNTS floats was
never fooled. The side that NUMBERS them reads the merged markdown, where the
raw floats must survive byte for byte and the comments come with them.
DeeR-VLA keeps an older caption commented out above the live one: its first
table took two numbers, every later table moved one on, and the eleventh ran
off the end of the list with no badge, while the count of tables and the
count of numbers agreed at eleven throughout (K57). Any pass reading merged
markdown for LaTeX structure needs `_in_latex_comment`, not an assumption.
*Status: LOCKED, `tests/test_commented_captions.py`; a no-op on the four
books that comment nothing out.*

### K103

**Two ways a figure arrives with no caption, and where each must be fixed.**
`\captionsetup{font={...}}` prints nothing, so it looks harmless, but it
stands between the image and its caption, and the formatter looks exactly one
paragraph ahead. Six of DeeR-VLA's seven figures lost their caption to it.
Removing it at merge time is enough, because nothing about it is translated.
`\captionof{figure}{...}` is the other, and it is NOT the same: pandoc has no
reader for it, so the caption survives only as a raw inline, a code span,
which is the one thing a translator is told not to touch. Repair it late and
the caption reaches a Korean page in English. It has to be renamed to
`\caption` before chunking, inside floats, where the two are equivalent.
*Status: LOCKED, figure captions 1/7 → 7/7; the rename is a no-op on the
other four books.*

### K104

**A note nothing references is dropped without a word.**
An IEEE paper carries its front matter in `\thanks`, and pandoc reads each as
a footnote whose REFERENCE sits in the title block, which the backend drops
on purpose, since title and authors come from the metadata. TinyVLA
translated 1271 characters of dates, affiliations, funding and DOI, and
printed none of it. Move an unreferenced definition ahead of the first
heading rather than leaving it to be dropped; a referenced one is a working
footnote and must stay where it is.
Measured alongside: of 21 post-header `\cmidrule` spans in the corpus, 16
skip only the row-label column and 5 are genuinely narrow. Full-width is
right for the 16 and overstates the 5, left as it is, deliberately.
*Status: LOCKED, `tests/test_orphan_footnotes.py`; fires on TinyVLA only.*

### K105

**Not every arXiv "source" contains LaTeX.**
Adam's is 298 bytes whose whole body is `\includepdf{...}`: a finished PDF
in a LaTeX envelope. GW150914's is a PDF outright. Of ten well-cited papers,
two had no source to translate, so this is a normal shape and not an
accident. The backend converted the envelope to 43 characters and printed
"Conversion completed successfully!". The trap underneath is that `input.md`
is REUSED: written once, that 43-character document is picked up by every
later run as already converted. Refuse before writing it, and name the cause.
And `--backend arxiv` must not fall back, an explicit backend is a choice
about what the book will contain.
*Status: LOCKED, `tests/test_source_shapes.py`.*

### K106

**A macro definition pandoc cannot read stops the whole conversion.**
Not the macro, the CONVERSION. Three shapes, each of which cost a paper:
`\newcolumntype{x}[1]{>{\centering}p{#1pt}}` (ResNet, which then fell to the
calibre path with every equation gone), `\def\tablenote#1 #2\par{...}` with
TeX's delimited parameter text (Planck), and `\def \< {\langle}`, a control
SYMBOL, which is how a maths paper shortens notation. Drop the definitions:
this pipeline renders tables itself and never needed the column formatting,
and the uses survive as raw commands pandoc leaves alone. Column-type uses
must be rewritten with them (`x{20}` → `c`) or the column count stops
matching the rows. `\def\vect#1{...}`, plain parameters, is left alone;
pandoc expands those, and that is how a paper's shorthands reach the page.
*Status: LOCKED, `tests/test_source_shapes.py`.*

### K107

**Half the bibliography was being translated.**
A reference chunk gets its output written at conversion time, so no sub-agent
is dispatched and no entry is translated. The run that earns that exemption
ended on every second `\bibitem` and reopened on the next, because the escape
meaning "prose again" tests block density and a lone entry is not dense. The
segments alternated: 20 of Attention's 41 entries and 25 of ResNet's 51 lost
the exemption and went out to be translated. It also multiplied the chunk
count (9 became 49, 11 became 61) so it read as a cost problem while it was
a correctness one. A block holding a `\bibitem` is not prose, whatever its
density says.
*Status: LOCKED, `tests/test_bibliography_run.py`; 49 → 9 chunks.*

### K108

**Two ways a check punished a translation for obeying its instructions.**
`_INLINE_CODE_RE` stopped at a newline, so the LNCS `\institute{...}` block,
one code span pandoc wraps over four lines, was not stripped, and
`untranslated_block` counted fourteen English words the translator had
correctly left alone. And `target_language` measures a script ratio, which a
chunk of author-affiliation footnotes cannot pass: GAN's were four names, four
institutions and a short Korean predicate each, everything translatable
translated, 23%. Drop capitalised tokens the SOURCE spells identically (a
name is Latin by right) while untranslated prose, being lower-case, keeps the
ratio collapsing on the case the check exists for.
*Status: LOCKED, verified against a genuinely untranslated chunk; the four
earlier books are unchanged.*

### K109

**A formula and a heading, each reaching the page as source.**
`\cal{A}` is a legacy font switch CALLED with a braced argument, and the
group-form rule for `{\rm x}` does not match it: no `{` before, no space
after. texmath refuses the whole formula, so GAN's definition of a
subderivative printed as raw TeX twice. Add the call form, and `cal` to the
map. Separately, `resolve_references` runs BEFORE `number_sections`, and the
bilingual gloss is lifted from the original heading afterwards, so the
Korean half of "알고리즘 1의 수렴 (Convergence of Algorithm {alg:AGF})" had its
reference resolved and the gloss kept the raw label. A gloss exists so a
reader can match the heading to the paper; strip references out of it.
*Status: LOCKED, GAN: 13 leaked tokens → 0, raw `$` spans 2 → 0.*

### K110

**A wrapper with no reader swallows everything inside it, and reports as one.**
`\begin{appendices}` and NeurIPS's `\begin{ack}` have no pandoc reader, so the
whole environment becomes ONE raw block: its `\includegraphics` are never
resolved into `images/`, its lists and listings never convert, and the HTML
writer drops the lot. Neural ODE lost its entire appendix that way (six
figures and every formula in it) and the fidelity check reported it as
"1 raw LaTeX block". The count is of BLOCKS, not of content, so the largest
loss in the book looked like its smallest finding. Strip such wrappers in the
BACKEND, before figures are resolved: fixing it at merge time recovers the
prose and leaves the images behind.
*Status: LOCKED, figures 76 → 82, protected spans 221 → 246.*

### K111

**The starred variant is a different string, not a special case.**
`\begin{tabular}` is not a substring of `\begin{tabular*}`, so a scan written
with `str.find` on the plain spelling misses the starred one completely.
BERT's GLUE results table is a `tabular*`: no scan found it, nothing converted
it, and it reached the page as nothing at all. The same applies to
`\end{tabular*}` when matching ends by depth. Anywhere this pipeline searches
for an environment by name, it must accept `\*?`: that is what the corpus
census's shape names are FOR, and `tabular*` had been sitting in it unmatched.
*Status: LOCKED, BERT: 7 tables → 8, maths 91/93 → 93/93.*

### K112

**Verbatim is three shapes, and a check that knows one fails the other two.**
Latin text inside a code listing or a plot definition is the correct answer,
and `verify_chunk` was stripping only fenced markdown blocks. It therefore
failed three chunks for obeying: a Python listing put one at 21% Korean, and
a pgfplots `table[x=timestep,…] {plot_data/….csv}` read as eighteen
untranslated words, the glossary check then demanded `timestep` be
translated, though it is a CSV COLUMN NAME and rendering it would break the
figure. The three shapes are: fenced blocks, raw LaTeX verbatim environments
(`lstlisting`, `tikzpicture`, `verbatim`, `minted`), and markdown's INDENTED
code block, which is what pandoc turns a `lstlisting` into.
*Status: LOCKED, 3 chunks failed → 0; the six finished books are unchanged.*

### K113

**A hardcoded environment list is a guess; `\newtheorem` is the answer.**
`build_label_index` counted only seven environment names it had been told
about. Vershynin declares `example`, `fact`, `observation`, `conjecture`,
`remarks` and `definition-notag` as well, and five of them appear in the body,
so the shared counter silently skipped them. 52 of 59 labels came out with the
wrong number and 225 of 274 body references would have printed one. Nothing
errored: every number still looked like a number. The document states its own
vocabulary; read the declarations. `\newtheorem*` takes no number, `[shared]`
names the counter to share, and an environment declared with its own counter
restarts at 1 mid-paper. ~~Ignore `[within]`.~~ See [K130](#k130).
*Status: LOCKED, wrong-numbered references 225 → 0.*

### K114

**A label's prefix is the author's naming habit; requiring one loses every
reference.** `build_label_index` already knew this and derived a label's kind
from what encloses it. The RESOLVER did not: it recognised a reference only by
a `thm:`/`sec:` prefix inside the parentheses. Vershynin writes
`\label{Bai-Yin}`, so not one of his 364 references was seen, the reader met
`정리 (deviation from 1)` where the paper says ~~Lemma 44~~ Lemma 5.44 (K131:
258 of its references are dotted and none is plain). Match the label KEYS
themselves, which are known exactly. Two cautions: a declaration site
(`**정리 32** (Gaussian).`) uses the same key and must not be rewritten, and
theorem-likes share one counter, so the index knows the number but not whether
this one is a Lemma, keep the word the translator wrote.
*Status: LOCKED, 0 → 362 resolved, 0 missed.*

### K115

**The paper's own shorthand is not LaTeX texmath knows.**
`\def \< {\langle}` is ordinary preamble shorthand, and `\<` appears in 56 of
randmat's formulas. texmath has never heard of it, so all 56 printed as source.
`arxiv_backend` had been collecting these definitions into `math_macros.tex`
since the day it was written, and nothing ever read the file back. Expand
zero-argument definitions into the math at merge time, which is safe precisely
because the translator never saw any of it: every formula travelled as a
placeholder. Expand only zero-argument forms; one taking `#1` needs a real
macro expander. Two more directives cost whole displays the same way:
`\qedhere` and `\notag` print nothing and have no reader.
*Status: LOCKED, randmat unrendered spans 55 → 3, then 0 leaks.*

### K116

**`$` nested inside `\text{}` is legal, and every rule here forbade it.**
`\textnormal{}` switches to TEXT mode, so an author who wants a symbol back
writes `$...$` again: Neural ODE has
`$p(\textnormal{event at time $t$}| \dots)$`. Every inline rule in math_guard
excluded `$` from a span, so the formula closed at the inner `$` and the
dollars paired off BY ONE from there, the same desynchronisation the subscript
rule was written for, in a different shape. The chunk agent was handed half a
formula welded to the prose after it, and the passage came back part
translated, part raw. A brace-aware rule placed ahead of the general one fixes
it; verify the blast radius first, across ten papers it fired 1651 times and
changed exactly one span.
*Status: LOCKED, bare `$` left in chunks: 0.*

### K117

**One unreadable entry costs the whole reference list.**
`expand_thebibliography` converts every entry in ONE pandoc call and falls back
to raw LaTeX text when that call returns nothing. BERT has 56 entries; two of
them wrap a line between a command and its argument (`\href\n  {url} {text}`),
which pandoc refuses, a SPACE there converts, a newline does not. So all 56
printed as raw LaTeX, and the reader lost a formatted bibliography over two
line breaks. Two repairs, and the second matters more: close the gap, and
convert entry by entry when the batch call disagrees with the entry count, so
a bad entry costs only itself. Any all-or-nothing conversion in this pipeline
deserves the same treatment.
*Status: LOCKED, BERT leaks 91 → 26, entries rendered 0 → 56.*

### K118

**A pass that runs before the pass it depends on never fires.**
`\text{\mathtt{x}}` is refused by texmath while `\mathtt{x}` renders, so the
unwrap is right, and it did nothing, because BERT writes `\text{\tt {x}}` and
`\tt` only becomes `\mathtt` later, in `normalize_math_commands`. The unwrap
sat in `rewrite_text_fonts_in_math`, ahead of it, and never saw the shape it
was looking for. The rule tested correct in isolation and changed nothing in
the build; the PDF came out byte-identical, which is the tell. When a
verified-correct rule has no effect, check what the text looks like AT THAT
POINT rather than at the point you sampled it.
*Status: LOCKED, BERT leaks 26 → 2 once moved after the legacy font pass.*

### K119

**A counter scoped to a section is ours to reproduce, not a limit to accept.**
Shor 1995 prints `(2.1)` and `Table 3.1`: its preamble resets equation, figure
and table at each section and redefines `\the...` to carry `\thesection`.
Nothing read either signal, so all 29 references named a number the paper does
not print, and K113's "pandoc numbers flat" was nearly quoted to excuse it.
That covers theorem-likes only; an equation or float number is stamped by THIS
pipeline (K46, K62), so it was ours all along. Nor is it a LaTeX interpreter:
one fact per counter, said five ways at most, and only two of 18 papers say
anything. Four sites must agree (label index, `float_units`, equation tagger,
link regexes) and missing the last makes every reference a dead anchor (K80).
*Status: LOCKED, source_probe 0/29 → 29/0 against the original PDF.*

### K120

**`\bibitem`'s optional label is not optional in practice.**
`build_bibitem_numbers` read `\bibitem{key}`. natbib and plainnat write
`\bibitem[Adleman 1994]{Adle}`, so in a file holding 75 of them it found ZERO
keys, every one of Shor's 30 citations resolved to nothing, and `[@Knut]`
printed on the page where a number belongs. Nothing errored, an unresolved
citation is left visible on purpose, and the count said "30 had no target",
which reads as a source problem rather than a reader that cannot see.
`_BIBITEM_LABEL_RE` elsewhere in the same module already accepts the labelled
form: the lesson had been learned once and not carried across, which is K114's
shape exactly. Accept `\bibitem\s*(?:\[[^\]]*\])?\s*\{key\}`.
*Status: LOCKED, citations resolved 0 → 30.*

### K121

**A collaboration keeps its macros in a `.sty`, which the flattener never
follows.** ATLAS ships `atlasphysics.sty` beside the paper, 292 definitions,
including every macro in the 256 formulas that print as source. `\input` is
inlined; a local `\usepackage` is not. Collecting them was tried and MEASURED
WORSE, 256 refused formulas becoming 272, for two reasons no wider pattern
fixes: the collector is line-anchored and a `.sty` definition wraps
(`\def\GeV{\ifmmode {...}\else` continues, so what is captured does not
balance), and the bodies that do parse are `\ifmmode` conditionals texmath
cannot read either. Half a package is worse than none; it swaps one
unreadable name for another. A real fix needs balanced multi-line collection
AND the maths branch of each conditional.
*Status: REVERTED to baseline (256), the finding stands, the fix does not.*

### K122

**`\makecell` and `\thead` empty the cell they exist to format.**
Both put a line break inside ONE table cell. pandoc has no reader for either
and drops the command TOGETHER WITH its argument, so the cell renders as
`<td></td>`: measured directly, and PaLM writes 92 of them. It is K110's
swallow at cell scale, and invisible to every check that counts tables rather
than reading their contents: the table is present, the row count is right, the
words are gone. Joining the lines with a space keeps every word and loses only
the break, which is typesetting. Consume the optional argument too,
`\makecell[l]{...}` empties the cell exactly as the bare form does.
*Status: LOCKED, `tests/test_table_cells.py`.*

### K123

**`\address` and `\institute` are dropped with the affiliation inside them.**
pandoc has no reader for either, so the command goes and the prose goes with
it. Maynard's five-line address at Centre de recherches mathématiques appears
once in `flat.tex` and zero times in `input.md`, in any chunk, and in
`output.md`: no raw token, no count out of balance, nothing to notice (K110).
Its neighbours fail the opposite way: `\email` and `\bibliographystyle` are
passed THROUGH and stand on the page as literal LaTeX. One rule cannot serve
both, and the order matters, in U-Net `\email` nests inside `\institute{}`,
so deleting it strands the `,\\ WWW home page:` that follows. Unwrap all three
outermost-first; drop only the directives.
*Status: LOCKED, `tests/test_front_matter.py`.*

### K124

**A check that reads its own output back reports work as damage.**
`check_math_fidelity` counted leftover `$...$` across the whole page, and
MathML keeps the original TeX in `<annotation encoding="application/x-tex">`.
Maynard's `\text{for infinitely many $n$ all of $n+h_1$, …}` puts four real
pairs in one annotation, so the build warned that four formulas reached the
page unrendered while that display was on the page, every glyph correct. The
cost is not the noise: a genuine leak reports the same number and reads the
same, so for any paper nesting math in text the check could no longer tell
source-on-the-page from rendered-and-described.
*Status: LOCKED, `tests/test_math_fidelity_annotation.py`.*
