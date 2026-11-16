/*
 * COMPACT ENGLISH DEMONSTRATION — MAIN TEXT
 * Compile demo/main.typ, not this file.
 * Each example illustrates the feature it discusses.
 */
#import "project.typ": *

// Reusable native-Typst diagram element.
#let workflow-step(label, detail) = rect(
  width: 2.65cm,
  height: 1.65cm,
  radius: 3pt,
  fill: luma(244),
  stroke: 0.55pt,
  inset: 5pt,
)[
  #align(center)[
    *#label*
    #linebreak()
    #text(size: 8pt)[#detail]
  ]
]


// 1. INTRODUCTION
= Introduction <demo-intro>

Academic documents should make claims traceable and supporting material easy
to find. Bibliographic records, citations, figures, tables, and cross-references
all contribute to that aim. #narrative-cite(<demo-peng2011>) discusses
reproducibility in computational science; #narrative-cite(<demo-sandve2013>)
outline transparent research workflows. This paper applies those ideas to
document preparation as an analogy, not as an empirical finding.

The paper demonstrates its own subject: @demo-sources covers sources
and citations, while @demo-visuals addresses visual presentation.


// 2. USING AND CITING SOURCES
= Using and Citing Sources

== Sources and Citations <demo-sources>

Source types require different metadata. For example,
#narrative-cite(<demo-knuth1984>) is a journal article,
#narrative-cite(<demo-norman2013>) is a book, and
#narrative-cite(<demo-xie2014>) is an edited-book chapter.
The older articles by #narrative-cite(<demo-shannon1948>) and
#narrative-cite(<demo-turing1950>) likewise retain identifiable journal
details. A #abbr("doi") can provide a persistent identifier.
@demo-tab-sources summarizes the key fields; @demo-appendix-a gives examples.

#insert-table(
  table(
    columns: (4.0cm, 8.9cm),
    inset: 5pt,
    stroke: 0.45pt,
    [*Source category*], [*Typical identifying metadata*],
    [Journal article], [Authors, year, journal, volume, issue, pages, DOI],
    [Book], [Authors, year, title, edition, publisher],
    [Edited-book chapter], [Chapter authors, editors, book title, pages],
    [Web documentation], [Responsible body, page title, date if known, URL],
  ),
  [Metadata by source type],
  note: [Required metadata varies by source type.],
  source: [Author's synthesis of the example records.],
  label: <demo-tab-sources>,
)

The citation key connects the source record with its in-text citation and
reference-list entry, as illustrated in @demo-fig-citation-link.

#insert-figure(
  stack(
    dir: ltr,
    spacing: 8pt,
    workflow-step([Citation], [(Knuth, 1984)]),
    [←],
    workflow-step([Source], [demo-knuth1984]),
    [→],
    workflow-step([Reference], [Knuth, D. E. (1984)]),
  ),
  title: [From source record to citation and reference],
  source: [Author's own conceptual illustration.],
  label: <demo-fig-citation-link>,
)

Structured data can be reused in different contexts;
#narrative-cite(<demo-wickham2014>) discusses a related principle in data
organization. In a *narrative citation*, the author is part of the sentence;
a *parenthetical citation* places the reference in parentheses. A page locator
specifies the cited passage, as in
#narrative-cite(<demo-knuth1984>, page: 98) or
#narrative-cite(<demo-knuth1984>, page: "98–100"). Multiple works can appear
in one citation: #multicite("demo-peng2011", "demo-sandve2013").

Short direct quotations remain in the paragraph. The template guide states:
“Only the consulted secondary source is registered in the bibliography.”
#cite(<demo-userguide2026>, supplement: locator("section", "Secondary citations"))

Longer verbatim passages are set apart. The same guide specifies which
citation helpers are tied to a particular engine:

