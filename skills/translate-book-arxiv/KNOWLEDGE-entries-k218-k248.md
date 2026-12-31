# KNOWLEDGE entries K218–K248

Full text of these findings: mechanism, measurement and status.
`KNOWLEDGE.md` keeps each claim and status compressed; open this
file when a compressed entry is not enough to act on.

### K218

**texmath refuses a whole formula over one command it does not know, and prints all of it as TeX.**
Measured with pandoc 3.10.2: `\notag`, `\textcolor`, `\color{c}` before
`\bm`, `\smash`, `\verb`, `\emph` and a `\rm` inside `\text` each sink the
formula they stand in; `\nonumber` is accepted. 58 of 2609.11716's formulas,
GPT-3's dataset-filter formula and PaLM's table footnote letters printed as
source. `drop_math_colour` rewrites each to a form texmath reads (colour and
`\smash` dropped to the group, `\verb` to `\texttt`, `\emph` to `\textit`),
and `\notag` is spelled `\nonumber` rather than deleted, because the equation
counters read it too: deleting both took VAE from 24 equation numbers to 35.
*Status: LOCKED, `test_math_colour`, `test_nested_math_text`, `test_equation_numbering`. Re-measure after a pandoc major bump.*

### K219

**Equation numbers are assigned to display formulas in order, so one false display shifts every number after it.**
Nothing checks that a display is a formula; position is all the counter sees.
pandoc escapes brackets as `\[ \]`, and the HTML reader with
`tex_math_single_backslash` reads that as display maths: Shor's citation list
`[Teich et al. 1988, ...]` took (2.2) and every later number landed one late;
ResNet's caption citation [41] printed as a centred 41. Escaped brackets
around prose (three words of three letters, or 40 characters or fewer) are
unescaped; figure captions write `&#91;` `&#93;`. The symptom is a build
refused over equation numbers that are off by one from some point on.
*Status: LOCKED, `test_escaped_citation_brackets`, `test_caption_brackets`.*

### K220

