# KNOWLEDGE entries K156–K186

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K156

**`\s*` after a stripped command eats the next line's indentation.**
`strip_latex_cruft` removed a command plus `\s*`, and `\s` matches newlines.
VLA-Adapter writes `{\small` above a `verbatim` listing; pandoc leaves
`\small` alone on a line over an indented code block, and the match came out
as `'\\small\n\n    '` -- twelve characters ending in the four spaces that
made the next line code. At column zero the line is a paragraph, so the
listing broke in two and `class MLPResNetBlock_Pro(nn.Module):` was typeset
as body prose in a serif face beside its own code. Horizontal whitespace
only; an argument may still sit on the next line, so that branch allows one
newline before a brace.
*Status: LOCKED, `CruftWhitespaceTests`.*

### K157

**A check that is not silent on a correct book is worse than no check.**
`table_probe` reported six findings against a book whose fifteen tables were
every one faithful, and all six were its own rules: `\rowcolor[rgb]{ .900,
.900, .900}` read as a missing value `900`, `\ding{51}`/`\ding{55}` glyph ids
read as values `51` and `55`, and `\multicolumn{3}{c|}{}` -- an empty header
cell -- read as labelled because stripping the command and unwrapping the
braces left `3 c|`. Each was verified false before being removed, not
suppressed. The cost is not the noise: a probe with a 100% false-positive
rate teaches its reader to skip the real finding, and this session's genuine
table defect was dismissed on exactly that habit.
*Status: LOCKED, `PrintedNumbers`, `BlankFirstCell`; 15/15 tables, 0 findings.*

### K158

**`\rowcolor` is content, not decoration.** It was stripped with
`\cellcolor` and `\columncolor` as presentation-only, and with it went the
one thing a results table cannot say otherwise: which rows are the authors'.
VLA-Adapter shades five, and the book set the paper's own numbers exactly
like the twenty baselines above them. The rule was written for `\cellcolor`,
which sits between two `&` and overruns a simple table's ruler; `\rowcolor`
sits before the first cell, and pandoc 3.10.2 drops it silently on both
paths. `mark_shaded_rows` reads it out of the protected float and refuses
when the source and rendered row counts disagree -- a band on the wrong row
credits somebody else's result to the authors.
*Status: LOCKED, `FindingTheShadedRows`, `MarkingThem`,
`TheCommandHasToSurviveConversion`.*

### K159

**A document-wide regex will find your own comment.** The byline is inserted
after the title heading, by searching the built HTML for that heading's
closing tag. A CSS comment added to `<head>` -- explaining where the byline
goes, and naming the tag -- matched first, and sixteen authors were written
into the stylesheet, present in the file and rendering as nothing. The title
page came out with no names on it. Search from `<body>`, and do not spell a
tag out in a comment inside the document it will be searched in.
*Status: LOCKED, `TheBylineCarriesEveryone`.*

### K160

**The book opened on its own table of contents.** No title page: K95 added a
byline under the title heading, and the title heading was the first section
of the paper. The names had been in `config.txt` under `creator=` since
conversion, read off the source PDF's metadata because
`extract_latex_authors` refuses a block it cannot parse (K139) -- and this
paper's, sixteen names in `\textbf` groups behind affiliation superscripts,
is one it refuses. So the data was in hand and the page was not there.
`build_title_page` emits title and source only; the byline is inserted after
its heading by the existing path, and the contents page is inserted after
the title page rather than pinned to `<body>`, or the book still opens on
its index with the title on the leaf behind it.
*Status: LOCKED, `BuildingIt`, `TheContentsComeSecond`.*

### K161

