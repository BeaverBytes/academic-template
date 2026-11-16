/*
 * COMPACT ENGLISH DEMONSTRATION — APPENDICES
 * Two main appendices (A, B), with one subsection (A1).
 */
#import "project.typ": (
  insert-appendix,
  insert-appendix-section,
  insert-figure,
  insert-table,
)

#insert-appendix(
  [Reference Data Examples],
  label: <demo-appendix-a>,
)[
  Citation keys identify publications across formats. The journal articles
  #cite(<demo-shannon1948>) and #cite(<demo-turing1950>) illustrate records
  with volume, issue, and page information. Appendix A1 uses
  #cite(<demo-knuth1984>) to compare three formats.

  #insert-appendix-section(
    [One Source in Three Bibliography Formats],
    label: <demo-appendix-a1>,
  )[
    These abbreviated excerpts represent the same publication and share
    the key `demo-knuth1984`.

    *CSL-JSON (`references.json`)*
    ```json
    {"id":"demo-knuth1984", "type":"article-journal",
     "title":"Literate programming",
     "author":[{"family":"Knuth","given":"Donald E."}],
     "issued":{"date-parts":[[1984]]}}
    ```

    *Hayagriva (`references.yaml`)*
    ```yaml
    demo-knuth1984:
      type: article
      title: Literate programming
      author: Knuth, Donald E.
      date: '1984'
    ```

    *BibLaTeX (`references.bib`)*
    ```bib
    @article{demo-knuth1984,
      author = {Knuth, Donald E.},
      title = {Literate programming},
      date = {1984},
    }
    ```

    The complete records also include journal, pagination, and DOI details.
  ]
]

#insert-appendix(
  [Supplementary Layout Examples],
  label: <demo-appendix-b>,
)[
  Tables can use different border styles and widths. @demo-app-tab-layout
  uses a full grid, unlike the open table in @demo-tab-engines.

  #insert-table(
    table(
      columns: (2.8cm, 5.8cm),
      inset: 5pt,
      stroke: 0.45pt,
      [*Element*], [*Function*],
      [Title], [Identifies the object in lists and cross-references],
      [Note], [Explains interpretation or limitations],
      [Source], [Attributes material or indicates own work],
    ),
    [Elements of a scientific table],
    border-style: "all",
    note: [Narrow table illustrating caption and note alignment.],
    label: <demo-app-tab-layout>,
  )

  @demo-app-fig-layout shows the same width-dependent alignment for a figure.

  #insert-figure(
    stack(
      dir: ltr,
      spacing: 6pt,
      rect(width: 2.65cm, height: 1.25cm, radius: 3pt, fill: luma(244), stroke: 0.5pt)[
        #align(center)[Content]
      ],
      [→],
      rect(width: 2.65cm, height: 1.25cm, radius: 3pt, fill: luma(244), stroke: 0.5pt)[
        #align(center)[Reference]
      ],
    ),
    title: [Content and reference],
    note: [Simplified example of a document reference.],
    label: <demo-app-fig-layout>,
  )
]