**pandoc drops `\tag` and numbers an align once; LaTeX numbers it row by row.**
ViT's eight equations in one align showed one number, and every label in a
four-row align resolved to equation 1. Rows now carry their number in a
column of their own (`tag_equation_rows`), the label index counts rows, and a
label on a `\nonumber` row names the next numbered row (GAN and SINQ broke
without that). A starred display numbered by hand (`\addtocounter` +
`\tag`, VAE's `\eqnr`) becomes an ordinary numbered one. pandoc's MathML pads
no cell, so the second and later column pairs get LaTeX's gap back.
*Status: LOCKED, `test_equation_rows`, `test_align_row_labels`, `test_alignment_pairs`, `test_arxiv_backend`.*

### K221

**citeproc lists only the works it sees cited, merges `@a [@b]`, and its default style cuts seven or more authors to three.**
A key cited only inside a raw table float is invisible to it (ViT lost
Touvron et al. 2020), so every cited key is now `\nocite`d before
`\end{document}`, as LaTeX lists every cited work. pandoc writes
`\citet{a,b}` as `@a [@b]`, which citeproc folds into one parenthesis; it is
split into one `\citet` per key, as natbib prints. citeproc also appends the
list after the appendix unless told where; the list now stays at
`\bibliography`, with a patched CSL that names every author. An alphabetic
.bbl labels list and citations alike (`[BJP12]`), and `$^+$` prints as `+`.
*Status: LOCKED, `test_arxiv_backend`, `test_citation_intext`, `test_bibliography_place`, `test_table_citations_inlined`.*

### K222

**pandoc silently drops what it reads no class for: `\abstract{...}`, an unpaired `\footnotetext`, llncs theorem-likes, scrextend's `addmargin`.**
Each left no error and no text. The demo book of 2609.11801 went from its
authors to Figure 1; the demo's equal-advising note and a BERT table note
vanished; AdamX's lemmas and PaLM's worked examples reached the HTML as raw
LaTeX and the build refused them. The backend now writes each in a form pandoc
reads: an abstract environment, a paragraph, `\newtheorem` honouring
envcountsame/envcountsect, a quote. Pattern for the next one: a class or
package defines it, pandoc reads no class, so the source has to say it plainly.
*Status: LOCKED, `test_arxiv_backend`, `test_theorem_envs`.*

### K223

**Figures arrive in more wrappers than `figure`: cropped copies, shared lines, `\raisebox`, minipages, layout tabulars, subfigures.**
Each one lost a number or a caption in ViT or VAE: a cropped `_trim.png` missed
the panel map (figure 10 printed as 11 to 13); panels side by side on one line
were not split (figure 13 bare); a graphic inside `\raisebox` stayed raw LaTeX;
captioned minipages shared one figure (figure 3 lost its caption); a tabular
that only lays out graphics became a table (figure 1); a subfigure caption was
taken for the figure's. A figure count that disagrees with the PDF is the
symptom to look for.
*Status: LOCKED, `test_trimmed_panel_number`, `test_minipage_float_units`, `test_arxiv_backend`.*

### K224

**The table finder and the colspec reader must agree on every tabular variant.**
A wider pattern named `_TABULAR_BEGIN_RE` shadowed the finder's, so a
`tabularx` or a display `array` opened a table that never closed and every
later table went unconverted. numbering.py had the same fault in
`_SETCOUNTER_RE`: a module-level name assigned twice keeps the second. The column format lost siunitx `S`, a paper's
own column letters and `*{n}{c}`: PaLM's `ll SS|SSSS` became `ll|` and pandoc
gave the table up. A table citation resolves only if the keys are read from
the inlined .bbl before the list is rendered, including acl_natbib's braced
labels.
*Status: LOCKED, `test_table_finder_envs`, `test_table_fragments`, `test_table_citations_inlined`.*

### K225

**A heading's number taken from the PDF must survive repeats, wraps and ligatures.**
Extends K215. A title printed twice (ViT's two "Self-supervision") takes its
numbers in order, per level; a number the PDF sets on its own line above a
wrapped title still matches; NFKC folds the `ﬁ` ligature before comparing
(two Sentence-BERT headings). The heading's original-title bracket takes its
formulas from the translated title, fully expanded, and is not removed by the
first-use gloss dedupe.
*Status: LOCKED, `test_split_line_prefixes`, `test_heading_kept_name`, `test_heading_math`, `test_gloss_first_use`.*

### K226

**Author lists are read line by line; a comma is not a separator.**
Splitting `\author` on commas refused whole lists in six papers (Sentence-BERT,
ViT, CafeQ, BERT, GAN, ResNet) because an affiliation or a mark held one. A
line is an author if it reads as a name; Team, Group, Labs and AI lines are
not. Affiliations are printed since K230.
*Status: LOCKED, `test_latex_authors`.*

### K227

**A probe that fails a correct book costs a rerun and teaches agents to distrust the probes.**
Extends K213. This cycle's false failures, each now exempt: a reference
heading carrying its number or its original title; a heading the glossary
keeps in English; `\{16,32\}` and a formula's own bars; `~65` read as a tie;
a table caption naming a figure read as the table's number; a code-font cell
read as an untranslated header; a commented-out table, a math array or a
graphic layout counted as a table; a dash the page prints as an en dash; a
stylesheet comment naming table tags; a cross-reference key read as a gloss;
a gloss the build already removed.
*Status: LOCKED, `test_leak_probe`, `test_inventory_probe`, `test_table_probe`, `test_float_number_probe`, `test_table_language`, `test_collapsed_tables`.*

### K228

**In Claude Code a skill's pre-approvals hold for the turn that invoked it, and a finished background agent starts a new turn.**
Measured on headless e2e runs (`--allowedTools "Skill"`, permission mode
default): translators launched in the background each ended in a new turn,
and every write and script after the first batch was refused. Foreground
batches keep the whole run in one turn. The same runs showed that a command
sent through PowerShell is refused where the rules name the Bash tool, and
that a translator told to fetch its term table was refused and translated
without one; SKILL.md now names Bash and pastes the table into the prompt.
A render script an agent writes itself is not pre-approved either, hence
`render_pages.py`.
*Status: GUARDED only by SKILL.md's wording and the headless e2e run; `test_render_pages` covers the script. measured 2026-10-09.*

### K229

**The fixes of v0.5.0 were judged on the corpus, not on the three papers that found them.**
Three papers found them, so each was checked for fitting only those three:
every paper in the corpus was converted, dry-run and probed with v0.4.9 and
with the new code, and the probe logs compared paper by paper. The 25 papers
that ship LaTeX all build (v0.4.9 refused 7), no paper agrees less with its
original PDF, and equation totals match the LaTeX (Maynard 106, Randmat 59,
GAN 6). The comparison caught two regressions before release, GAN's and
SINQ's row labels and Shor's numbers. Higgs now stops on a defect it used to
ship. `tools/corpus_compare.py` runs it again.
*Status: measured 2026-10-10, pandoc 3.10.2.*

### K230

**The title page prints affiliations and notes from `arxiv_backend.read_title_block`.**
Returns `{'authors': [(name, marks)], 'affiliations': [(mark, text)],
'notes': [..]}`. Marks travel as `..` placeholders
(`_encode_marks`), ignored by `_bare_author`. A line starting with a mark is
an affiliation and runs to the next mark. URLs, dedications, "is/are with"
and 20+ word lines are dropped; equal-contribution lines go to `notes`.
`_renewed_body` reads muxlab's `\authorlist`; `_tex_group` strips comments
first (spectre's commented `\{`). `marked_byline` prints `<sup>` only when
affiliations or notes exist; none where the body has them (`\thanks`, ICML).
*Status: LOCKED, `test_title_block`, `test_latex_authors`; corpus 2026-10-10.*

### K231

**`arxiv_backend.pick_bbl` chooses the `.bbl` that matches `\jobname`.**
A source with several `.bbl` files took the first one `glob` returned.
`pick_bbl(root, main_tex)` prefers `<main stem>.bbl`, then a single file,
then the sorted first with a warning. `inline_bibliography` and
`build_citation_map` both call it.
*Status: LOCKED, `test_arxiv_backend`.*

### K232

**Table fragments render every natbib form per key.**
`latex_tables._FRAGMENT_CITE_RE` catches `\cite*`, `\Cite*` and optional
arguments; `_NATBIB_FORMS` covers `t`, `author`, `alt`, `alp`, `year`,
`yearpar`, and a multi-key cite renders each key. `_LABEL_YEAR_TAIL_RE` splits
the year off the label. Before: `\citeauthor` and `\citeyearpar` inside a
table cell printed raw.
*Status: LOCKED, `test_table_fragments`.*

### K233

**A proper name carried from the source is not an untranslated block.**
`verify_chunk.check_untranslated_blocks(..., source=)` drops runs matched by
`_NAME_RUN_RE` (capitalised words joined by of/the/and/for/de/von/van) that
also occur in the source. The demo run failed on "University of Amsterdam".
*Status: LOCKED, `test_contact_line`.*

### K234

**Brace matchers skip escaped braces.**
`build_common._balanced_group` steps over `\x` (`i += 2`), and
`_brace_group`, `arxiv_backend._balanced_arg`, `format_probe._balanced` and
`table_probe._matching_brace` use the same rule. An unescaped matcher closed
`\{16,32\}` early or ran past the group.
*Status: LOCKED, `test_brace_groups`.*

### K235

**Under a plugin install Step 9 writes to `<temp_dir>/findings.md`.**
The plugin's skill folder is outside the working folder; the 2609.11801 run
had its KNOWLEDGE.md write refused. SKILL.md Step 9 "**Where to write.**"
names `findings.md`, and the final report names the file for an issue.
`--cleanup-only` keeps it.
*Status: GUARDED by `test_knowledge` (wording); measured on e2e14_demo 2026-10-10.*

### K236

**A float stacking image, caption, image, caption is two figures.**
`arxiv_backend.split_stacked_captions` splits it before pandoc (refuses a cut
that breaks an environment); `numbering.float_units` cuts after a caption at
the next content, so a label after a `\vspace` stays with its caption.
PaLM Figs 13/14; ResNet Tables 7/8.
*Status: LOCKED, `test_stacked_captions`.*

### K237

**A drawn figure's rules may be one-pixel images, not vector paths.**
Ghostscript paints `\rule` as a stretched 1x1 image (Shor Fig 5.1, gnuplot
`picture`). `drawn_figures._drawing_rects` counts them; an axis title level
with the plot joins; gnuplot's `\unitlength`/`\newsavebox`/`\sbox` setup goes
with the drawing.
*Status: LOCKED, `test_drawn_figures`.*

### K238

**Raw-table captions: one caption over two tabulars prints once; a `\cref`
prints word and number; the DOCX caption is bold once.**
`find_raw_latex_tables` (Shor 3.1), `resolve_fragment_crefs` with
`numbering.reference_renderer` (PaLM, 14 keys), markdown path no longer wraps
an already-badged caption (23/25 DOCX printed `****표 N**`).
*Status: LOCKED, `test_float_span`, `test_fragment_crefs`, `test_table_fragments`.*

### K239

**`$a$$b$` is two formulas; every `$$` regex read it as a display.**
`join_adjacent_inline_math` writes `${a}{b}$` first in `postprocess_markdown`;
mispaired, `repair_display_math` removed blank lines from 1,700 chars of
prose (planck). Code spans are skipped by their backtick run length.
*Status: LOCKED, `test_arxiv_backend.FormulasBackToBack`.*

### K240

**Things that stopped pandoc on planck.**
`\and` left by an unwrapped `\institute` (now a paragraph break);
`\ifmmode` macros taking the `\else` branch inside a formula
(`paper_macros.mode_free_definitions` -> `\ensuremath{math branch}`, `$..$`
inside it -> `\mathrm{..}`); `\providecommand{\x[1]}` (count moved out);
`%` inside `\href`/`\url` (escaped; otherwise the link's brace was lost and
every footnote definition after it vanished).
*Status: LOCKED, `test_front_matter`, `test_paper_macros`, `test_arxiv_backend`.*

### K241

**Plain-TeX tables and tables inside formulas.**
`halign_tables.py`: `\halign` (A&A template, `\setbox\tablebox=\vbox`,
`\omit`, `\multispan`, `\noalign{\hrule}`, active-character kerns) -> tabular.
`math_tabulars.py`: a tabular inside a display -> `array` (text runs as
`\text{}`); `\\[2pt]` is a line break, never a display opener.
*Status: LOCKED, `test_halign_tables`, `test_math_tabulars`.*

### K242

**Figures pandoc does not form: `center` inside a figure, boxed text,
image-less figures, `\captionof{figure}` minipages.**
`unwrap_centered_figures`, `unwrap_boxes` (`\fbox`/`\framebox`/`\parbox`;
gpt3's articles were dropped whole), `badge_imageless_figures` (badge at
conversion, labelled text/table figures only; gpt3 G.1-G.51),
`split_captioned_minipages` accepts `\captionof{figure}` (gpt3 H.2).
*Status: LOCKED, `test_stacked_captions`, `test_arxiv_backend`.*

### K243

**A group colour declaration becomes `\textcolor`, outside formulas and
listings only.** pandoc kept `{\color{gray}..}` raw; in `\tt` it printed
(gpt3 x16). texmath reads `\color`, not `\textcolor`; `algorithm_float` reads
listing colours itself. `leak_probe.styled_code` flags a style command
opening a code span.
*Status: LOCKED, `test_stacked_captions`, `test_leak_probe`.*

### K244

**Equation numbers come from one walk: `numbering.equation_units`.**
Lettered groups (`subequations`, A&A `\beglet`) step once and letter what they
hold; the paper's display macros (`\twoonesig`, `\be`/`\ee`) are expanded
first; `\tag` prints without stepping; only the document body is walked
(pass `strip_tex_comments(raw, keep_definitions=True)`). Used by
`flat_equation_numbers`, `build_label_index` (walk labels win) and
source_probe (counter steps vs printed maxima). `split_display_groups` gives
each equation of a group its own `$$`. planck: 84 = 84, sequence matches PDF.
*Status: LOCKED, `test_equation_units`, `test_label_index_math`, `test_align_rows`.*

### K245

**Formula rewrites for texmath (`latex_cleanup._plain_tex_math`,
`_unbox_math`, `_mixed_boxes`).**
`\over` -> `\frac` in its group/`\left..\right`/cell; `\mathchoice` -> display
branch; `\boldmath` -> `\boldsymbol`; `\o` etc. -> `\text{ø}`; `\\` in an inline
formula -> space; `\text{\bfseries ..}` -> `\textbf`; `\mbox{\mathrm{..}}` and
text boxes holding formula parts split into runs; `{\rm(x)}` needs no space.
Definitions: aa.cls stacked relations -> `\gtrsim`/`\lesssim`; decimal marks
(`\pdeg`) -> `{.}^{\circ}`; txfonts `\varv` etc.
*Status: LOCKED, `test_plain_tex_math`, `test_paper_macros`.*

### K246

**Heading gloss and PDF matching.**
`clean_heading_title` drops bare groups, `\ `, footnotes, keeps a cited
label's braces for `cited_titles`. `prefixes_from_lines` matches a wrapped
title on its formula letters and reads `Conclusions42` as footnote 42.
aa.cls `\paragraph` is run-in (`_CLASS_CONVENTIONS['aa']`).
*Status: LOCKED, `test_heading_math`, `test_split_line_prefixes`.*

### K247

**Probe reading fixes this cycle.**
source_probe: compares a printed letter (`11a`) when ours has one; a float
label after a running word is a reference, not a caption. format_probe:
dotted table badges, figure numbers mixing `4.11` and `G.1`. leak_probe:
bracketed cref keys, `<0.1%`, `\textbackslash`/`\~{}` printed by the paper.
*Status: LOCKED, `test_source_probe_reading`, `test_sweep_locks`, `test_leak_probe`.*

### K248

**Footnotes print under the paragraph that cites them.**
`--reference-location=block` on the HTML pandoc call; Chromium has no
page-foot float. Styled as `aside.footnotes` in template_ebook.html. User
decision 2026-10-10 (block over section end or Paged.js).
*Status: measured 2026-10-10, PaLM book.pdf p5.*