**Parallel agents sharing a scratch directory converge on the same filename.**
Two table agents each wrote `translate_floats.py`. One had its file replaced
between writing it and running it, so it ran the other's code against the
wrong book, then restored that book from a backup older than a third agent's
finished Japanese, which vanished. Nothing could catch it: a file reverted to
the original carries exactly the numbers, rows and `&` counts the snapshot
holds, so `verify_tables` calls a perfect revert a PASS. Telling the agents to
choose unique names is not the fix; the same collision happened again in the
next round, before the message saying so could arrive. The fix is having no
script to name: `sidecar_edit.py` makes the edit and refuses a write whose
`sha256` predates someone else's, which is what a restore is.
*Status: LOCKED, `TheIncident`, `EveryEditIsOnTheRecord`; 15/15 captions.*

### K162

**One character of the target script is not a translation.** The caption gate
asked whether ANY character of a caption was in the target's script, so one
whose first six words were translated and whose next twenty were the
untouched English passed, in every language, not only the Latin ones. The
identity test passed it too: half translated is not identical. Across 73
translated captions from six papers a correct one shares at most THREE
consecutive words with its source and a caption nobody translated at least
SIX, because untranslated text arrives as a contiguous run while a translator
borrows scattered names. The comparison must be made on the caption's PROSE
(K163) and a run of names is excused by its capitalisation.
*Status: LOCKED, `AHalfTranslatedCaptionIsCaught`, `WhatTheCorpusCaught`.*

### K163

**A threshold fitted to one paper fires on the next one.** The caption run
check was calibrated on the only paper at hand, whose captions carry no
citation, no maths and no comment, and it then read a correct Korean caption
as nine consecutive English words: `\citep{OpenVLA-2024}` and `\mathcal` were
counted as words, and those are identical in source and translation by
design. The other six papers gave three more shapes -- a commented-out
original under the translation (run 28), a row of model names (6), inline
maths -- so the check would have failed four shipped books. Every build
leaves its temp dir and its `flat.tex` behind, so the corpus was already on
disk: measuring against it cost one probe and took the false positives to 0.
*Status: GUARDED, `WhatTheCorpusCaught`; `scratchpad/corpus_runs.py`
re-measures every book on disk with the shipped functions.*

### K164

**Nine citations pointed at nine unlabelled paragraphs.** The in-text
citations are numbered from the inlined `\bibitem` list, in its own order,
and print as `[1]`. The list itself was rendered as bare paragraphs with no
labels at all, so every book this pipeline has produced carried citations
answering to nothing: a reader meeting `[8]` had to count entries on another
page. K91 fixed the entries reaching the page and stopped there, because
nothing had ever compared the two halves. It is in the English pass-through
edition too, which is what says it was never a translation defect. Six
reading passes found it in one hour; no check ever had.
*Status: LOCKED, `EveryEntryIsNumbered`; 9 cited, 9 listed, 0 dangling in
all seven editions.*

### K165

**A table header is bold without any `<strong>` in it.** The Chinese sheet
routes bold Chinese to the sans stack, because SimSun has no bold companion
and Chromium synthesises one as a Type3 object per glyph. The selector listed
`strong`, `b` and the emphasis classes -- all markup somebody wrote. A `<th>`
is bold by the browser's own stylesheet, so nothing matched it: 25 Type3
objects drawing 97 glyphs across three table pages, every one a header cell,
while the Latin `WER` beside them kept a real NotoSerif-Bold. Korean and
Japanese have none; HCR Batang and BIZ UDMincho ship a bold.
*Status: LOCKED, `EveryBoldChineseElementReachesAFaceWithABold`; 55 to 0.*

### K166

**Inline maths rode above the line it was set in.** `math[display="inline"]`
carried `vertical-align: middle`, which puts the formula's vertical CENTRE on
the text's x-height midpoint: the run rides up and the SUBSCRIPT lands on the
text baseline instead of the letter it hangs from. `z_i` and `q_i` sat
visibly above the words around them on every page of every edition. No
comment and no test stood behind the rule in any of the three sheets that
carried it, which is what an inherited default looks like. The text layer
could not settle it -- per-span offsets ran -2.25 to +3.00pt, because a
formula's own superscripts are in the same histogram and belong off the
baseline. A rendered crop settled it in one look.
*Status: LOCKED by measurement, 63 spans at +0.00pt in all seven editions.*

