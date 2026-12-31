# KNOWLEDGE.md: findings log

Hard-won facts that **code cannot enforce on its own**. Read when output looks
wrong; append findings per [Maintenance protocol](#maintenance-protocol)
(Step 9 of SKILL.md). Entries are claim plus status; full mechanism and
measurement are in the detail files at the end. No status line = no test named.

## Core principles

- **The characteristic failure is the silent drop**: content is simply not
  there and the build prints OK. Bisect the artifact chain below.
- **Nothing fails; things disagree** at boundaries between correct tools. A
  count is evidence only against something the same code path did not produce.
  Verify against the original paper, each format, and the finished artefact.
- **pandoc drops what it has no reader for, silently** (raw LaTeX on the HTML
  path, raw HTML in DOCX, unknown environments/commands with their contents).
  Rewrite such constructs at ingest, before floats are resolved.
- **Structure comes from the source, never formatting** — and never comments,
  definitions or disabled blocks. Numbering belongs to the class; read it off
  the source PDF/declarations, and if the ladder is not 1:1, label nothing.
- **One reader knowing a spelling its neighbour does not** recurs; grep for
  the other readers.
- **A lesson only holds where the mistake is made**: put the check in the
  authoring step. A check not silent on a correct book is worse than none;
  measure thresholds against the corpus, not one paper.
- **Dry-run untranslated chunks before translating** (K34); settle the
  glossary first.

## Open

K145 (.bib brace fault), K185–K187 (equation numbers on 2609.04930),
K196 (vector-figure text; blocks K195), K193 (dry runs feed the referee),
K199 (fidelity dip per heading), K121/K141/K142 (macro collection declined),
K168 (CJK line-break), K201 (glossary aliases), K40 (captions in placeholders).

## Symptom index

Each entry once; full symptom index in `KNOWLEDGE-reference.md`.

| Area | Entries |
|---|---|
| Silent drops; build says OK | [K1](#k1) [K16](#k16) [K25](#k25) [K51](#k51) [K57](#k57) [K68](#k68) [K78](#k78) [K83](#k83) [K88](#k88) [K91](#k91) [K97](#k97) [K98](#k98) [K110](#k110) [K122](#k122) [K123](#k123) [K202](#k202) [K203](#k203) [K209](#k209) [K222](#k222) [K224](#k224) |
| Misleading checks/probes | [K24](#k24) [K32](#k32) [K36](#k36) [K61](#k61) [K70](#k70) [K79](#k79) [K80](#k80) [K92](#k92) [K124](#k124) [K125](#k125) [K127](#k127) [K129](#k129) [K152](#k152) [K157](#k157) [K162](#k162) [K163](#k163) [K167](#k167) [K169](#k169) [K170](#k170) [K173](#k173) [K176](#k176) [K177](#k177) [K184](#k184) [K190](#k190) [K193](#k193) [K199](#k199) [K213](#k213) [K216](#k216) [K227](#k227) [K229](#k229) [K96](#k96) |
| Tables | [K3](#k3) [K27](#k27) [K35](#k35) [K40](#k40) [K41](#k41) [K49](#k49) [K52](#k52) [K53](#k53) [K56](#k56) [K62](#k62) [K64](#k64) [K65](#k65) [K66](#k66) [K67](#k67) [K69](#k69) [K71](#k71) [K84](#k84) [K85](#k85) [K86](#k86) [K87](#k87) [K89](#k89) [K99](#k99) [K102](#k102) [K103](#k103) [K111](#k111) [K154](#k154) [K155](#k155) [K158](#k158) [K161](#k161) [K165](#k165) [K172](#k172) [K211](#k211) [K232](#k232) [K236](#k236) [K238](#k238) [K241](#k241) |
| Figures and images | [K31](#k31) [K48](#k48) [K54](#k54) [K93](#k93) [K94](#k94) [K101](#k101) [K137](#k137) [K148](#k148) [K196](#k196) [K207](#k207) [K237](#k237) [K242](#k242) [K81](#k81) [K194](#k194) [K223](#k223) [K22](#k22) |
| Equations/maths | [K15](#k15) [K19](#k19) [K28](#k28) [K44](#k44) [K46](#k46) [K55](#k55) [K63](#k63) [K90](#k90) [K100](#k100) [K109](#k109) [K115](#k115) [K116](#k116) [K118](#k118) [K121](#k121) [K132](#k132) [K133](#k133) [K134](#k134) [K135](#k135) [K136](#k136) [K141](#k141) [K142](#k142) [K147](#k147) [K151](#k151) [K166](#k166) [K168](#k168) [K175](#k175) [K178](#k178) [K179](#k179) [K182](#k182) [K185](#k185) [K186](#k186) [K187](#k187) [K218](#k218) [K219](#k219) [K220](#k220) [K239](#k239) [K243](#k243) [K244](#k244) [K245](#k245) |
| Numbering/refs/citations | [K10](#k10) [K20](#k20) [K26](#k26) [K29](#k29) [K33](#k33) [K37](#k37) [K39](#k39) [K43](#k43) [K47](#k47) [K58](#k58) [K73](#k73) [K77](#k77) [K82](#k82) [K113](#k113) [K114](#k114) [K119](#k119) [K120](#k120) [K126](#k126) [K128](#k128) [K130](#k130) [K131](#k131) [K149](#k149) [K164](#k164) [K171](#k171) [K180](#k180) [K181](#k181) [K183](#k183) [K189](#k189) [K204](#k204) [K206](#k206) [K212](#k212) [K214](#k214) [K215](#k215) [K221](#k221) [K225](#k225) [K231](#k231) [K246](#k246) [K247](#k247) [K188](#k188) |
| Headings/title/authors | [K9](#k9) [K11](#k11) [K14](#k14) [K17](#k17) [K18](#k18) [K95](#k95) [K104](#k104) [K138](#k138) [K139](#k139) [K153](#k153) [K156](#k156) [K159](#k159) [K160](#k160) [K191](#k191) [K195](#k195) [K197](#k197) [K205](#k205) [K226](#k226) [K230](#k230) [K240](#k240) [K200](#k200) |
| Bibliography | [K38](#k38) [K74](#k74) [K75](#k75) [K107](#k107) [K117](#k117) [K192](#k192) [K198](#k198) [K208](#k208) |
| Translation/glossary/chunks | [K34](#k34) [K42](#k42) [K45](#k45) [K50](#k50) [K59](#k59) [K72](#k72) [K76](#k76) [K108](#k108) [K112](#k112) [K150](#k150) [K201](#k201) [K228](#k228) [K233](#k233) |
| Ingest/macros/pandoc refusals | [K105](#k105) [K106](#k106) [K140](#k140) [K144](#k144) [K145](#k145) [K146](#k146) [K210](#k210) [K234](#k234) |
| Print/PDF/fonts/layout | [K2](#k2) [K4](#k4) [K5](#k5) [K6](#k6) [K7](#k7) [K8](#k8) [K12](#k12) [K13](#k13) [K21](#k21) [K60](#k60) [K217](#k217) [K248](#k248) |
| Format disagreement | [K23](#k23) [K143](#k143) |
| Process/tooling | [K174](#k174) [K235](#k235) [K30](#k30) |

## The diagnostic chain

Bisect to the first stage where it is gone; each file survives in `<temp_dir>`:

| # | Artifact | Produced by | What it proves |
|---|---|---|---|
| 1 | `chunkNNNN.md` | `convert.py` | ingestion worked |
| 2 | `output_chunkNNNN.md` | translator sub-agent | translation kept the structure |
| 3 | `output.md` | `merge_and_build` merge | merge + placeholder restore worked |
| 4 | `prepared.md` | refs + markdown tables | DOCX source |
| 5 | `pandoc_input.md` | refs + HTML tables | HTML/PDF/EPUB source |
| 6 | `output.html` | pandoc | markdown → HTML survived |
| 7 | `book_doc.html` | template + `add_print_toc_to_ebook` | template + TOC applied |
| 8 | `book.pdf` | `chromium_pdf` | rendering + pagination |

```bash
for f in output.md prepared.md pandoc_input.md output.html book_doc.html; do
  printf '%-18s %s\n' "$f" "$(grep -c '111M' "$f" 2>/dev/null)"
done
python tests/layout_probe.py --strict            # geometry, fonts, overflow
python tests/layout_probe.py --stress --strict   # pagination under load
python tests/format_probe.py <temp_dir> --strict # DOCX/EPUB/PDF agree
python tests/source_probe.py <temp_dir> --strict # numbers match original
```

## Entries

### K1
**Raw LaTeX tables vanish on the HTML path.**
*LOCKED: `RawLatexTableTests`.*
### K2
**Never put a variable font in a CJK stack.**
*LOCKED: `test_ko_stack_lists_no_variable_font`.*
### K3
**A shell heredoc / `printf` / `echo` collapses `\\` to `\`.**
*GUARDED: `_validate_chunk_latex`.*
### K4
**An unscoped `max-width` media query fires while printing.**
*LOCKED: `test_responsive_blocks_are_scoped_to_screen`.*
### K5
**The print block must come last in the stylesheet.**
*LOCKED: `test_ebook_template_print_block_is_last`.*
### K6
**`--user-data-dir` is load-bearing for headless Chrome.**
*LOCKED: `test_user_data_dir_is_the_given_profile_dir`.*
### K7
**Do not probe a browser with `--version` on Windows.**
*LOCKED: `test_does_not_probe_with_version`.*
### K8
**`chrome --headless --print-to-pdf` DOES honour `@page { size / margin }`.**
*Status: measured 2026-08-20, Chrome 149. Re-verify after a major Chrome bump.*
### K9
**arXiv PDFs routinely ship an empty `/Title`.**
*LOCKED: `LatexTitleTests`.*
### K10
**A paper with a precompiled `.bbl` and no `.bib` leaves `[@key]` unresolved**
*LOCKED: `ReferenceResolutionTests`.*
### K11
**Short CJK headings defeat a naive text search.**
*Status: in `chromium_pdf._heading_index`. Behavioural, not unit-testable without a rendered PDF.*
### K12
**PyMuPDF block bboxes are glyph EM boxes, not ink.**
### K13
**Korean print typography, for A4.** 11.5pt/1.75/18mm → 44.4 chars/line; ragged right, `keep-all`.
### K14
**In this pipeline `h1` is every top-level section, not a chapter.**
*Status: `layout.PRINT_PROFILES`. Measure before assuming a heading level means what its name suggests.*
### K15
**A bare backslash inside injected HTML eats the next `<`.**
*LOCKED: `test_backslashes_are_escaped_in_injected_html`.*
### K16
**A fidelity gate that counts the wrong thing is worse than none.**
### K17
**pandoc silently drops any LaTeX environment it treats as metadata.**
*LOCKED: `FrontMatterTests`.*
### K18
**`\IEEEPARstart{T}{raining}` is a word, not decoration.**
*LOCKED: `LatexLeftoverTests`.*
### K19
**`\[x\]` in generated markdown is an escaped bracket, not display math.**
*LOCKED: `test_escaped_brackets_stop_being_display_math`.*
### K20
**Strip LaTeX comments before reading structure out of a `.tex`.**
*LOCKED: `SectionNumberingTests`.*
### K21
**A 2-column Korean translation of a 2-column paper is not possible on A4.**
### K22
**Do not infer document structure from formatting.**
*LOCKED: `CaptionSourceLookupTests`.*
### K23
**Raw HTML survives the HTML path and nothing else.**
*LOCKED: `tests/format_probe.py`.*
### K24
**Writing a finding down does not stop it happening.**
### K25
**Verify each output format, not the one you happened to look at.**
### K26
**Section numbering belongs to the document class, so it cannot be derived from the .tex, read it off the source PDF.** Partly superseded by K215.
*LOCKED: `SectionNumberingTests`.*
### K27
**Strip presentation-only LaTeX before pandoc WRITES the markdown, not after.**
*GUARDED: `sanitize_tex`.*
### K28
**pandoc's TeX reader implements none of the pre-LaTeX2e font switches and fails the WHOLE formula on one.**
*LOCKED: `normalize_math_commands`.*
### K29
**`\paragraph` and `\subparagraph` are heading rungs.**
*LOCKED: `read_tex_headings`.*
### K30
**A `re.sub` replacement built from document text is a template, not a literal.**
*GUARDED: every computed `re.sub` replacement takes a callable (audited 2026-08-20).*
### K31
**One image is not one figure.**
*LOCKED: `figure_panels`.*
### K32
**Counting reader-visible LaTeX means stripping `<annotation>` first.**
### K33
**Resolving a reference has to absorb the word in front of it.**
*LOCKED: `CrossReferenceSubstitutionTests`.*
### K34
**Dry-run the build on UNtranslated chunks before spending any translation effort.** Copy chunks verbatim to outputs and build first.
### K35
**A pandoc *simple* table cannot survive translation into CJK.**
*Status: set in `arxiv_backend._WRITER`; measured 2026-08-20, pandoc 3.10.2.*
### K36
**Strip `<annotation>` anywhere heading HTML becomes plain text.**
*LOCKED: `_ANNOTATION_RE`.*
### K37
**A `\label` after `\end{figure}` names the enclosing section, not the float.**
*LOCKED: `test_a_label_after_a_float_names_the_enclosing_section`.*
### K38
**A paper can carry two reference lists.**
*LOCKED: `BibliographyTests`.*
### K39
**Adding a heading changes the heading count.**
### K40
**A ⟦T####⟧ placeholder hides the table's caption and headers from the translator.** Keeping `\caption{}` outside placeholder not yet done.
*GUARDED: `check_table_language`.*
### K41
**`\resizebox` around a tabular makes pandoc throw the float's caption away.**
*LOCKED: `ResizeboxTests`.*
### K42
**Editing a `.math.json` sidecar does not invalidate `output.md`.** Delete `output.md`, rebuild; `--force-html` is not enough.
### K43
**Absorb the TARGET language's reference word, not just the English one.**
*LOCKED: `CrossReferenceSubstitutionTests`.*
### K44
**MathML Core has no `rowspacing`, so the rows of an `aligned` block touch.**
*LOCKED: `test_multi_row_equations_get_row_spacing`.*
### K45
**A translated term a reader cannot map back to its English is worse than the English.**
### K46
**Number the displayed equations, or the resolved references point at nothing.**
*LOCKED: `EquationNumberTests`.*
### K47
**LaTeX numbers a float when `\caption` runs, not when the environment opens.**
*LOCKED: `ReferenceResolutionTests`.*
### K48
**pandoc reads a fixed set of figure constructs; anything else is dropped in silence.**
*LOCKED: `FigureSurvivalTests`.*
### K49
**A position-delimited table cannot survive placeholder restoration.**
*GUARDED: `arxiv_backend._WRITER`.*
### K50
**A source chunk's hash is what decides re-translation, so repairing one in place has to re-hash it.**
*GUARDED: `run_state.py plan`.*
### K51
**Every check here compares the build against itself, except one.**
*LOCKED: `tests/source_probe.py`.*
### K52
**pandoc measures a grid or simple table by DISPLAY width, so translating one into a wide script breaks it.**
*LOCKED: `CollapsedTableTests`.*
### K53
**pandoc rewrites a raw table's shape on the way out, twice over.**
*LOCKED: `ColumnSpecTests`.*
### K54
**A figure panel drawn at full text width cannot share a page with anything.**
*LOCKED: `PanelWidthTests`.*
### K55
**Our own reader turns an escaped bracket back into display maths.**
*LOCKED: `EscapedBracketTests`.*
### K56
**`pandoc -t markdown` picks the table style itself, and its choice can lose the table.**
*LOCKED: `FragmentWriterTests`.*
### K57
**Nothing in this pipeline fails; it disagrees.**
*Status: measured over three reviews of three books.*
### K58
**Resolving a reference changes the sentence after the translator has left.**
*LOCKED: `ParticleAgreementTests`.*
### K59
**Papers ship broken sentences, and the translation takes the blame.**
*LOCKED: `SourceSanityTests`.*
### K60
**Every link in the web TOC was dead, on all three books.**
*LOCKED: `WebTocAnchorTests`.*
### K61
**A fix landed on Tuesday is a defect on Wednesday unless something re-reads it.**
*LOCKED: `ParticleAgreementTests`.*
### K62
**Number the table captions too, and take the caption from the right half of the float.**
*LOCKED: `TableCaptionNumberTests`.*
### K63
**`text-align: center` does not centre a display formula.** Superseded by K151 — no flex centring.
*LOCKED: `DisplayMathCenteringTests`.*
### K64
**Deleting `\cmidrule` cost the table its structure, not just a line.**
*LOCKED: `TableHeaderPromotionTests`.*
### K65
**A paper marks its row groups three ways and pandoc renders none of them.**
*LOCKED: `SoftGroupRuleTests`.*
### K66
**Turning a table format off does not make a table safe; it makes it vanish.**
*LOCKED: `GridTableConversionTests`.*
### K67
**A stylesheet can be correct for one format and absent from the other two.**
*LOCKED: `TemplateRuleTests`.*
### K68
**Count the thing only the builder writes, never the thing a reader says.**
*LOCKED: `CaptionNumberTests`.*
### K69
**pandoc marks one Word header row, or none.**
*LOCKED: `DocxHeaderRowTests`.*
### K70
**A sub-agent reports success by finishing, and so does a broken one.**
*LOCKED: `test_verify_chunk.py`.*
### K71
**Translation changes words. Anything else it changed is a defect.**
*LOCKED: `test_verify_tables.py`.*
### K72
**A glossary that omits the hard words has not deferred the decision, it has distributed it.**
*LOCKED: `test_term_consistency.py`.*
### K73
**A reference nobody can see is a reference nobody follows.**
*LOCKED: `test_xref_links.py`.*
### K74
**A bibliography arrives in three shapes and only one of them is delimited.**
*LOCKED: `test_convert_bibliography.py`.*
### K75
**A third of what the translators were given came back unchanged.**
*Status: measured 2026-08-25 on SINQ, CafeQ, AlphaQ.*
### K76
**A hyphenated compound and its spaced form are one term; `re.escape` says they are two.**
*LOCKED: `SeparatorFlexibleMatchingTests`.*
### K77
**In Korean, a check that stops at `(?![가-힣])` stops at the common case.**
*LOCKED: `DoubledLabelTests`.*
### K78
**pandoc deletes a raw LaTeX block on the HTML path, and no count notices.**
*LOCKED: `test_algorithm_float.py`.*
### K79
**A check with a ceiling and no floor moves the book one way.**
*LOCKED: `test_gloss_first_use.py`.*
### K80
**A float that carries its own `\label{}` never got the number anchor.**
*LOCKED: `test_anchor_targets.py`.*
### K81
**An image was not a figure because something followed it on the same line.**
*LOCKED: `test_figure_spacing_span.py`.*
### K82
**The resolver matched `[@key]` and the reader was shown `@key`.**
*LOCKED: `test_citation_intext.py`.*
### K83
**Two checks looked at the tables and neither looked at the paper.**
*LOCKED: `tests/table_probe.py`.*
### K84
**`\mathbf` is math-mode only, and a `tabular` cell is text mode.**
*LOCKED: `tests/test_math_font_scope.py`.*
### K85
**pandoc reads markdown inside raw HTML, and a formula is full of `*`.**
*LOCKED: `find_spliced_math`.*
### K86
**A band label is written as one box inside another, and one pass misses it.**
*LOCKED: `tests/test_rotatebox_nesting.py`.*
### K87
**`threeparttable` is two commands pandoc has no reader for, and it eats both.**
*LOCKED: notes emitted under the table, deduped per float.*
### K88
**A float span that reaches too far does not mislabel; it deletes.**
*LOCKED: `tests/test_float_span.py`.*
### K89
**A protected float is carried verbatim, so every pass that mends the body skips it.**
*LOCKED: `tests/test_table_fragments.py`.*
### K90
**Math that is display where it should be inline breaks the line it is on.**
*LOCKED: `tests/test_heading_math.py`.*
### K91
**A whole reference list can go missing, and a test can hold the door open.**
*LOCKED: `tests/test_merge_and_build.py`.*
### K92
**Walking a list backwards, one odd entry ends the walk.**
*LOCKED.*
### K93
**One float, one caption, and no width on the panels.**
*LOCKED.*
### K94
**Three symptoms, one residue on the image line.**
*LOCKED.*
### K95
**The book named no one.**
*LOCKED.*
### K96
**A lookbehind cannot see across a slice boundary.**
*LOCKED: `tests/test_raw_inline_markers.py`.*
### K97
**A check built from our own output cannot see a shared absence.**
*LOCKED: `tests/inventory_probe.py`.*
### K98
**A list of what has gone wrong is always one build behind.**
*LOCKED: `tests/leak_probe.py`.*
### K99
**A cell can be a table, and the first `\end{tabular}` is not the last.**
*LOCKED: `tests/test_nested_and_math.py`.*
### K100
**Most "unsupported maths" is not maths.**
*LOCKED: `tests/test_nested_and_math.py`.*
### K101
**A guard that recognises "ours" by a folder name.**
*LOCKED: `tests/test_conversion_edges.py`.*
### K102
**A caption the author commented out is still a caption to a scanner.**
*LOCKED: `tests/test_commented_captions.py`.*
### K103
**Two ways a figure arrives with no caption, and where each must be fixed.**
*LOCKED.*
### K104
**A note nothing references is dropped without a word.**
*LOCKED: `tests/test_orphan_footnotes.py`.*
### K105
**Not every arXiv "source" contains LaTeX.**
*LOCKED: `tests/test_source_shapes.py`.*
### K106
**A macro definition pandoc cannot read stops the whole conversion.**
*LOCKED: `tests/test_source_shapes.py`.*
### K107
**Half the bibliography was being translated.**
*LOCKED: `tests/test_bibliography_run.py`.*
### K108
**Two ways a check punished a translation for obeying its instructions.**
*LOCKED.*
### K109
**A formula and a heading, each reaching the page as source.**
*LOCKED: GAN leaks 13 → 0.*
### K110
**A wrapper with no reader swallows everything inside it, and reports as one.**
*LOCKED.*
### K111
**The starred variant is a different string, not a special case.**
*LOCKED.*
### K112
**Verbatim is three shapes, and a check that knows one fails the other two.**
*LOCKED.*
### K113
**A hardcoded environment list is a guess; `\newtheorem` is the answer.**
*LOCKED.*
### K114
**A label's prefix is the author's naming habit; requiring one loses every reference.**
*LOCKED.*
### K115
**The paper's own shorthand is not LaTeX texmath knows.**
*LOCKED.*
### K116
**`$` nested inside `\text{}` is legal, and every rule here forbade it.**
*LOCKED: no bare `$` left in chunks.*
### K117
**One unreadable entry costs the whole reference list.**
*LOCKED.*
### K118
**A pass that runs before the pass it depends on never fires.**
*LOCKED.*
### K119
**A counter scoped to a section is ours to reproduce, not a limit to accept.**
*LOCKED.*
### K120
**`\bibitem`'s optional label is not optional in practice.**
*LOCKED.*
### K121
**A collaboration keeps its macros in a `.sty`, which the flattener never follows.** Collecting measured worse (256→272 refused).
*Status: REVERTED to baseline (256), the finding stands, the fix does not.*
### K122
**`\makecell` and `\thead` empty the cell they exist to format.**
*LOCKED: `tests/test_table_cells.py`.*
### K123
**`\address` and `\institute` are dropped with the affiliation inside them.**
*LOCKED: `tests/test_front_matter.py`.*
### K124
**A check that reads its own output back reports work as damage.**
*LOCKED: `tests/test_math_fidelity_annotation.py`.*
### K125
**`meta_evidence` rejected a quote for a character the pipeline itself made.**
*LOCKED: `tests/test_meta_evidence_typography.py`.*
### K126
**A heading with maths in it cannot be found by its own text.**
*LOCKED: `tests/test_toc_math_headings.py`.*
### K127
**A `\\` inside `\substack{}` is not a row of an align block.**
*LOCKED: `tests/test_align_rows.py`.*
### K128
**A section the author commented out counts as one the translation lost.**
*LOCKED: `tests/test_comment_environment.py`.*
### K129
**Every `meta_evidence` failure the corpus has is markup, not memory.**
*Status: measured 2026-09-02 over 246 metas in 21 temp dirs.*
### K130
**"pandoc numbers it, so it is out of reach" was about pandoc, not the book.**
*LOCKED: `tests/test_theorem_statements.py`.*
### K131
**One chapter of a book, shipped alone, still numbers everything `5.x`.**
*LOCKED: `tests/test_fixed_chapter_prefix.py`.*
### K132
**"Not defined in this document" is the wrong test for "readable".**
*LOCKED: `tests/test_math_macros.py`.*
### K133
**Removing a command from a raw inline leaves a code-span delimiter.**
*LOCKED: `tests/test_index_terms.py`.*
### K134
**Inside `tabbing`, `\>` is a tab stop, and pandoc expands it anyway.**
*LOCKED: `tests/test_tabbing_tabs.py`.*
### K135
**The paper's own shorthand, resolved from the `.sty` it ships.**
*Status: done 2026-09-02. 1418 calls, 17 papers, no prose word lost.*
### K136
**"A lone trailing backslash is never valid LaTeX"; it is: `\ `.**
*LOCKED: `tests/test_row_separator_repair.py`.*
### K137
**A panel takes its letter from `\caption`, not from its position.**
*LOCKED: `tests/test_panel_letters.py`.*
### K138
**The content is in a different argument for each `\icml` command.**
*LOCKED: `tests/test_icml_front_matter.py`.*
### K139
**Eight books say "Unknown Author" about papers that name everybody.**
*LOCKED: `tests/test_latex_authors.py`.*
### K140
**An offset measured in one string, applied to another, lines up by luck.**
*LOCKED: `tests/test_paper_macros.py`.*
### K141
**Two definition forms `read_definitions` does not read, both silently.**
*Status: declined 2026-09-04; reopen only if a `\let` name reaches a page.*
### K142
**The argument-taking maths macro gap is two tokens in one paper.**
*Status: measured 2026-09-03, not attempted, the trade is K121's maths path against two tokens.*
### K143
**The EPUB is not byte-reproducible, and only the cover moves.**
*Status: measured 2026-09-03. Pass `--cover` for a stable one.*
### K144
**A store keyed on a raw arXiv id holds two rows for one paper.**
*LOCKED: `test_both_spellings_of_one_id_are_one_paper`.*
### K145
**A brace fault in the paper's own `.bib` stops the whole conversion, while that paper still builds on arXiv.** Open (2026-09-04): nothing yet keeps both equations and citations.
*Status: open, measured 2026-09-04, pandoc 3.10.2.*
### K146
**The guard against a silent downgrade read the wrong variable, so the one flag it was written for slipped past it.**
*LOCKED: `ArxivWasExplicitTests`.*
### K147
**texmath drops a whole formula over an accent whose argument is a command.**
*LOCKED: `AccentArgumentBraces`.*
### K148
**A paper can letter its appendix floats by declaring it, not by scoping the counter.**
*LOCKED: `tests/test_appendix_float_numbers.py`.*
### K149
**A prefix label doubles too, and the code said it could not.**
*LOCKED: `test_a_prefix_label_doubles_in_front_of_the_number`.*
### K150
**A chunk of machine tokens can only come back identical.**
*LOCKED: `NothingToTranslateTests`.*
### K151
**A flex container drops the first child of a formula wider than itself.**
*LOCKED: `DisplayMathCenteringTests`.*
### K152
**Re-rendering an element on its own does not reproduce its layout in the book.**
*LOCKED: `SteppingDownUntilItFits`.*
### K153
**The merge stripped the indentation off each chunk's first line.**
*LOCKED: `TrimmingAChunk`.*
### K154
**A `\ref` inside a protected float reaches pandoc, which prints the key.**
*LOCKED: `SubstitutingTheNumber`.*
### K155
**Anchoring a doubled-label rule on a bare digit misses the whole appendix.**
*LOCKED: `DoubledLabels`.*
### K156
**`\s*` after a stripped command eats the next line's indentation.**
*LOCKED: `CruftWhitespaceTests`.*
### K157
**A check that is not silent on a correct book is worse than no check.**
*LOCKED: `PrintedNumbers`.*
### K158
**`\rowcolor` is content, not decoration.**
*LOCKED: `FindingTheShadedRows`.*
### K159
**A document-wide regex will find your own comment.**
*LOCKED: `TheBylineCarriesEveryone`.*
### K160
**The book opened on its own table of contents.**
*LOCKED: `BuildingIt`.*
### K161
**Parallel agents sharing a scratch directory converge on the same filename.**
*LOCKED: `TheIncident`.*
### K162
**One character of the target script is not a translation.**
*LOCKED: `AHalfTranslatedCaptionIsCaught`.*
### K163
**A threshold fitted to one paper fires on the next one.**
*GUARDED: `WhatTheCorpusCaught`.*
### K164
**Nine citations pointed at nine unlabelled paragraphs.**
*LOCKED: `EveryEntryIsNumbered`.*
### K165
**A table header is bold without any `<strong>` in it.**
*LOCKED: `EveryBoldChineseElementReachesAFaceWithABold`.*
### K166
**Inline maths rode above the line it was set in.**
*LOCKED.*
### K167
**The merged markdown is not the book, and it answered wrongly three times.** Ask the PDF (measured 2026-09-05).
*Status: measured 2026-09-05; no test can hold this.*
### K168
**Chromium breaks beside an inline formula whatever follows it.**
*Status: both fixes reverted; one line in one of seven editions.*
### K169
**A caption that opens another caption is not that caption.**
*fixed.*
### K170
**A caption behind `%` is not a caption.**
*Status: all four fixed. The build's own gate was right every time.*
### K171
**A Chinese reference is written AROUND the number.**
*Status: both fixed. Korean unchanged across the suite.*
### K172
**A grid table is one the check can see; a simple table is not.**
*fixed.*
### K173
**A record written after the repair records the repair.**
*fixed.*
### K174
**The suite was green from one shell and red from another.**
*fixed.*
### K175
**`gather` numbers every line, and the counter gave it one.**
*fixed.*
### K176
**The caption gate stopped the build and the header shipped.**
*fixed: `scripts/table_language.py`.*
### K177
**A `\\` that ends nothing was counted as a row break, in four places.**
*fixed: `scripts/latex_rows.py`.*
### K178
**Four shapes the census had never met: two wrong, two already right.**
*fixed: `EmpheqNamesItsEnvironmentAsAnArgument`.*
### K179
**Two equation counters, each carrying a lesson the other lacked.**
*fixed: `OneCounterNotTwo`.*
### K180
**An appendix opened as an environment kept arabic section numbers.**
*fixed: `AppendixNumbering`.*
### K181
**The class numbers it, and the paper never says so.**
*fixed: `WhatTheClassSays`.*
### K182
**A label inside a display the index could not see named an earlier formula.**
*fixed: `ALabelTakesItsOwnDisplaysNumber`.*
### K183
**IEEEtran prints TABLE I, and every reference to it said 1.**
*fixed: `AFloatCounterThePaperNeverDeclares`.*
### K184
**The reference locator's real limit is word ORDER, not word choice.**
*Status: measured. Floor is three, in `check_references`.*
### K185
**An amsart paper's equations were numbered flat in the finished book.**
*fixed: `EveryReaderOfTheConventionsUsesThem`; count/notes open — see detail.*
### K186
**The book numbered appendix equations 8.1 where the paper prints A.1.**
*fixed: `TheEquationWalkerKnowsTheAppendixToo`.*
### K187
**Three of fifty equation numbers, and no rule behind them yet.** Open; left unfixed rather than guess.
*Status: open, measured. `flat_equation_numbers`.*
### K188
**A singular `\begin{appendix}` cost a paper its whole appendix.**
*fixed.*
### K189
**A run-in heading counted as a missing one, and two books lost their numbers.**
*fixed: `ARunInHeadingIsNotAMissingOne`.*
### K190
**The preflight asked whether the advisors exist, not whether they are the ones that ship.**
*fixed: `TheAdvisorCheckNoticesASkippedInstall`.*
### K191
**A heading glued to the line above is not a heading, and nothing says so.**
*fixed: `AHeadingNeedsABlankLineOrItIsNotAHeading`.*
### K192
**A wrapped reference entry read as prose and failed the chunk.**
*fixed: `AWrappedReferenceEntryIsStillAReference`.*
### K193
**A dry run feeds the referee as if it were a translation run.** Open.
*Status: open, measured. `referee.py history` shows the three runs.*
### K194
**A one-colour image can be real content: look for its soft mask.**
*Fixed: `pdf_text._image_is_dead`.*
### K195
**Heading detection by font produced 222 headings on a 28-page paper.**
*Status: reverted; section names matched as whole lines instead.*
### K196
**`is_figure_text` is a no-op on a paper whose figures are vector.** Open; blocks K195.
*Status: open. A known limit, and the blocker for [K195](#k195).*
### K197
**A section name repeated across pages is a table column header.**
*Fixed: `pdf_text.section_names_used`.*
### K198
**A paper that declares `References` must decide its own extent.**
*Fixed: `convert._BIB_SECTION_RE`.*
### K199
**`sentence_fidelity` marks down a correct heading.**
*Status: open, harmless here. The gate is 0.6 and the score is 0.95.*
### K200
**A PDF line beginning with `#` becomes a markdown heading.**
*Fixed: `pdf_text.escape_markdown`.*
### K201
**An alias can invert the term it is filed under.** No check yet.
*Fixed.*
### K202
**pandoc abandons a tabular at a column spec it cannot read.**
*Fixed: `merge_and_build.normalise_tabular_preambles`.*
### K203
**The colour rewriter swallowed a `$` and deleted the whole table.**
*Fixed: colour scope clamped to the maths it opened in.*
### K204
**A macro refused for its layout hides the structure inside it.**
*Fixed: `_NEVER_EXPAND`.*
### K205
**A font-group rewrite dropped the braces its command needed.**
*Fixed.*
### K206
**A definition is not an occurrence.**
*Fixed: `strip_tex_comments`.*
### K207
**`\caption` steps the counter, so a float without one takes no number.**
*Fixed: `_nested_counter_spans`.*
### K208
**A corporate author takes no comma.**
*Fixed.*
### K209
**`\graphicspath` is a preamble declaration, and the resolver never saw it.**
*Fixed: declaration read from `flat.tex`.*
### K210
**A census must not un-learn a shape when the source is gone.**
*Fixed.*
### K211
**Maths split out of a text group must be reopened with `\ensuremath`.**
*LOCKED: `test_nested_math_text`.*
### K212
**`\Cref{a,b}` is one reference to two labels, and both sides read one.**
*LOCKED: `test_merge_and_build.test_multi_label_reference_*`.*
### K213
**A probe that reads the source PDF its own way reads the wrong characters.**
*fixed: `pdf_text.lines_without_furniture`.*
### K214
**`\iffalse ... \fi` hides a passage as surely as a `comment` environment.**
*LOCKED: `test_comment_environment.FalseConditionalsAreSkipped`.*
### K215
**A section number on its own line above the title is still its number.**
*LOCKED: `test_split_line_prefixes`.*
### K216
**A window unique on one side names a site on that side only.**
*fixed: `source_probe.check_references`.*
### K217
**A bookmark's depth is the number of headings still open above it.**
*LOCKED: `test_outline_depths`.*
### K218
**texmath refuses a whole formula over one command it does not know, and prints all of it as TeX.**
*LOCKED: `test_math_colour`.*
### K219
**Equation numbers are assigned to display formulas in order, so one false display shifts every number after it.**
*LOCKED: `test_escaped_citation_brackets`.*
### K220
**pandoc drops `\tag` and numbers an align once; LaTeX numbers it row by row.**
*LOCKED: `test_equation_rows`.*
### K221
**citeproc lists only the works it sees cited, merges `@a [@b]`, and its default style cuts seven or more authors to three.**
*LOCKED: `test_arxiv_backend`.*
### K222
**pandoc silently drops what it reads no class for: `\abstract{...}`, an unpaired `\footnotetext`, llncs theorem-likes, scrextend's `addmargin`.**
*LOCKED: `test_arxiv_backend`.*
### K223
**Figures arrive in more wrappers than `figure`: cropped copies, shared lines, `\raisebox`, minipages, layout tabulars, subfigures.**
*LOCKED: `test_trimmed_panel_number`.*
### K224
**The table finder and the colspec reader must agree on every tabular variant.**
*LOCKED: `test_table_finder_envs`.*
### K225
**A heading's number taken from the PDF must survive repeats, wraps and ligatures.**
*LOCKED: `test_split_line_prefixes`.*
### K226
**Author lists are read line by line; a comma is not a separator.**
*LOCKED: `test_latex_authors`.*
### K227
**A probe that fails a correct book costs a rerun and teaches agents to distrust the probes.**
*LOCKED: `test_leak_probe`.*
### K228
**In Claude Code a skill's pre-approvals hold for the turn that invoked it, and a finished background agent starts a new turn.** Foreground batches, Bash, term table in prompt (2026-10-09).
*GUARDED: SKILL.md wording only.*
### K229
**The fixes of v0.5.0 were judged on the corpus, not on the three papers that found them.**
*Status: measured 2026-10-10, pandoc 3.10.2.*
### K230
**The title page prints affiliations and notes from `arxiv_backend.read_title_block`.**
*LOCKED: `test_title_block`.*
### K231
**`arxiv_backend.pick_bbl` chooses the `.bbl` that matches `\jobname`.**
*LOCKED: `test_arxiv_backend`.*
### K232
**Table fragments render every natbib form per key.**
*LOCKED: `test_table_fragments`.*
### K233
**A proper name carried from the source is not an untranslated block.**
*LOCKED: `test_contact_line`.*
### K234
**Brace matchers skip escaped braces.**
*LOCKED: `test_brace_groups`.*
### K235
**Under a plugin install Step 9 writes to `<temp_dir>/findings.md`.**
*GUARDED: `test_knowledge`.*
### K236
**A float stacking image, caption, image, caption is two figures.**
*LOCKED: `test_stacked_captions`.*
### K237
**A drawn figure's rules may be one-pixel images, not vector paths.**
*LOCKED: `test_drawn_figures`.*
### K238
**Raw-table captions: one caption over two tabulars prints once; a `\cref` prints word and number; the DOCX caption is bold once.**
*LOCKED: `test_float_span`.*
### K239
**`$a$$b$` is two formulas; every `$$` regex read it as a display.**
*LOCKED: `test_arxiv_backend.FormulasBackToBack`.*
### K240
**Things that stopped pandoc on planck.**
*LOCKED: `test_front_matter`.*
### K241
**Plain-TeX tables and tables inside formulas.**
*LOCKED: `test_halign_tables`.*
### K242
**Figures pandoc does not form: `center` inside a figure, boxed text, image-less figures, `\captionof{figure}` minipages.**
*LOCKED: `test_stacked_captions`.*
### K243
**A group colour declaration becomes `\textcolor`, outside formulas and listings only.**
*LOCKED: `test_stacked_captions`.*
### K244
**Equation numbers come from one walk: `numbering.equation_units`.**
*LOCKED: `test_equation_units`.*
### K245
**Formula rewrites for texmath (`latex_cleanup._plain_tex_math`, `_unbox_math`, `_mixed_boxes`).**
*LOCKED: `test_plain_tex_math`.*
### K246
**Heading gloss and PDF matching.**
*LOCKED: `test_heading_math`.*
### K247
**Probe reading fixes this cycle.**
*LOCKED: `test_source_probe_reading`.*
### K248
**Footnotes print under the paragraph that cites them.**
*Status: measured 2026-10-10, PaLM book.pdf p5.*

## Environment notes

Original machine (Korean Windows), not the pipeline; re-check on a new host.
Full text in `KNOWLEDGE-reference.md`.

- Korean faces embedding cleanly (static, 0 Type3): HCR Batang, NanumBarunGothic,
  Hancom Gothic, NanumGothic, Malgun Gothic; Batang/Gulim have no bold.
  Variable and failing: Noto Serif KR, Noto Sans KR (K2).
- Japanese: no Mincho there, only Gothic, so `ja` set in sans, checks green;
  `doctor.py` reports it. Source Han Serif JP rejected (CFF → Type3).
- Chinese: FangSong absent, SimSun present and named.
- Latin: Noto Serif/Sans, Cambria Math (only stock-Windows MATH face).
  Monospace: Consolas present, Fira Code/Monaco not; DotumChe for Hangul code.
  Font stacks resolve per character.
- pandoc/Calibre not on PATH; scripts find them, hand-typed commands need them
  exported. python 3.12, Chrome 149, PyMuPDF/python-docx/lxml/Markdown/pypandoc
  present; beautifulsoup4 NOT (`add_toc` regex path). `calibre_html_publish`
  is the Calibre HTML→DOCX/EPUB/PDF publisher.
- Git Bash python 0.08s/invocation (2026-10-10; earlier ~270s no longer holds).

## Run book: a new paper start to finish

Full commands in `KNOWLEDGE-reference.md`.

1. Ingest `--allow-network` (only path keeping equations/figures/captions).
2. Glossary from ~5 chunks; `count-frequencies`, `run_state.py plan` (K50).
3. Dry-run untranslated (K34). 4. Translate per chunk, foreground batches
   (K228); bibliography verbatim; no shell heredocs (K3).
5. Record per batch; `merge_meta.py prepare-merge` → decisions file → `apply-merge`.
6. Build (`--print-profile` needs `--force-html`/`--build-only`); verify unit
   tests + layout/format/source/consistency/table probes + `verify_tables.py`.
7. Copy outputs out (rebuilds do not refresh copies). Repairs: patch source
   and translation, re-hash, record, confirm empty plan (K50).

## Maintenance protocol

**Trigger.** SKILL.md Step 9: add an entry for anything diagnosed that is not
already here; if nothing new, do nothing. Under a plugin install, write
`<temp_dir>/findings.md` instead and name it in the report (K235).

**Belongs:** surprising external-tool behaviour with its measurement,
judgement calls with numbers, environment facts. **Does not:** what a test
enforces (write the test) or restatements of the code.

**Entry format:** `### K<next number>`, one-sentence bold claim, then
`*LOCKED: <test>.*` / `*GUARDED: <what catches it>.*` /
`*Status: measured <date>, <tool version>.*` Full mechanism/measurement go in
the detail file for its range; add the entry to one symptom-index row.

**Rules:** numbers never reused (say what superseded it); LOCKED entries stay
compressed to claim plus test; wrong findings are struck through in the detail
file, not deleted; re-verify `measured` entries after major tool bumps.

## Detail Files

Full entry text (mechanism, measurement, status); open with `muse.read` when
a compressed entry is not enough to act on:

- `KNOWLEDGE-entries-k001-k031.md` — K1–K31
- `KNOWLEDGE-entries-k032-k062.md` — K32–K62
- `KNOWLEDGE-entries-k063-k093.md` — K63–K93
- `KNOWLEDGE-entries-k094-k124.md` — K94–K124
- `KNOWLEDGE-entries-k125-k155.md` — K125–K155
- `KNOWLEDGE-entries-k156-k186.md` — K156–K186
- `KNOWLEDGE-entries-k187-k217.md` — K187–K217
- `KNOWLEDGE-entries-k218-k248.md` — K218–K248
- `KNOWLEDGE-reference.md` — symptom-by-symptom index, environment notes and
  run book in full; open with `muse.read` to locate a symptom or for the
  full run-book commands.