#block-quote[
  The template’s `narrative-cite()`, `secondary-cite()`, and
  `cite-same-author()` helpers require Citrus + CSL-JSON. The Citrus
  utilities `multicite()`, `nocite()`, and `locator()` should also be used
  in Citrus mode, not as substitutes for native-engine features. The
  default starter `references.json` contains `turing1950`, `norman2013`,
  and `typst-docs`.

  The starter `content.typ` already imports `project.typ` once at the
  top; the examples below are body snippets and do not repeat that import.
  #cite(<demo-userguide2026>, supplement: locator("section", "Advanced citation helpers: requirements"))
]

The distinction is practical: not every citation helper is available with
every bibliography engine. The quoted wording must also be checked against
the original source.

== Footnotes and Abbreviations <demo-footnotes>

Footnotes provide context without interrupting the argument.#footnote[
  They can clarify terminology or add qualifications. The evidence for a
  claim should still be attributed through the document's citation system.
]
They can also distinguish related concepts.#footnote[
  A bibliographic record stores information about a publication; an in-text
  citation points readers to that record. Keeping the two separate allows
  the same source to be cited consistently across document formats.
]

Abbreviations should be expanded on first use. #abbr("csl") defines citation
formatting rules; subsequent mentions of #abbr("csl") use the short form.
The #abbr("fair") principles address the accessibility and reuse of research
data and metadata @demo-wilkinson2016.


// 3. PRESENTING STRUCTURED INFORMATION
= Presenting Structured Information

== Figures and Tables <demo-visuals>

A process diagram shows how information moves between stages.
@demo-fig-workflow outlines the path from reference management to a reviewed
PDF. Tracking inputs and outputs is also central to provenance
@demo-w3c2013.

#insert-figure(
  stack(
    dir: ltr,
    spacing: 6pt,
    workflow-step([Collect], [Zotero or another reference tool]),
    [→],
    workflow-step([Export], [Bibliography records]),
    [→],
    workflow-step([Write], [Typst text and citation keys]),
    [→],
    workflow-step([Review], [Rendered PDF and references]),
  ),
  title: [Reference management workflow],
  note: [Note: Schematic workflow; export depends on the bibliography format.],
  source: [Author's own conceptual illustration.],
  label: <demo-fig-workflow>,
)

Tables compare alternatives against common criteria. @demo-tab-engines
summarizes the four bibliography-format and citation-engine combinations.
Native Typst and Citrus differ in their citation features @demo-typstdocs.
Related approaches to reproducible documents are described by
#narrative-cite(<demo-xie2018>) and #narrative-cite(<demo-kluyver2016>).

#insert-table(
  table(
    columns: (2.35cm, 2.5cm, 4.85cm),
    inset: 5pt,
    [*Bibliography data*], [*Citation engine*], [*Scope*],
    [CSL-JSON], [Citrus], [Extended citation helpers],
    [BibLaTeX], [Citrus], [Supported standard citations],
    [Hayagriva YAML], [Native Typst], [Native citation workflow],
    [BibLaTeX], [Native Typst], [Native citation workflow],
  ),
  [Bibliography formats and citation engines],
  border-style: "horizontal",
  source: [Template user guide, section "Citations and bibliography"; configuration support must be verified against the installed template version.],
  label: <demo-tab-engines>,
)

== Cross-References, Lists, and Appendices <demo-navigation>

Automatic references stay accurate when objects move: @demo-tab-sources
identifies the source-type table, @demo-fig-workflow identifies the workflow,
and @demo-sources links back to the discussion of citations. Figure
and table lists are generated from their captions.

Appendices hold supporting details. @demo-appendix-a1 compares three reference
data formats, while @demo-appendix-b shows alternative table and figure
layouts. Clear navigation also supports usability @demo-norman2013.


// 4. CONCLUSION
= Conclusion

Academic documents are easier to trace when sources, citations, visuals,
and cross-references are consistent. Automation supports that consistency,
but verifying the evidence and the final document remains the author's task.