### K167

**The merged markdown is not the book, and it answered wrongly three times.**
`output.md` is the last artefact before the build, so it is the tempting one
to grep, and in one session it gave the wrong answer three times over.
Doubled cross-references: none in the markdown, twelve on the page, because
the resolver inserts the label at build time. Quotation marks: Korean looked
broken in the markdown and is perfect on the page, because pandoc converts
straight quotes -- fixing what the markdown showed would have damaged a
correct book. Numerals: a restoring pass reported twenty-four fixed and
nothing left, and two survived into print. Ask the PDF.
*Status: measured 2026-09-05, three times in one session. No test can hold
this one: it is about which artefact a probe is pointed at.*

### K168

**Chromium breaks beside an inline formula whatever follows it.** Chinese
printed a line opening with `。`, which CJK typesetting forbids; the line
before it ended on `</math>` with no space between. U+2060 WORD JOINER is
what the standard provides -- LB11 refuses a break on either side of it and
outranks the replaced-element rule -- and it went into all twenty sites with
the line still breaking. `white-space: nowrap` on a span holding the formula
AND the mark was confirmed present in the built HTML; the break happened
inside the span. Neither the class of what follows nor the ancestor's
white-space reaches that decision, so a standards argument is not a
measurement. Nor was the second try neutral: it fixed page 9 and exposed the
same shape on page 6, since moving one line moves every line after it.
*Status: both reverted. One line in one of seven editions, left on the record.*

### K169

