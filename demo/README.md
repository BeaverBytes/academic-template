# Compact Typst demonstration (English)

The demo is an **independent sample academic paper**, using the installed
`@local/academic-template:1.0.0` package via `project.typ`.
It contains **four chapters**, two subsections in Chapter 2, two in Chapter 3,
**two main appendices and one appendix subsection (A1)**. The text explains
citations, footnotes, abbreviations, diagrams, tables, and cross-references
while demonstrating those functions.

## Files

- `main.typ`: assembles the document.
- `project.typ`: binds the demo project to the installed template package.
- `config.typ`: English document configuration and selected bibliography engine.
- `content.typ`: four chapters, two tables, two figures (citation link and workflow), two direct quotations (short and long), two footnotes, abbreviations and references.
- `appendices.typ`: Appendices A, A1 and B, with a full-grid table and a narrow figure.
- `abbreviations.typ`: DOI, CSL and FAIR definitions.
- `references.json`, `references.yaml`, `references.bib`: matching **14-record** datasets.

Only bibliography entries that are cited are normally rendered; the presence
of 14 records does not, by itself, guarantee 14 visible references.

## Build

Install the shared template from the repository root (once and whenever the
core changes), then compile the **assembled document**:

```sh
./install.sh
typst compile demo/main.typ
```

Do not compile `content.typ` directly. The advanced narrative citations and
`multicite()` require **Citrus with CSL-JSON**, which is selected in `config.typ`.
The three alternate input data formats are supplied for comparison but are
**not** automatically interchangeable with this content file's advanced helpers.
Switching citation engines requires adapting the affected citation calls.

## Content provenance and limits

- The short and long direct quotations come from the English User Guide
  for package version 1.0.0 (`docs/user-guide.typ`). The guide is cited
  as primary technical documentation, not as independent evidence of
  the template's quality.
- The workflow figure is an author-created *conceptual* diagram. Zotero is
  one possible reference manager; it does not imply an automatic integration.
- The engine/format comparison summarizes supported configurations, not a
  claim that all advanced citation functions are equivalent in every mode.
- No experimental findings or unperformed validation results are claimed.
- Verify all source metadata, quotation presentation and IU requirements
  against the current installed core and the resulting PDF.

## Acceptance checks

1. Front matter and generated lists use English labels.
2. The main text has two tables (different border styles) and two diagrams.
3. The short direct quote is inline; the longer quotation is a distinct block.
4. Two footnotes are rendered, including a multiline example.
5. Main text links resolve to the figure, tables, sections, Appendix A1 and B.
6. The appendix list contains **A, A1, B**; appendix objects are shown according
   to the configured numbering mode.
7. The bibliography contains the expected cited source records.
8. Check wrapping of long captions, notes and source lines against object width.