**A caption that opens another caption is not that caption.** `source_probe`
said the build numbered a table 11 where the paper printed 10; the build was
right. `check_floats` found a caption by the first `pdf_flat.find` of its
longest prose run, and once the arrow ends that run DeeR-VLA's `Detailed
results in the setting ABC$\rightarrow$D` is a literal prefix of
`...ABCD$\rightarrow$D`, so the search stopped at the ABCD table and read its
number. Four throwaway comparators fell to the same collision before the
check's own code was read; the shipped check already built the sentence
naming the float, and only its count was being looked at. `caption_sites` now
walks past an occurrence a LONGER caption also starts at, or one with no
float label in front of it.
*Status: fixed. 11 agree, 0 disagree; every other temp dir byte-identical.*

### K170

**A caption behind `%` is not a caption.** DeeR-VLA's first table keeps a
superseded caption commented out above the live one, and four checks counted
it: `format_probe` said seven untranslated captions where the build's gate
said six, so its own "zero captions" exit condition demanded translating
dead text; `sidecar_edit`'s log recorded that dead English line as what
T0001 became; `check_latex_float_fidelity` fingerprinted it and aborted the
build over a rendered table; `check_caption_numbers` passed raw `flat.tex`
to `float_units`, whose docstring says "Pass comment-stripped tex", making
11 tables read as 14. The `%` sits in FRONT of `\caption`, outside the
braces, so stripping the extracted body leaves its first line looking live.
Strip the float, then read it.
*Status: all four fixed. The build's own gate was right every time.*

### K171

**A Chinese reference is written AROUND the number.** zh's `ref_formats` is
`第{number}{label}`, so a translator writes `第 (sec:x) 节` and both halves
doubled: `第 第3.2节 节在任意...`. 第 is not a label word, so `_xref_regex`
never absorbed it; the closing 节 was left to `drop_doubled_labels`, whose
`(?!\w)` guard can never hold where the next character is an ideograph. After
substitution that 节 is indistinguishable from the 节 of 节点, so take the
closing word BEFORE it, where the placeholder's `)` bounds it, and put it
back unless the emitted reference ends in it. `consistency_probe` missed this
because `--lang` defaulted to `ko` and it never read config.txt: it judged a
Chinese book by the Hangul range. `verify_chunk` had been fixed for that same
default and left a note saying so -- K114's shape exactly.
*Status: both fixed. Korean unchanged across the suite.*

### K172

**A grid table is one the check can see; a simple table is not.** The DOCX
path renders each raw LaTeX table to markdown, since raw HTML is dropped when
pandoc writes DOCX. `_FRAGMENT_WRITER` disabled simple, multiline AND grid,
leaving only pipe. The recorded reason was simple tables: they mark columns by
character position with no `|` anywhere, so `_is_markdown_table` cannot see
one, and nine of AlphaQ's twelve fell to plain text in Word. Grid went off in
the same breath and did not need to: it opens `+---+`, which that check has
always accepted. The cost was four tables per book, each needing a multi-line
cell or a spanned column. DeeR-VLA's DOCX went from 7 tables to 16, matching
the EPUB, and its values from 4/6 to 6/6. The hazard in `grid_tables_to_pipe`
is a different one, about markdown a translator edits; nothing edits this.
*Status: fixed. PDF byte-identical, so only the DOCX path moved.*

### K173

**A record written after the repair records the repair.** The referee learned
a run's shape by running `verify_chunk` once, at build time, and the build
refuses to finish while a chunk fails, so every run reached that moment
clean. DeeR-VLA's Korean edition had `meta_evidence` fire on five chunks of
eight, past BRIEF_FAULT_SHARE, and was stored as `failed: 0`. Telling the
operator to record after each batch is not the fix: that is a prose step, and
it was skipped in the session that found the bug, by the agent that had just
read the rule. The gate is the only thing present while the failure exists,
so `verify_chunk` appends each verdict to `.verify_history.jsonl` and
`referee.collect` unions it back. A chunk that failed and was then fixed
still counts, because the share asks what FIRED, not what is still broken.
*Status: fixed, along with the edition keying the build's inline copy missed.*

### K174

**The suite was green from one shell and red from another.** A Windows console
under a Korean locale encodes stdout as cp949. Ten scripts reconfigure stdout
to UTF-8; nine with a `__main__` block did not, and six of those are commands
SKILL.md has the agent run for every chunk. `glossary.py
print-terms-for-chunk` and `chunk_context.py` died with UnicodeEncodeError,
so the translation step fails on a default console. It hid because the guard
came from OUTSIDE: every call that worked had PYTHONIOENCODING set, and no
code differed between the two runs. The first rule tried was "which sources
hold non-ASCII" and it was wrong -- `chunk_context.py` holds none and crashes
anyway, because what it prints is the file it read. If it has a CLI, it
prints, and what it prints is the book.
*Status: fixed on all nine, with a test over every CLI script.*

### K175

**`gather` numbers every line, and the counter gave it one.**
`_numbers_for_block` treated `align`, `eqnarray` and `flalign` as
row-numbered and let everything else take one, so a three-line `gather`
counted 1 where the paper prints 3, and `alignat` was not in the pattern at
all and counted 0. `source_probe` compares that count against the `(N)`
markers in the paper's own PDF, so every equation after the miscount is off
by the difference and every `\ref` into them lands on the wrong one. Found by
feeding each environment to the function directly, after `corpus_census
digest` listed `alignat` and `flalign` under NEVER SEEN: never seen is never
tested, and one corpus paper already uses `gather`.
*Status: fixed. Nine agree with LaTeX; `multline` was already right and now
has a test, being the obvious wrong fix.*

### K176

**The caption gate stopped the build and the header shipped.**
`untranslated_captions` refuses a book whose table captions are still in the
source language, so step 4.6 gets started. It has four parts and nothing
checked the other three. A header cell is one to three words, so
`longest_source_run` cannot see it: no cell holds a run of four. Two of the
five books on this machine print `Avg`, `Params`, `Total` and `Acc` across
the top of a results table with every check green. Headers now match a
closed vocabulary read off the corpus rather than invented, because
frequency does not separate the two kinds: `Method` (3 papers), `Avg` (4)
and `Params` (2) are generic, and `PIQA` and `MMLU` are names appearing in
two apiece.
*Status: fixed, `scripts/table_language.py`, `TheNamesSurvive`.*

### K177

**A `\\` that ends nothing was counted as a row break, in four places.**
`\thead{Total \\ Time}` is one header cell holding a line break, and
`table_cells`, `verify_tables` and `table_probe` all split on the token
alone. The refusal is worse than the miscount: an agent shortening that
cell to a Korean phrase that fits on one line takes the row count from 2 to
1, and `verify_tables` fails a CORRECT translation, reporting a dropped row
that never happened. The same blindness in `_numbers_for_block` read a
`cases` or `substack` inside an `align` as an extra numbered row, three
where LaTeX prints two, and both are ordinary in an ML paper. Braces are
half of it: a `cases` opens with `\begin`, so both depths must be counted.
*Status: fixed, `scripts/latex_rows.py`, `TheFlatCaseIsUnchanged`.*

### K178

**Four shapes the census had never met: two wrong, two already right.**
`corpus_census digest` listed `thead`, `empheq`, `dmath-breqn` and `input`
under NEVER SEEN. `empheq` names the environment it numbers as an ARGUMENT,
`\begin{empheq}[box=\fbox]{align}`, so a pattern hunting `\begin{align}`
cannot see it and counted 0; `dmath` was not in the pattern at all and
counted 0 where breqn prints one. `\input` was already correct, and
`\thead` was correct in itself while breaking the code around it (K177).
All four were measured before anything was written, which is the point:
tests authored against an assumed bug would have locked in a wrong answer
for the two that were fine.
*Status: fixed, `EmpheqNamesItsEnvironmentAsAnArgument`,
`AnInputIsResolvedBeforePandocSeesIt`.*

### K179

**Two equation counters, each carrying a lesson the other lacked.**
`source_probe` counted equations with its own environment list and its own
row rule; `merge_and_build` had another. The probe knew a `\\` inside a
`cases` breaks no row and the build did not; the build learned that `gather`
numbers row by row, that `alignat` and `IEEEeqnarray` exist and that
`empheq` names its environment in an argument, and the probe did not.
Neither list was wrong on purpose: each was the older one somewhere else.
Merged onto `_numbers_for_block`, measured equal on 108 blocks first. The
printed side undercounted too, rejecting the `(2.1a)` a `subequations`
prints, and the two errors were cancelling: 2609.05354 read 49 against 43,
and reads 57 against 57 once both are right.
*Status: fixed, `OneCounterNotTwo`, `ASubequationsMarkerIsStillAMarker`.*

### K180

**An appendix opened as an environment kept arabic section numbers.**
`\appendix` is a command, and the label index has read it for a long time.
The appendix package offers the same switch as `\begin{appendix}` or
`\begin{appendices}`, and a paper using one does not also write the other.
2609.05354 carries no `\appendix` anywhere, so its appendix sections
numbered 11 and 11.5 where the paper prints A and A.5, and every `\ref`
into them followed. Found by running a real paper, not by reading code:
the lettering branch was already there and only the flag was never set,
so `source_probe` went from four disagreeing cross-references to one.
Both spellings share ONE capture group, because the branches after it
are read by position and a new group would renumber all of them.
*Status: fixed, `AppendixNumbering`, `TheScannerKeptItsShape`.*

### K181

**The class numbers it, and the paper never says so.**
Two papers disagreed with their own PDFs and neither carried anything to
read: no `\renewcommand{\thesection}`, no `\numberwithin`. revtex4-2 prints
sections I, II, III, so 2609.05337's references named 3 and 4 for what the
paper prints III and IV; amsart numbers a display within its section, so
2609.05354 prints (2.1) where the index said 2. `_PDF_PREFIX_RE` could
already READ a Roman prefix, so only the computing half was missing.
`read_class_conventions` fills in what the paper omitted, and an explicit
declaration still wins. Only classes verifiable here are in the table:
2609.05337 now passes `source_probe` outright, and the check re-measures
both against the printed pages on every run.
*Status: fixed, `WhatTheClassSays`, `TheIndexUsesThem`.*

### K182

**A label inside a display the index could not see named an earlier formula.**
`alignat`, `flalign` and `IEEEeqnarray` were absent from the counted
environments, so a `\label` in one kept whatever `current` the previous
display had set. 2609.05354 has eight such labels, each quietly naming
another formula. `subequations` was absent too, and a label on the WRAPPER
kept the SECTION's number, sending a reader to prose instead of a group of
formulas. The wrapper is now named WITHOUT consuming a number: LaTeX
advances the parent counter once for the whole group and letters the rows
under it, so the wrapper and its first inner display spell the same string
and no arithmetic changes. Incrementing there would have skipped one.
*Status: fixed, `ALabelTakesItsOwnDisplaysNumber`.*

### K183

**IEEEtran prints TABLE I, and every reference to it said 1.**
The float counter, one level above K181's section counter and the same
cause: the class chooses the style and the source states nothing. All six
of TinyVLA's disagreeing cross-references named a table, and it had been
shipping that way. Figures stay arabic in IEEEtran, so only the table is
listed; lettering the figure would break every IEEE paper's pictures. The
number becomes a string where it was an int, which is not new ground -- a
section-scoped counter has produced `3.1` for a long time, and the caption
badge already formats with `%s` for exactly that reason. All seven local
papers now pass `source_probe`, TinyVLA among them.
*Status: fixed, `AFloatCounterThePaperNeverDeclares`.*

### K184

**The reference locator's real limit is word ORDER, not word choice.**
`source_probe` verifies a reference by finding the LaTeX words before it
in the PDF, and could not locate 89 sites across five papers. Sixty hold
words that are ALL in the PDF in some other order: a two-column page read
down the middle, a float moved between paragraphs. No sequence matcher
wins those. Widening the window to 20 words rescued none, cutting the
context at the last `\cite` rescued none, de-hyphenating and normalising
quotes rescued five. Dropping the floor from four words to three took the
verified references from 232 to 245 with no disagreement anywhere. Two
was rejected: its anchor landed on another formula in the same section
and failed a paper whose numbering was right.
*Status: measured. Floor is three, in `check_references`.*

### K185

**An amsart paper's equations were numbered flat in the finished book.**
`flat_equation_numbers` decides the number strings the BOOK issues, and it
asked `read_counter_parents` alone. amsart scopes the equation counter to
the section without declaring it, so both amsart papers printed 1, 2, 3
where their own pages print (2.1). `build_label_index` and `float_units`
had been taught the class table one commit earlier and this third reader
had not, which is K179's shape again, one file over.
Its equation-count check still fails 2609.04930 at 50 against 37, and that
is the READING side: 54 marker values appear in the page text and only 37
stand alone on an extracted line. Widening the rule over-counts, because a
cross-reference to (2.1) wears the same shape.
*Status: fixed, `EveryReaderOfTheConventionsUsesThem`. Count check open.*

### K186

**The book numbered appendix equations 8.1 where the paper prints A.1.**
`flat_equation_numbers` walks sections to build the string in front of a
scoped equation counter, and walked straight through `\appendix`. On
2609.04930 that issued 8.1 to 8.9 for equations its pages print as A.1
and B.1, nine of the eleven numbers absent from that paper's pages. The
fourth reader of the same fact, after `build_label_index`, `float_units`
and the class table. The appendix alternative sits LAST in the pattern
because the star and the environment are read by group NUMBER. Found by
asking whether every number we ASSIGN appears on the page, which
separates an over-count from a marker nobody could isolate; comparing
totals cannot.
*Status: fixed, `TheEquationWalkerKnowsTheAppendixToo`. Three remain.*
