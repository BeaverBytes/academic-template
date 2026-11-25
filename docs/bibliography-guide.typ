/*
 * ==================================================================
 * ACADEMIC TEMPLATE - BIBLIOGRAPHY GUIDE (EN)
 * ==================================================================
 * Based on the German bibliography guide for this template.
 * Technical identifiers are kept intact. Explanations and sample
 * metadata are written in English.
 *
 * Save as docs/bibliography-guide.typ in the repository.
 * Compile from repository root:
 *   typst compile docs/bibliography-guide.typ
 * ==================================================================
 */

#import "../template/lib.typ": make-document

#let guide-config = (
  language: "en",
  formatting: (
    paper: "a4", margin: 2cm,
    font: "Arial",
    font-size: 10pt, line-spacing: 1.28, paragraph-spacing: 6pt,
    justify: true, hyphenate: true,
    heading-sizes: (16pt, 13pt, 11pt), heading-numbering: "1.1",
    footnote-size: 9pt,
    page-numbering: (
      front-matter: "I", main-matter: "1", main-start: 1,
      position: center + bottom, show-on-title-page: false,
    ),
    appendices-numbering: (
      numbering: "A1", figures: "continuous", tables: "continuous",
    ),
  ),
  title-page: (
    university: "Academic Template",
    faculty: none,
    degree-program: none,
    document-type: "Documentation",
    course: none,
    course-number: none,
    semester: none,
    title: "Bibliography Guide",
    subtitle: [
      CSL-JSON · BibLaTeX · Hayagriva
      #linebreak()
      English | Version 1.0.0
    ],
    author: "BeaverBytes",
    student-id: none,
    supervisor: none,
    location: none,
    logo: none,
  ),
  table-of-contents: (enabled: true, depth: 2),
  list-of-figures: (enabled: false),
  list-of-tables: (enabled: true),
  abbreviation-list: (enabled: false),
  list-of-appendices: (enabled: false),
  source-notes: (show-own-work: false),
  bibliography: (
    enabled: false, engine: "citrus",
    file: "references.json", style: "iu",
  ),
)

#let guide = make-document(
  config: guide-config,
  abbreviations: (:),
  bibliography-source: path("references.json"),
  bibliography-style: guide-config.bibliography.style,
)

#let accent = rgb("#1F6773")
#let doc-link(dest, body) = link(dest)[
  #text(fill: accent)[#underline(body)]
]
#let note(body) = block(
  fill: rgb("#F2F7F8"),
  inset: 10pt, radius: 4pt, above: 7pt, below: 9pt,
  breakable: true,
)[#body]
#let note-label(body) = block(
  above: 7pt,
  below: 3pt,
  sticky: true,
)[
  #text(size: 8pt, weight: "bold", fill: accent)[#body]
]
#let code-intro(body) = block(
  sticky: true,
)[#body]

#show: guide.setup-document
#(guide.render-front-matter)()
#(guide.start-main-matter)()

#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#F2F5F8"),
  inset: 9pt, radius: 3pt,
  above: 5pt, below: 9pt, breakable: false,
)[#it]

#note[
  This guide documents the independent Typst package
  `iu-academic-template`. It is not an official publication of
  IU International University of Applied Sciences. Always follow
  the citation, formatting and assessment requirements that apply
  to your academic work.

  Except for the clearly identified Turing article, all examples
  in this guide are #strong[fictitious]. Names, titles, publishers
  and `example.org` addresses are for illustration only. Do not
  cite them as genuine sources or invent missing bibliographic details.
]

= Getting started: Managing your references
<getting-started>

The template keeps your paper separate from its reference data.
You write the paper in `content.typ`, configure the bibliography in
`config.typ` and keep your sources in a separate file, such as
`references.json`. The template generates the bibliography using
your chosen citation style.

For most projects, #strong[CSL-JSON with Citrus] is the simplest
starting point and the default in the starter project. This guide
also covers #strong[BibLaTeX] and #strong[Hayagriva YAML]. Use it
as a reference whenever you need to look up a particular source type.

#note[
  #strong[Which sources are suitable?]

Being able to add a source to Zotero or a bibliography file
does not make it suitable for academic work. Consider its relevance
to your research question, reliability, traceability and any
applicable assessment requirements.

Non-academic material may be valuable as an object of study,
but it does not automatically replace scholarly literature.

  A correctly formatted reference is not, by itself, evidence
  that a source is academically appropriate.
]

== Add your first source in five steps
<first-reference>
+ Open `references.json` in your project folder.
+ Identify the type of source: book, journal article, webpage, etc.
+ Add an entry with a unique `id`, the appropriate `type` and
  bibliographic details you can verify.
+ Use that same key in `content.typ`, for example
  `#cite(<turing1950>)` or `@turing1950`.
+ Save your files, compile `main.typ` and check both the in-text
  citation and the bibliography entry.

#pagebreak(weak: true)
== Citation engine, file format and style are different settings
<engines-formats>

The `engine` setting selects the system that processes your
reference data (`"citrus"` or `"native"`). The `file` setting
points to the bibliography file and determines its format
(`.json`, `.bib` or `.yaml`). The `style` setting controls how
citations and bibliography entries appear (`"iu"` or `"apa"`).
Table 1 shows the supported combinations.

#(guide.insert-table)(
  table(
    columns: (22%, 22%, 25%, 31%), inset: 5pt,
    [*Engine*], [*File*], [*Style*], [*Notes*],
    [`"citrus"`], [`.json`], [`"iu"` / `"apa"`],
    [Default; advanced citation helpers available],
    [`"citrus"`], [`.bib`], [`"iu"` / `"apa"`],
    [Supported, but some specialized helpers unavailable],
    [`"native"`], [`.yaml` / `.yml`], [`"iu"` / `"apa"`],
    [Typst native bibliography processing],
    [`"native"`], [`.bib`], [`"iu"` / `"apa"`],
    [Typst native bibliography processing],
  ),
  [Supported engine, file and style combinations],
)

The `"iu"` setting uses the IU-oriented CSL style bundled with
the template; `"apa"` selects the corresponding APA style.
#strong[Choosing a style does not remove the need to check the
requirements for your assignment.] Less common source types may
also be rendered differently by the two engines.

== Default bibliography settings
<standard-config>

The starter project uses this configuration in `config.typ`:

```typst
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.json",
  style: "iu",
),
```

The `file` value must match your actual bibliography file.
The examples below show other supported setups. To use one, replace
the existing `bibliography` configuration in `config.typ` rather
than adding another one.

```typst
// BibLaTeX with Citrus
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.bib",
  style: "iu",
),

// Hayagriva with native Typst bibliography processing
bibliography: (
  enabled: true,
  engine: "native",
  file: "references.yaml",
  style: "iu",
),
```

#note[
  #strong[Important:] `.json`, `.bib` and `.yaml` use different
  data formats. The starter files are not synchronized. Choose
  one bibliography file as your main source of reference data.
]
== Manage references with Zotero
<zotero>

You do not have to enter every source into `references.json`
by hand. #doc-link("https://www.zotero.org/")[Zotero] lets you
collect sources, manage their metadata and export them to a
#strong[CSL-JSON file]. The template can use that file directly
with its default #strong[Citrus + CSL-JSON] setup.

There are two ways to export: #strong[manually, using Zotero
alone], or #strong[automatically, with Better BibTeX]. Zotero
manages the reference records; the template produces citations
and the bibliography in your chosen style.

=== Prepare your references in Zotero

+ Install Zotero from its official website. The optional Zotero
  Connector browser extension makes it easier to import records
  from library catalogs and scholarly databases.
+ Create a separate #strong[collection] for your project, such as
  "Psychology research paper".
+ Add sources using a DOI, an ISBN or the Zotero Connector, or enter
  their details manually.
+ Review every record. Check the #strong[item type, authors, title,
  publication date, publisher or journal, volume, issue, page range
  and DOI]. Correct incomplete or inaccurate metadata in Zotero.

#note[
  #strong[Important:] Imported metadata is not always complete
  or accurate. Verify the details against the source itself.
  Never invent missing publication information.
]

=== Option 1: Export CSL-JSON without an extension

Zotero's built-in export is sufficient if you only need to
update your bibliography occasionally:

+ Right-click your project collection in Zotero and select
  #emph[Export Collection …] (or the equivalent in your interface language).
+ Select #strong[CSL JSON] as the export format.
+ Save the file as `references.json` #strong[in the root of your
  Typst project], alongside `config.typ` and `main.typ`.
+ Make sure `config.typ` points to the correct file and engine.
+ Open the exported `references.json` and check the `id` of a record.
  Use that exact key when citing the source in `content.typ`.

The corresponding configuration in `config.typ` is:

```typst
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.json",
  style: "iu",
),
```

A manual export is a #strong[snapshot]. If you add, remove or
correct references in Zotero, export the file again.

#note[
  #strong[Before your first export:] The starter project already
  includes a sample `references.json`. Back it up if you want to
  keep those examples. If you replace it with a Zotero export,
  update the example citations in `content.typ`: every citation
  key must exist in the currently selected bibliography file.
]

#pagebreak(weak: true)
=== Option 2: Keep CSL-JSON updated with Better BibTeX

For larger projects, the free Zotero extension
#doc-link("https://retorque.re/zotero-better-bibtex/")[Better BibTeX]
is useful. It can regenerate your CSL-JSON file when records change
and helps maintain unique, relatively stable citation keys.

+ Download the extension compatible with your Zotero version
  from the #doc-link("https://retorque.re/zotero-better-bibtex/installation/")[official
  installation instructions]. The downloaded file has an `.xpi` extension.
+ In Zotero, open #emph[Tools > Plugins] and install the `.xpi`
  using the option to install a plugin from a file.
+ Right-click your project collection and choose
  #emph[Export Collection …].
+ Select #strong[Better CSL JSON], not #emph[Better BibTeX] or
  #emph[Better CSL YAML].
+ Enable #strong[Keep updated].
+ Save the export as `references.json` in your project folder.
  Back up the existing file first if necessary.

When you change or add a record in the exported collection,
Better BibTeX updates the file #strong[while Zotero is running].
There may be a short delay. Your local Typst project picks up the
changes on the next compile. With `typst watch main.typ`, Typst
rebuilds the PDF when a watched file changes.

#note[
  #strong[Keep Zotero as your source of truth.] Avoid editing an
  automatically exported `references.json` by hand. The next export
  may overwrite those changes. Make corrections in Zotero, then
  inspect the updated file.
]

=== Citation keys: Which identifier goes in your text?

Every CSL-JSON record has an `id`. This #strong[simplified,
fictitious example] shows how the field is used:

```json
[
  {
    "id": "samplebook2024",
    "type": "book",
    "title": "Foundations of Academic Writing",
    "author": [
      { "family": "Bennett", "given": "Mara" }
    ],
    "issued": { "date-parts": [[2024]] },
    "publisher": "Example Press"
  }
]
```

If the #strong[actual exported file] contains
`"id": "samplebook2024"`, you can cite it in `content.typ` like this:

```typst
// The citation key must match the id field.
#cite(<samplebook2024>)
```

The key inside `<...>` must match the exported `id`
#strong[exactly], including capitalization. Always check your
own file rather than assuming Zotero will generate a particular
key such as `surname2024`.

Better BibTeX can generate and manage citation keys
systematically. Zotero 8 also introduced a dedicated citation-key
field. For this template, what matters is the `id` written to the
exported `references.json`. If it changes, update all citations
using that key in `content.typ`.

#pagebreak(weak: true)
=== Checks to make after exporting

+ #strong[File:] Is `references.json` in the correct folder?
  Does `config.typ` reference that exact filename?
+ #strong[Citation keys:] Does every cited `id` exist in the file?
  Are all keys unique?
+ #strong[Metadata:] Are source types, contributor roles, dates,
  titles, DOIs, URLs and other relevant details correct?
+ #strong[Output:] Compile `main.typ` and check the citations and
  bibliography. Valid JSON does not guarantee accurate metadata.

An #emph[Unknown citation key] error usually means the key
is missing from the active bibliography file or is spelled
differently. If automatic export stops working, check that Zotero
is running, the correct collection is selected and the automatic
export is still enabled in Better BibTeX.

=== Working in the Typst web app

You can use Zotero even if you write your paper in the
browser. Export the collection on your computer and upload
`references.json` to the corresponding Typst project.

#strong[Important:] #emph[Keep updated] refreshes the
#strong[local file only]. It does not automatically sync a copy
stored in the Typst web app. After changing your Zotero library,
upload the new file again or set up a separate sync workflow.

=== Further reading

- #doc-link("https://www.zotero.org/support/kb/exporting")[Zotero:
  Exporting reference data]
- #doc-link("https://www.zotero.org/support/dev/data_formats")[Zotero:
  Supported data formats]
- #doc-link("https://retorque.re/zotero-better-bibtex/installation/")[Better
  BibTeX: Installation]
- #doc-link("https://retorque.re/zotero-better-bibtex/installation/bundled-translators/")[Better
  BibTeX: Export formats]

#pagebreak()

= Field names, data structures and syntax
<basic-fields>

== CSL-JSON: What goes into `references.json`?
<csl-json>

A CSL-JSON bibliography is a JSON array (`[...]`) containing
one object (`{...}`) for each source. Here is a complete minimal example:

```json
[
  {
    "id": "samplebook2024",
    "type": "book",
    "title": "Foundations of Academic Writing",
    "author": [
      { "family": "Bennett", "given": "Mara" }
    ],
    "issued": { "date-parts": [[2024]] },
    "publisher": "Example Press"
  }
]
```

Separate additional objects with commas #strong[inside the
same outer array]. Do not add a comma after the final object.
JSON does not support `//` comments.

== Common CSL-JSON fields
<field-vocabulary>

These fields occur in many source types. The table gives
#strong[practical guidance for recording references], not a list
of every formally required property in the CSL-JSON schema.

#(guide.insert-table)(
  table(
    columns: (24%, 76%), inset: 5pt,
    [*Field*], [*Explanation*],
    [`id`], [Unique citation key for the record],
    [`type`], [Source type, e.g. `book`, `article-journal`, `webpage`],
    [`title`], [Title of the cited work],
    [`author`], [Individual or institutional author(s)],
    [`editor`], [Editors, when the publication has them],
    [`issued`], [Publication date using `date-parts`],
    [`container-title`], [Containing work: journal, edited book, etc.],
    [`publisher`], [Publisher or issuing organization],
    [`volume` / `issue`], [Journal volume and issue number],
    [`page`], [Page range of the complete article or chapter],
    [`edition`], [Edition of a book],
    [`DOI`], [DOI identifier without its URL prefix],
    [`URL`], [Source URL],
    [`accessed`], [Access date in CSL date format, if needed],
    [`number`], [Report, standard or similar number],
    [`genre`], [Specific publication type, e.g. dissertation],
    [`version`], [Software or dataset version],
  ),
  [Common CSL-JSON fields],
)

== Recording names correctly
<names>

```json
"author": [
  { "family": "Miller", "given": "Anna" },
  { "family": "Jones", "given": "Ben" }
]
```

- `family` is the family name; `given` contains given names
  or initials.
- Preserve the contributor order shown in the source.
- Record an institution as a single name using `literal`:

```json
"author": [
  { "literal": "Sample Institute for Education" }
]
```

- Do not treat `author` and `editor` as interchangeable.
- Do not include academic titles such as "Dr." in name fields.
- If no author is identified, #strong[do not invent one]. Follow
  the applicable citation rules for works without a named author.

== Dates
<dates>

```json
"issued": { "date-parts": [[2025]] }
"issued": { "date-parts": [[2025, 6]] }
"issued": { "date-parts": [[2025, 6, 12]] }
"accessed": { "date-parts": [[2026, 11, 10]] }
```

The four lines above are #emph[alternative examples], not fields to
copy together into one record. `issued` holds the publication
date, while `accessed` records when you retrieved a source.
Never guess a missing month, day or year.

== DOIs, URLs, page ranges and editions
<locators-and-identifiers>

- The CSL-JSON field `DOI` contains the DOI identifier without
  its URL prefix, for example `10.1234/...` (a fictional pattern).
- `URL` contains an actual, reachable web address.
- `page` records the #strong[page range of a complete article or
  book chapter]. Put the #strong[page you are citing] in the in-text
  citation, for example `#cite(<turing1950>, supplement: [p. 435])`.
- In a `.bib` file, page ranges normally use `--`, as in
  `pages = {24--38}`.
- `edition` records the edition. Many citation styles omit the
  first edition from the rendered reference. Follow the applicable rules.
- Record available DOI and URL metadata accurately. The selected
  citation style and the applicable rules determine which details
  appear in the bibliography and when a URL is needed.

== Field equivalents across formats
<field-crosswalk>

#(guide.insert-table)(
  table(
    columns: (16%, 25%, 25%, 28%), inset: 5pt,
    [*Detail*], [*CSL-JSON*], [*BibLaTeX*], [*Hayagriva*],
    [Citation key], [`id`], [Key in `@book{...}`], [Top-level YAML key],
    [Source type], [`type`], [`@book`, `@article`, etc.], [`type`],
    [Title], [`title`], [`title`], [`title`],
    [Author], [`author`], [`author`], [`author`],
    [Editor], [`editor`], [`editor`], [`editor`],
    [Date], [`issued`], [`date`], [`date`],
    [Journal], [`container-title`], [`journaltitle`], [`parent.title`],
    [Edited book], [`container-title`], [`booktitle`], [`parent.title`],
    [Pages], [`page`], [`pages`], [`page-range`],
    [Issue], [`issue`], [`number`], [`parent.issue`],
    [Volume], [`volume`], [`volume`], [`parent.volume`],
    [DOI], [`DOI`], [`doi`], [`serial-number.doi`],
    [URL], [`URL`], [`url`], [`url`],
    [Publisher], [`publisher`], [`publisher`], [`publisher`],
  ),
  [Common field equivalents],
)

#note[
  This table is a guide, #strong[not a complete one-to-one
  conversion map]. The formats use different data models,
  especially for contributor roles, datasets, legal sources and
  audiovisual material. Always check the rendered reference.
]

== BibLaTeX: Basic syntax
<biblatex>

A `.bib` file contains entries identified by a source type
and a unique citation key. For example, `@book` declares a book
and `samplebook2024` is its citation key. Separate multiple
contributors in `author` with `and`. Use `Family, Given` to make
the name components unambiguous.

```bib
@book{samplebook2024,
  author    = {Bennett, Mara and Davis, Paul},
  title     = {Foundations of Academic Writing},
  date      = {2024},
  publisher = {Example Press},
}
```

BibLaTeX often uses `date = {YYYY-MM-DD}`. For a standard book,
the year is usually enough. For journal articles, use `journaltitle`
for the journal name and `number` for the issue. Enclose an
institutional author in an extra pair of braces, for example
`author = {{Sample Institute}}`.

== Hayagriva: Basic syntax
<hayagriva>

#code-intro[
Hayagriva is a YAML-based bibliography format. Each entry begins
with a unique key followed by indented fields.
]

```yaml
samplebook2024:
  type: book
  title: Foundations of Academic Writing
  author: Bennett, Mara
  date: 2024
  publisher: Example Press
```

For articles and chapters, `parent` describes the containing
publication, such as a journal or an edited book. In the example
below, `parent` holds the journal details, while `page-range`
gives the article's page range:

```yaml
samplearticle2024:
  type: article
  title: A Sample Research Article
  author: Bennett, Mara
  date: 2024
  page-range: 17-29
  parent:
    type: periodical
    title: Journal of Example Studies
    volume: 8
    issue: 2
```

#strong[Indentation matters in YAML.] Use spaces rather than
tabs. Quote values containing colons or other special characters
when necessary.

#pagebreak()
= Source types: Examples and field-by-field guidance
<source-types>

The following sections are designed for quick reference.
Each source type comes with a short explanation, a complete
single-entry CSL-JSON example, a field guide and, where useful,
matching BibLaTeX and Hayagriva examples.

#strong[When copying examples:] Each CSL-JSON example below
is a complete bibliography file containing one entry. If your
`references.json` already has other entries, copy only the object
between `{` and `}` into the existing outer array and add a comma
where needed. Each BibLaTeX and YAML example likewise represents
one source.

#note[
  #strong[Basic required CSL-JSON fields:]

Every CSL-JSON example includes two core fields, `id` and `type`:

- `id`: A unique key used to cite the source, for example
  `sample-book-2024`.
- `type`: The bibliographic source type, such as `book`, `chapter`
  or `article-journal`.

  These fields have the same purpose across source types, so
  the tables below do not repeat them. Instead, they focus on
  the metadata relevant to each type of source.
]

== Monographs and e-books
<books>

A monograph is a book written as a coherent work by one or
more authors. Classify print books and e-books by the kind of work
they are, not by the file format in which you received them.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-book-2024",
    "type": "book",
    "title": "Foundations of Academic Writing",
    "author": [
      {
        "family": "Bennett",
        "given": "Mara"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024
        ]
      ]
    },
    "edition": "2",
    "publisher": "Example Press"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Author(s)], [Keep author order; use institutions only if responsible],
    [`title`], [Book title], [Include the full title and subtitle],
    [`issued`], [Publication year], [Use the year of the edition consulted],
    [`edition`], [Edition], [Record the edition; display depends on style],
    [`publisher`], [Publisher], [Required for a conventionally published book],
    [`DOI` / `URL`], [Online identifier], [Record available IDs; style controls display],
  ),
  [Fields for monographs and e-books],
)


#note-label[BibLaTeX – matching entry]
```bib
@book{sample-book-2024,
  author    = {Bennett, Mara},
  title     = {Foundations of Academic Writing},
  date      = {2024},
  edition   = {2},
  publisher = {Example Press},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-book-2024:
  type: book
  title: Foundations of Academic Writing
  author: Bennett, Mara
  date: 2024
  edition: 2
  publisher: Example Press
```

#note[
  #strong[What to check:] A PDF with a publisher and ISBN is often
  an e-book. An online guidance document without those features
  may belong to a different source type.
]

== Edited books as a whole
<edited-volumes>

#code-intro[
If you cite an edited book as a whole, the editors are the main
contributors. If you cite a particular chapter, use the source
type for a chapter in an edited book instead.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-edited-book-2023",
    "type": "book",
    "title": "Perspectives on Educational Research",
    "editor": [
      {
        "family": "Morgan",
        "given": "Lena"
      },
      {
        "family": "Davis",
        "given": "Paul"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2023
        ]
      ]
    },
    "publisher": "Example Press"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`editor`], [Editor(s)], [Use when no authors of the whole book are named],
    [`title`], [Edited-book title], [Required],
    [`issued`], [Publication year], [Required where available],
    [`publisher`], [Publisher], [Required for a published book],
    [`DOI` / `URL`], [Online identifier], [Record available details; style-dependent],
  ),
  [Fields for edited books],
)


#note-label[BibLaTeX – matching entry]
```bib
@collection{sample-edited-book-2023,
  editor    = {Morgan, Lena and Davis, Paul},
  title     = {Perspectives on Educational Research},
  date      = {2023},
  publisher = {Example Press},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML – matching entry]
```yaml
sample-edited-book-2023:
  type: book
  title: Perspectives on Educational Research
  editor: ["Morgan, Lena", "Davis, Paul"]
  date: 2023
  publisher: Example Press
```

#note[
  #strong[What to check:] In CSL-JSON, keep `editor` distinct
  from `author`. Do not record an editor as the author unless
  that person actually authored the work.
]
]

== Chapter in an edited book
<chapters>

For a separately authored chapter in an edited book,
record the chapter authors and the book editors in different fields.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-chapter-2022",
    "type": "chapter",
    "title": "Social Relationships in Childhood",
    "author": [
      {
        "family": "Carter",
        "given": "Nora"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2022
        ]
      ]
    },
    "container-title": "Handbook of Educational Practice",
    "editor": [
      {
        "family": "Harris",
        "given": "Timo"
      }
    ],
    "page": "55-78",
    "publisher": "Example Press"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Chapter author(s)], [Do not substitute the book editors],
    [`title`], [Chapter title], [Required],
    [`container-title`], [Edited-book title], [Required],
    [`editor`], [Book editors], [Include when identified],
    [`page`], [Full chapter page range], [Not the specific cited page],
    [`issued`], [Publication year], [Required where available],
    [`publisher`], [Publisher], [Required for a published book],
    [`DOI / URL`], [Online identifier], [Only if the source has one],
  ),
  [Fields for chapters in edited books],
)


#note-label[BibLaTeX – matching entry]
```bib
@incollection{sample-chapter-2022,
  author    = {Carter, Nora},
  title     = {Social Relationships in Childhood},
  booktitle = {Handbook of Educational Practice},
  editor    = {Harris, Timo},
  date      = {2022},
  pages     = {55--78},
  publisher = {Example Press},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-chapter-2022:
  type: chapter
  title: Social Relationships in Childhood
  author: Carter, Nora
  date: 2022
  page-range: 55-78
  parent:
    type: book
    title: Handbook of Educational Practice
    editor: Harris, Timo
    publisher: Example Press
```

#note[
  #strong[What to check:] In Hayagriva, the containing book
  belongs under `parent`; in BibLaTeX, its title goes in `booktitle`.
]

== Scholarly journal article
<journal>

#code-intro[
For scholarly articles, the journal is the containing publication.
The volume, issue and page range identify the published version.

#note[This example uses the real Turing article included in the
starter project. All other bibliographic sample records in this
guide are fictitious.]


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "turing1950",
    "type": "article-journal",
    "title": "Computing machinery and intelligence",
    "author": [
      {
        "family": "Turing",
        "given": "Alan M."
      }
    ],
    "issued": {
      "date-parts": [
        [
          1950
        ]
      ]
    },
    "container-title": "Mind",
    "volume": "59",
    "issue": "236",
    "page": "433-460",
    "DOI": "10.1093/mind/LIX.236.433"
  }
]
```
]

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Article author(s)], [Required],
    [`title`], [Article title], [Required],
    [`container-title`], [Journal title], [Required],
    [`issued`], [Publication year], [Required],
    [`volume`], [Volume], [If available],
    [`issue`], [Issue number], [If available],
    [`page`], [Article page range], [Use pages, not an article number],
    [`DOI`], [Digital Object Identifier], [If available; omit `https://doi.org/`],
    [`URL`], [Web address], [When needed under the citation rules],
  ),
  [Fields for scholarly journal articles],
)


#note-label[BibLaTeX – matching entry]
```bib
@article{turing1950,
  author       = {Turing, Alan M.},
  title        = {Computing machinery and intelligence},
  journaltitle = {Mind},
  date         = {1950},
  volume       = {59},
  number       = {236},
  pages        = {433--460},
  doi          = {10.1093/mind/LIX.236.433},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
turing1950:
  type: article
  title: Computing machinery and intelligence
  author: Turing, Alan M.
  date: 1950
  page-range: 433-460
  serial-number:
    doi: 10.1093/mind/LIX.236.433
  parent:
    type: periodical
    title: Mind
    volume: 59
    issue: 236
```

#note[
  #strong[What to check:]

This is a real source included in the starter project.
Record the page you are citing in the in-text citation,
not in the record's `page` field.

If a journal article has a DOI, record it. For an article
available online without a DOI, the URL may be appropriate,
depending on the applicable citation rules.

  An article number is not a page number. Check how it is
  recorded and rendered, and use the bibliographic details
  of the version you actually consulted.
]

== Newspaper and magazine articles
<newspaper>

#code-intro[
The precise publication date often matters for newspaper and
magazine articles. An article published on a newspaper's website
is not automatically a generic webpage.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-newspaper-2025",
    "type": "article-newspaper",
    "title": "New Perspectives on Learning",
    "author": [
      {
        "family": "Brooks",
        "given": "Mila"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2025,
          6,
          12
        ]
      ]
    },
    "container-title": "Sample Newspaper",
    "URL": "https://example.org/news/learning"
  }
]
```
]
#note-label[CSL-JSON – magazine article variant]
```json
[
  {
    "id": "sample-magazine-2025",
    "type": "article-magazine",
    "title": "Digital Media in Everyday Life",
    "author": [
      {
        "family": "Bennett",
        "given": "Lena"
      }
    ],
    "issued": {
      "date-parts": [[2025, 9]]
    },
    "container-title": "Education Magazine",
    "issue": "9",
    "page": "22-25"
  }
]
```

#note[
  #strong[Newspaper or magazine?]
  Use `article-newspaper` for a newspaper article and
  `article-magazine` for a magazine article.

  `container-title` contains the newspaper or magazine name.
  `issue` is the issue number, and `page` gives the page range.
  Include only details that are actually available.
]


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Article author], [If named; otherwise follow no-author rules],
    [`title`], [Article headline], [Required],
    [`container-title`], [Publication title], [Required],
    [`issued`], [Publication date], [As precise as the source allows],
    [`issue`], [Issue number], [If provided for the magazine],
    [`page`], [Print page range], [Only where available],
    [`URL / DOI`], [Online identifier], [Record when available; prefer a DOI],
  ),
  [Fields for newspaper and magazine articles],
)


#note-label[BibLaTeX – matching entry]
```bib
@article{sample-newspaper-2025,
  author       = {Brooks, Mila},
  title        = {New Perspectives on Learning},
  journaltitle = {Sample Newspaper},
  date         = {2025-06-12},
  url          = {https://example.org/news/learning},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-newspaper-2025:
  type: article
  title: New Perspectives on Learning
  author: Brooks, Mila
  date: 2025-06-12
  url: https://example.org/news/learning
  parent:
    type: periodical
    title: Sample Newspaper
```

#note[
  #strong[What to check:] All `example.org` addresses in this
  guide are placeholders, not links to verified publications.
]

== Institutional webpages
<webpages>

#code-intro[
Use `webpage` for an individual information page that is not
more appropriately treated as a book, article or report. An
institution can itself be the author.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-webpage-2025",
    "type": "webpage",
    "title": "Information on Media Literacy",
    "author": [
      {
        "literal": "Sample Institute for Education"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2025,
          3,
          5
        ]
      ]
    },
    "URL": "https://example.org/media-literacy"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Institutional author], [Record as one `literal` name],
    [`title`], [Page title], [Use the specific page title],
    [`issued`], [Publication or update date], [Only if verifiable; do not guess],
    [`URL`], [Direct URL], [For a publicly accessible page],
    [`accessed`], [Access date], [When required, e.g. for changing pages],
  ),
  [Fields for institutional webpages],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-webpage-2025,
  author = {{Sample Institute for Education}},
  title  = {Information on Media Literacy},
  date   = {2025-03-05},
  url    = {https://example.org/media-literacy},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML – matching entry]
```yaml
sample-webpage-2025:
  type: web
  title: Information on Media Literacy
  author: Sample Institute for Education
  date: 2025-03-05
  url: https://example.org/media-literacy
```

#note[
  #strong[What to check:] Omit `issued` if no date is available.
  The citation style determines how missing dates, such as "n.d.",
  are shown.
]
]

== Blog posts
<blog>

A blog post is an individual publication within a blog.
Its author may be a person or an organization. Record the post's
title, publication date and, when available, the blog name.
The CSL-JSON source type is `post-weblog`.

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-blog-2024",
    "type": "post-weblog",
    "title": "Learning with Digital Tools",
    "author": [
      {
        "family": "Shaw",
        "given": "Klara"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024,
          9,
          18
        ]
      ]
    },
    "container-title": "Education Notes",
    "URL": "https://example.org/blog/tools"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (20%, 25%, 50%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Post author], [If named; otherwise check editorial credit],
    [`title`], [Post title], [Required],
    [`container-title`], [Blog name], [If available],
    [`issued`], [Publication date], [Prefer the full date],
    [`URL`], [Direct post URL], [For publicly accessible posts],
  ),
  [Fields for blog posts],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-blog-2024,
  author       = {Shaw, Klara},
  title        = {Learning with Digital Tools},
  organization = {Education Notes},
  date         = {2024-09-18},
  url          = {https://example.org/blog/tools},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-blog-2024:
  type: article
  title: Learning with Digital Tools
  author: Shaw, Klara
  date: 2024-09-18
  url: https://example.org/blog/tools
  parent:
    type: blog
    title: Education Notes
```

#note[
  #strong[What to check:] `@online` is a practical BibLaTeX
  choice. Whether the blog name appears in the final reference
  depends on the CSL style and how the entry is imported.
]

== Research reports, technical reports and online PDFs
<reports>

Treat reports issued by research institutes or public bodies
as reports, even when you download them as PDFs. The kind of
publication matters more than the file extension.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-report-2023",
    "type": "report",
    "title": "Young People and Digital Inclusion",
    "author": [
      {
        "literal": "Institute for Sample Studies"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2023
        ]
      ]
    },
    "publisher": "Institute for Sample Studies",
    "number": "12/2023",
    "URL": "https://example.org/publications/report.pdf"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (20%, 30%, 50%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Institutional author], [If the organization wrote the report],
    [`title`], [Report title], [Required],
    [`issued`], [Publication year], [If known],
    [`publisher`], [Issuing body], [If stated; duplicates depend on style],
    [`number`], [Report or series number], [If available],
    [`URL / DOI`], [Online identifier], [Use DOI where available; otherwise URL],
    [`genre`], [Report type], [Optional, e.g. research report],
  ),
  [Fields for research and technical reports],
)


#note-label[BibLaTeX – matching entry]
```bib
@report{sample-report-2023,
  author      = {{Institute for Sample Studies}},
  title       = {Young People and Digital Inclusion},
  date        = {2023},
  institution = {Institute for Sample Studies},
  number      = {12/2023},
  url         = {https://example.org/publications/report.pdf},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-report-2023:
  type: report
  title: Young People and Digital Inclusion
  author: Institute for Sample Studies
  date: 2023
  organization: Institute for Sample Studies
  serial-number: "12/2023"
  url: https://example.org/publications/report.pdf
```

#note[
  #strong[What to check:] Not every PDF is a `report`. E-books
  remain books, and journal articles remain articles.
]

== Theses and dissertations
<theses>

#code-intro[
For theses and dissertations, record the degree or type of work
and the awarding institution. A published dissertation may also
have a publisher or repository.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-dissertation-2021",
    "type": "thesis",
    "title": "Digital Learning in Continuing Education",
    "author": [
      {
        "family": "Stone",
        "given": "Leonie"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2021
        ]
      ]
    },
    "genre": "Dissertation",
    "publisher": "Example University",
    "URL": "https://example.org/dissertation.pdf"
  }
]
```
]

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Author], [Required],
    [`title`], [Title], [Required],
    [`issued`], [Year], [If given],
    [`genre`], [Degree or thesis type], [E.g. dissertation or master’s thesis],
    [`publisher`], [University or issuing body], [Copy accurately from the source],
    [`URL / DOI`], [Public identifier], [If available; display depends on style],
  ),
  [Fields for theses and dissertations],
)


#note-label[BibLaTeX – matching entry]
```bib
@thesis{sample-dissertation-2021,
  author      = {Stone, Leonie},
  title       = {Digital Learning in Continuing Education},
  type        = {Dissertation},
  institution = {Example University},
  date        = {2021},
  url         = {https://example.org/dissertation.pdf},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML – matching entry]
```yaml
sample-dissertation-2021:
  type: thesis
  title: Digital Learning in Continuing Education
  author: Stone, Leonie
  date: 2021
  genre: Dissertation
  organization: Example University
  url: https://example.org/dissertation.pdf
```

#note[
  A thesis or dissertation is not automatically suitable for
  every academic assignment. Assess its quality, verifiability
  and relevance under the applicable requirements.
]
]

== Your own previously submitted work (unpublished)
<unpublished>

#code-intro[
If you are permitted to cite your own earlier coursework, mark it
as unpublished and identify the type of work and institution.
Its academic suitability must be assessed separately.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-coursework-2024",
    "type": "manuscript",
    "title": "Analysis of an Educational Project",
    "author": [
      {
        "family": "Taylor",
        "given": "Alex"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024
        ]
      ]
    },
    "genre": "Unpublished Project Paper",
    "publisher": "Example College"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Author], [Required],
    [`title`], [Complete title], [Required],
    [`issued`], [Year], [If known],
    [`genre`], [Type and publication status], [E.g. unpublished project paper],
    [`publisher`], [Institution], [Name of the institution],
    [`URL`], [Public URL], [Usually absent; never invent one],
  ),
  [Fields for previously submitted work],
)


#note-label[BibLaTeX – matching entry]
```bib
@unpublished{sample-coursework-2024,
  author = {Taylor, Alex},
  title  = {Analysis of an Educational Project},
  date   = {2024},
  note   = {Unpublished Project Paper, Example College},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-coursework-2024:
  type: misc
  title: Analysis of an Educational Project
  author: Taylor, Alex
  date: 2024
  note: Unpublished Project Paper, Example College
```

#note[
  #strong[What to check:] The BibLaTeX and Hayagriva examples
  represent unpublished work differently. Confirm that the
  publication status and type of work appear correctly in the
  rendered bibliography and meet the applicable citation rules.
]

#pagebreak(weak: true)

== Conference papers and proceedings
<proceedings>

A published conference paper may appear in a proceedings
volume or in a journal. Choose the source type that matches
the publication you actually consulted.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-conference-2022",
    "type": "paper-conference",
    "title": "Participation in Digital Learning Environments",
    "author": [
      {
        "family": "Turner",
        "given": "Sina"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2022
        ]
      ]
    },
    "container-title": "Proceedings of the 2022 Sample Conference",
    "event-title": "2022 Sample Conference",
    "event-place": "Berlin, Germany",
    "page": "81-94",
    "publisher": "Example Press"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Paper author(s)], [Required],
    [`title`], [Paper title], [Required],
    [`container-title`], [Proceedings title], [If published in a proceedings volume],
    [`issued`], [Publication year], [Required where available],
    [`page`], [Page range], [If available],
    [`publisher`], [Publisher], [If known],
    [`event-title`], [Conference name], [If available],
    [`event-place`], [Conference location], [If available],
    [`DOI / URL`], [Online identifier], [If available],
  ),
  [Fields for conference papers],
)


#note-label[BibLaTeX – matching entry]
```bib
@inproceedings{sample-conference-2022,
  author     = {Turner, Sina},
  title      = {Participation in Digital Learning Environments},
  booktitle  = {Proceedings of the 2022 Sample Conference},
  eventtitle = {2022 Sample Conference},
  venue      = {Berlin, Germany},
  date       = {2022},
  pages      = {81--94},
  publisher  = {Example Press},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-conference-2022:
  type: article
  title: Participation in Digital Learning Environments
  author: Turner, Sina
  date: 2022
  location: Berlin, Germany
  page-range: 81-94
  parent:
    type: proceedings
    title: Proceedings of the 2022 Sample Conference
    publisher: Example Press
```

#note[
  #strong[What to check:] If the paper appeared in a scholarly
  journal, use the journal-article source type instead.
]

== Encyclopedia, dictionary and handbook entries
<reference-entries>

#code-intro[
For an entry in an edited or otherwise accountable reference
work, cite the individual entry within its parent publication.
Assess the reliability of sources such as Wikipedia or entries
without identifiable editorial responsibility separately.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-encyclopedia-2020",
    "type": "entry-encyclopedia",
    "title": "Early Childhood Education",
    "author": [
      {
        "family": "Lewis",
        "given": "Robin"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2020
        ]
      ]
    },
    "container-title": "Encyclopedia of Educational Science",
    "publisher": "Example Press",
    "page": "210-213"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Entry author], [If named; otherwise check institutional credit],
    [`title`], [Entry title], [Required],
    [`container-title`], [Reference-work title], [Required],
    [`issued`], [Year or edition], [If known],
    [`publisher`], [Publisher or issuing body], [For print reference works],
    [`page`], [Entry page range], [For a paginated edition],
    [`URL / DOI`], [Online identifier], [If relevant],
  ),
  [Fields for encyclopedia and handbook entries],
)


#note-label[BibLaTeX – matching entry]
```bib
@inreference{sample-encyclopedia-2020,
  author    = {Lewis, Robin},
  title     = {Early Childhood Education},
  booktitle = {Encyclopedia of Educational Science},
  publisher = {Example Press},
  pages     = {210--213},
  date      = {2020},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-encyclopedia-2020:
  type: entry
  title: Early Childhood Education
  author: Lewis, Robin
  date: 2020
  page-range: 210-213
  parent:
    type: reference
    title: Encyclopedia of Educational Science
    publisher: Example Press
```

#note[
  #strong[What to check:] Online reference works without stable
  publication dates may need different metadata. Record the
  specific entry you actually used.
]

== Datasets and statistical databases
<datasets>

#code-intro[
A dataset is a publication in its own right. When citing results
from a database, identify the underlying data source. For dynamic
queries, also document your selection so others can reproduce it.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-dataset-2025",
    "type": "dataset",
    "title": "Sample Data on Media Use",
    "author": [
      {
        "literal": "Sample Research Center"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2025
        ]
      ]
    },
    "version": "1.2",
    "publisher": "Sample Research Center",
    "URL": "https://example.org/data/media-use"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Institutional creator], [Use `family`/`given` for people],
    [`title`], [Dataset title], [Include the subset when appropriate],
    [`issued`], [Publication year], [If available],
    [`version`], [Dataset version], [Important for changing datasets],
    [`publisher`], [Repository or institution], [If named],
    [`DOI / URL`], [Persistent identifier], [Prefer a stable DOI],
    [`accessed`], [Access date], [For changing data, if required],
  ),
  [Fields for datasets and statistical databases],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-dataset-2025,
  author       = {{Sample Research Center}},
  title        = {Sample Data on Media Use},
  date         = {2025},
  version      = {1.2},
  organization = {Sample Research Center},
  url          = {https://example.org/data/media-use},
  note         = {Dataset},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-dataset-2025:
  type: misc
  title: Sample Data on Media Use
  author: Sample Research Center
  date: 2025
  organization: Sample Research Center
  url: https://example.org/data/media-use
  note: Dataset, Version 1.2
```

#note[
  #strong[What to check:] The BibLaTeX and Hayagriva examples
  use broadly compatible, generic records. Not every CSL dataset
  field survives conversion into the other formats.
]

#pagebreak(weak: true)

== Podcast episodes
<podcasts>

Cite the particular episode, not just the podcast series.
A traceable reference should identify the responsible person
and their role, the episode title, publication date and media type.

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-podcast-2024",
    "type": "broadcast",
    "title": "Experiences in Social Work",
    "author": [
      {
        "family": "Miller",
        "given": "Jana"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024,
          11,
          2
        ]
      ]
    },
    "container-title": "Conversations about Research",
    "genre": "Audio podcast",
    "URL": "https://example.org/podcast/episode-8"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Responsible person], [Here: host; role display varies],
    [`title`], [Episode title], [Required],
    [`container-title`], [Podcast series], [If available],
    [`issued`], [Full publication date], [If available],
    [`genre`], [Format], [E.g. audio podcast; style-dependent],
    [`URL`], [Episode URL], [Direct public link],
    [`number`], [Episode number], [If available],
  ),
  [Fields for podcast episodes],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-podcast-2024,
  author = {Miller, Jana},
  title  = {Experiences in Social Work},
  date   = {2024-11-02},
  url    = {https://example.org/podcast/episode-8},
  note   = {Audio podcast; Conversations about Research},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-podcast-2024:
  type: audio
  title: Experiences in Social Work
  author: Miller, Jana
  date: 2024-11-02
  url: https://example.org/podcast/episode-8
  note: Audio podcast; Conversations about Research
```

#note[
  #strong[What to check:] For direct quotations from audio or
  video material, use timestamps as precise locators and follow
  the applicable citation rules.
]

#note-label[Example: Timestamp in an in-text citation]
```typst
// Fictitious podcast entry from this section
#cite(<sample-podcast-2024>, supplement: [12:34])
```

The key must exist in your bibliography file. The citation
style determines how the timestamp is labelled or displayed.

== Online videos and social-media videos
<online-video>

#code-intro[
For online videos, record the channel or responsible creator,
the video title, publication date, platform and URL.
]
#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-video-2024",
    "type": "motion_picture",
    "title": "Introduction to Qualitative Research",
    "author": [
      {
        "literal": "Sample Channel"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024,
          7,
          18
        ]
      ]
    },
    "genre": "Online video",
    "publisher": "Video Platform",
    "URL": "https://example.org/videos/qualitative-research"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Responsible channel], [Use one `literal` name for group channels],
    [`title`], [Video title], [Required],
    [`issued`], [Publication date], [If available],
    [`genre`], [Media type], [E.g. online video],
    [`publisher`], [Hosting platform], [When relevant to the reference],
    [`URL`], [Video URL], [For publicly available videos],
    [`accessed`], [Access date], [If required for changing content],
  ),
  [Fields for online videos],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-video-2024,
  author       = {{Sample Channel}},
  title        = {Introduction to Qualitative Research},
  date         = {2024-07-18},
  organization = {Video Platform},
  url          = {https://example.org/videos/qualitative-research},
  note         = {Video},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-video-2024:
  type: video
  title: Introduction to Qualitative Research
  author: Sample Channel
  date: 2024-07-18
  url: https://example.org/videos/qualitative-research
  note: Online video
```

#note[
  #strong[What to check:] The platform hosting a video is not
  automatically its creator or copyright holder.
]

== Films, audiobooks and other audiovisual works
<audiovisual>

#code-intro[
Films and audiobooks are works in their own right. For films,
key details often include the director, year and production
company. An adapted or abridged audiobook may need to be
identified explicitly as a separate version.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-film-2021",
    "type": "motion_picture",
    "title": "Learning in a Changing World",
    "director": [
      {
        "family": "Taylor",
        "given": "Sam"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2021
        ]
      ]
    },
    "publisher": "Example Studio",
    "genre": "Feature film"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`director`], [Director], [May be the main contributor, depending on style],
    [`title`], [Film title], [Required],
    [`issued`], [Year], [If known],
    [`genre`], [Work type], [E.g. feature film or audiobook],
    [`publisher`], [Production company], [If known],
    [`URL`], [Streaming URL], [Only where relevant],
  ),
  [Fields for films and audiovisual works],
)


#note-label[BibLaTeX – matching entry]
```bib
@misc{sample-film-2021,
  title        = {Learning in a Changing World},
  date         = {2021},
  howpublished = {Film; directed by Sam Taylor},
  publisher    = {Example Studio},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-film-2021:
  type: video
  title: Learning in a Changing World
  date: 2021
  publisher: Example Studio
  genre: Feature film
  affiliated:
    - role: Director
      names: Taylor, Sam
```

#note[
  #strong[What to check:] Not every citation engine or style
  handles the `director` role in the same way. Check that the
  director appears as required in the rendered reference.

]

#note-label[CSL-JSON – additional audiobook example]

The following fictitious example shows an abridged audiobook.
The narrator is recorded separately.

```json
[
  {
    "id": "sample-audiobook-2024",
    "type": "book",
    "title": "Introduction to Learning Research",
    "author": [
      {
        "family": "Bennett",
        "given": "Mara"
      }
    ],
    "narrator": [
      {
        "family": "Stewart",
        "given": "Lena"
      }
    ],
    "issued": {
      "date-parts": [[2024]]
    },
    "genre": "Audiobook",
    "publisher": "Example Audio Press",
    "note": "Abridged audiobook edition",
    "URL": "https://example.org/audiobook/introduction"
  }
]
```

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Work author(s)], [Original author(s)],
    [`narrator`], [Narrator(s)], [If known; style-dependent],
    [`title`], [Work title], [Title of the edition used],
    [`issued`], [Publication year], [Year of the audiobook version],
    [`genre`], [Media type], [Audiobook, if a label is required],
    [`publisher`], [Publisher], [Publisher of the audiobook edition],
    [`note`], [Additional details], [E.g. abridged; may not be displayed],
    [`URL`], [Online identifier], [If relevant to this edition],
  ),
  [Additional fields for audiobooks],
)

#note-label[BibLaTeX – matching audiobook entry]

```bib
@book{sample-audiobook-2024,
  author    = {Bennett, Mara},
  title     = {Introduction to Learning Research},
  date      = {2024},
  publisher = {Example Audio Press},
  note      = {Abridged audiobook; narrated by Lena Stewart},
  url       = {https://example.org/audiobook/introduction},
}
```

#note-label[Hayagriva YAML – matching audiobook entry]

```yaml
sample-audiobook-2024:
  type: book
  title: Introduction to Learning Research
  author: Bennett, Mara
  date: 2024
  publisher: Example Audio Press
  url: https://example.org/audiobook/introduction
  note: "Abridged audiobook; narrated by Lena Stewart"
```

#note[
  #strong[What to check:] Whether an audiobook must be labelled
  separately depends on the applicable citation rules. Clearly
  identify abridged or otherwise modified versions, especially
  when citing passages using timestamps.

  CSL-JSON can store narrators in `narrator`, but the bundled
  IU-oriented style does not explicitly render this role.
  Supplementary information may also appear differently when
  importing BibLaTeX or Hayagriva entries. Check the final
  bibliography entry.
]

== Photographs, graphics, illustrations and image databases
<images>

#code-intro[
Using someone else's image may require more than a bibliography
entry: include the appropriate figure credit and, where relevant,
licensing information.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-image-2022",
    "type": "graphic",
    "title": "An Example Learning Environment",
    "author": [
      {
        "family": "Blake",
        "given": "Robin"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2022
        ]
      ]
    },
    "genre": "Photograph",
    "publisher": "Sample Image Archive",
    "URL": "https://example.org/images/learning"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Creator], [Not necessarily the hosting platform],
    [`title`], [Image title], [If provided],
    [`issued`], [Year], [If published],
    [`genre`], [Image type], [E.g. photograph or illustration],
    [`publisher`], [Archive or database], [If relevant],
    [`URL`], [Direct item page], [For online images],
  ),
  [Fields for images and illustrations],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-image-2022,
  author       = {Blake, Robin},
  title        = {An Example Learning Environment},
  date         = {2022},
  organization = {Sample Image Archive},
  url          = {https://example.org/images/learning},
  note         = {Photograph},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-image-2022:
  type: artwork
  title: An Example Learning Environment
  author: Blake, Robin
  date: 2022
  url: https://example.org/images/learning
  note: Photograph; check license terms
```

#note[
  #strong[What to check:] Your own tables and figures generally
  do not need separate bibliography entries. For reproduced or
  adapted third-party material, provide the required attribution
  and respect any licensing conditions.
]

== Standards and technical specifications
<standards>
#code-intro[
Standards usually have a formal identifier and an issuing body.
Do not classify a standard as an ordinary blog post or webpage.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-standard-2023",
    "type": "standard",
    "title": "Requirements for a Sample Procedure",
    "author": [
      {
        "literal": "Sample Standards Institute"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2023
        ]
      ]
    },
    "number": "BN 1234:2023",
    "publisher": "Sample Standards Institute"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Standards body], [Required if identified],
    [`title`], [Full standard title], [Required],
    [`issued`], [Publication year], [If given],
    [`number`], [Standard number], [Include edition for precise identification],
    [`publisher`], [Issuing body], [When distinct or required],
    [`DOI / URL`], [Online identifier], [If available],
  ),
  [Fields for standards],
)


#note-label[BibLaTeX – matching entry]
```bib
@manual{sample-standard-2023,
  author       = {{Sample Standards Institute}},
  title        = {Requirements for a Sample Procedure},
  date         = {2023},
  number       = {BN 1234:2023},
  organization = {Sample Standards Institute},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-standard-2023:
  type: misc
  title: Requirements for a Sample Procedure
  author: Sample Standards Institute
  date: 2023
  serial-number: BN 1234:2023
  note: Standard; BN 1234:2023
```

#note[
  #strong[What to check:] The standard number and issuing body
  can be essential for identifying the correct edition. Whether
  the bibliography includes them depends on the engine and style.
  Check the rendered result against the applicable rules.
]

#pagebreak(weak: true)

== Software, apps and digital tools
<software>

Whether software belongs in your bibliography depends on
how you used it and the applicable citation rules. A reference
is particularly relevant when the software itself is studied,
quoted or needed in a specific version to reproduce your results.
Merely mentioning a program does not always require a bibliography
entry.

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-software-2025",
    "type": "software",
    "title": "AnalyseTool",
    "author": [
      {
        "literal": "Example Software Ltd."
      }
    ],
    "issued": {
      "date-parts": [
        [
          2025
        ]
      ]
    },
    "version": "3.1",
    "genre": "Computer Software",
    "URL": "https://example.org/analysis-software"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Company or institution], [Use `family`/`given` for people],
    [`title`], [Software name], [Required],
    [`issued`], [Year of version], [If available],
    [`version`], [Exact version], [Especially for reproducible results],
    [`genre`], [Software type / platform], [E.g. desktop software, Windows],
    [`URL`], [Project or product URL], [If available],
    [`publisher`], [Distributor / app store], [If distinct from creator],
  ),
  [Fields for software and apps],
)


#note-label[BibLaTeX – matching entry]
```bib
@misc{sample-software-2025,
  author  = {{Example Software Ltd.}},
  title   = {AnalyseTool},
  version = {3.1},
  date    = {2025},
  url     = {https://example.org/analysis-software},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-software-2025:
  type: misc
  title: AnalyseTool
  author: Example Software Ltd.
  date: 2025
  url: https://example.org/analysis-software
  note: Computer Software, Version 3.1
```

#note[
  #strong[What to check:] The BibLaTeX example deliberately
  uses `@misc`, which many import pipelines support. Whether the
  software version appears depends on the citation style, so
  verify it in the PDF.
]

== Digital and physical games
<games>

#code-intro[
  Games can be primary research material. Identify the edition
  you actually used. For digital games, this often means the
  developer, platform and version. For board and card games,
  the publisher and type of game may also matter.
]

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-game-2024",
    "type": "software",
    "title": "Learning Worlds",
    "author": [
      {
        "literal": "Example Studio"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024
        ]
      ]
    },
    "version": "2.0",
    "genre": "Digital game, Android",
    "publisher": "Example App Store",
    "URL": "https://example.org/games/learning-worlds"
  }
]
```

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Development studio], [Use `family`/`given` for people],
    [`title`], [Game title], [Required],
    [`issued`], [Year of version], [If known],
    [`version`], [Game version], [For digital games, if available],
    [`genre`], [Software type / platform], [E.g. mobile app, Android],
    [`medium`], [Physical game type], [E.g. board game or card game],
    [`publisher`], [Distributor / publisher], [Where relevant],
    [`URL`], [Official product URL], [If available],
  ),
  [Fields for digital and physical games],
)


#note-label[BibLaTeX – matching entry]
```bib
@misc{sample-game-2024,
  author       = {{Example Studio}},
  title        = {Learning Worlds},
  date         = {2024},
  version      = {2.0},
  publisher    = {Example App Store},
  howpublished = {Digital game, Android},
  url          = {https://example.org/games/learning-worlds},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-game-2024:
  type: misc
  title: Learning Worlds
  author: Example Studio
  date: 2024
  publisher: Example App Store
  url: https://example.org/games/learning-worlds
  note: Digital game, Android, Version 2.0
```

#note-label[CSL-JSON – additional board-game example]

Physical games, such as board and card games, can be
represented using a book-like record. Instead of a software
version, record the responsible designer or studio, title,
publication year, publisher and type of game.

```json
[
  {
    "id": "sample-board-game-2023",
    "type": "book",
    "title": "Learning Paths",
    "author": [
      {
        "family": "Bennett",
        "given": "Mara"
      }
    ],
    "issued": {
      "date-parts": [[2023]]
    },
    "medium": "Board game",
    "publisher": "Example Press"
  }
]
```

#note-label[BibLaTeX – matching board-game entry]

```bib
@book{sample-board-game-2023,
  author    = {Bennett, Mara},
  title     = {Learning Paths},
  date      = {2023},
  publisher = {Example Press},
  note      = {Board game},
}
```

#note-label[Hayagriva YAML – matching board-game entry]

```yaml
sample-board-game-2023:
  type: book
  title: Learning Paths
  author: Bennett, Mara
  date: 2023
  publisher: Example Press
  note: Board game
```

#note[
  #strong[What to check:] A book-like record is a practical
  choice for physical games. Here, CSL-JSON uses `medium` for
  the game type; the other formats use `note`.

Whether the generated bibliography shows a label such
as `[Board game]` depends on the engine and style. Check it.

  For digital games, use the version, platform and software
  metadata described above. All sample data are fictitious.
]

== Social-media posts (text, images or video)
<social>

Cite the specific published post, identifying the account,
date, relevant text and platform so the source can be traced.


#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-social-2025",
    "type": "post",
    "title": "Digital Inclusion Starts with Access",
    "author": [
      {
        "literal": "Example Organization"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2025,
          2,
          20
        ]
      ]
    },
    "container-title": "Example Network",
    "URL": "https://example.org/social/post-20"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author.literal`], [Account or institution], [Record group accounts as a single name],
    [`title`], [Post text or short title], [Shorten only if clearly indicated],
    [`issued`], [Publication date], [If available],
    [`container-title`], [Platform], [May not appear in every CSL style],
    [`URL`], [Direct post URL], [If available],
    [`genre`], [Media type], [Optional: text, image or video],
  ),
  [Fields for social-media posts],
)


#note-label[BibLaTeX – matching entry]
```bib
@online{sample-social-2025,
  author       = {{Example Organization}},
  title        = {Digital Inclusion Starts with Access},
  date         = {2025-02-20},
  organization = {Example Network},
  url          = {https://example.org/social/post-20},
  note         = {Social-media post},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML – matching entry]
```yaml
sample-social-2025:
  type: post
  title: Digital Inclusion Starts with Access
  author: Example Organization
  date: 2025-02-20
  url: https://example.org/social/post-20
  note: Example Network
```

#note[
  #strong[What to check:] Assess suitability for academic use.
  Social-media posts can be useful research material, but they
  are not substitutes for scholarly literature.
]
]

== Preprints and preliminary manuscripts
<preprint>

A preprint is a publicly shared version of a research
manuscript that may not yet have undergone peer review. Check
whether a final published version is available. Always cite
the version you actually consulted and make its preliminary
publication status clear.

#note-label[CSL-JSON – complete single-entry example]
```json
[
  {
    "id": "sample-preprint-2024",
    "type": "manuscript",
    "title": "New Approaches to Data Analysis",
    "author": [
      {
        "family": "Vaughan",
        "given": "Mina"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2024
        ]
      ]
    },
    "genre": "Preprint",
    "publisher": "Sample Repository",
    "URL": "https://example.org/preprint/2024-01"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Field*], [*Meaning*], [*Guidance*],
    [`author`], [Author(s)], [Required],
    [`title`], [Manuscript title], [Required],
    [`issued`], [Posting or publication year], [If available],
    [`genre`], [Publication status], [Preprint or unpublished manuscript],
    [`publisher`], [Repository], [If known],
    [`DOI / URL`], [Stable version URL], [If available],
    [`version`], [Preprint version], [If revised more than once],
  ),
  [Fields for preprints],
)


#note-label[BibLaTeX – matching entry]
```bib
@unpublished{sample-preprint-2024,
  author = {Vaughan, Mina},
  title  = {New Approaches to Data Analysis},
  date   = {2024},
  note   = {Preprint, Sample Repository},
  url    = {https://example.org/preprint/2024-01},
}
```


#note-label[Hayagriva YAML – matching entry]
```yaml
sample-preprint-2024:
  type: manuscript
  title: New Approaches to Data Analysis
  author: Vaughan, Mina
  date: 2024
  url: https://example.org/preprint/2024-01
  note: Preprint, Sample Repository
```

#note[
  #strong[What to check:] Assess whether a preprint is suitable
  evidence for your particular academic work.
]

#pagebreak()
= Field reference by bibliography format
<format-field-glossaries>

The source-type chapters explain which fields to use in
practice. This reference section helps when you encounter an
unfamiliar field in a Zotero, Citavi or database export.

== CSL-JSON: Additional useful fields
<additional-csl-fields>

#(guide.insert-table)(
  table(
    columns: (24%, 76%), inset: 5pt,
    [*Field*], [*Explanation*],
    [`translator`], [Translators of a translated work],
    [`original-date`], [Original publication date of a later edition],
    [`original-title`], [Original title of the work],
    [`event-title`], [Name of a conference or event],
    [`event-place`], [Event location; not the publisher],
    [`ISBN` / `ISSN`], [Identifiers for books or serial publications],
    [`collection-title`], [Series title, distinct from `container-title`],
    [`medium`], [Medium; display depends on the CSL style],
    [`number-of-pages`], [Total book length; not an article `page` range],
    [`abstract`], [Abstract, mainly useful for reference management],
    [`note`], [Additional bibliographic note; display varies],
    [`status`], [Publication status, e.g. forthcoming or accepted],
  ),
  [Additional CSL-JSON fields],
)

#strong[The CSL-JSON schema requires] an `id` and `type`
for each entry. Other information needed for a complete reference
depends on the source type. The preceding tables focus on the
bibliographic metadata commonly needed in practice.

== BibLaTeX: Field reference
<bib-fields>

#(guide.insert-table)(
  table(
    columns: (26%, 74%), inset: 5pt,
    [*Field*], [*Explanation*],
    [`author`], [Author(s); separate contributors with `and`],
    [`editor`], [Editors of a publication],
    [`title`], [Title of the specific work],
    [`subtitle`], [Subtitle, when provided separately],
    [`booktitle`], [Containing book or proceedings for `@incollection` / `@inproceedings`],
    [`journaltitle`], [Name of the journal, newspaper or magazine],
    [`date`], [Publication date in ISO format or year only],
    [`year`], [Older alternative to `date`],
    [`edition`], [Edition of a book],
    [`volume`], [Book volume or journal volume],
    [`number`], [Issue or report number, depending on entry type],
    [`pages`], [Page range, e.g. `12--26`],
    [`publisher`], [Publisher or issuing organization],
    [`institution`], [University, research institute or public body],
    [`organization`], [Organizer or parent organization],
    [`type`], [Type of thesis or report],
    [`version`], [Version of software, data or other material],
    [`doi`], [DOI without URL prefix],
    [`url`], [Web address],
    [`urldate`], [Access date (`YYYY-MM-DD`); use and display vary],
    [`note`], [Additional notes; may not be displayed],
    [`translator`], [Translator(s)],
    [`eventtitle`], [Event name],
    [`eventdate`], [Event date],
    [`isbn` / `issn`], [Book and journal identification numbers],
  ),
  [Important BibLaTeX fields],
)

== Hayagriva: Fields and nested containers
<hayagriva-fields>

#(guide.insert-table)(
  table(
    columns: (31%, 69%), inset: 5pt,
    [*Field*], [*Explanation*],
    [`type`], [Source type, e.g. `book`, `article`, `chapter`, `report`, `web`],
    [`title`], [Entry title],
    [`author`], [Author name or list of names],
    [`editor`], [Editor(s) of the work],
    [`date`], [Date in ISO format],
    [`parent`], [Containing work, such as a journal or edited book],
    [`parent.type`], [Parent type: `periodical`, `book`, `proceedings`, `blog`, etc.],
    [`parent.title`], [Title of the containing work],
    [`parent.volume`], [Journal volume],
    [`parent.issue`], [Journal issue number],
    [`page-range`], [Page range within the containing work],
    [`publisher`], [Publisher],
    [`organization`], [Organization responsible for the publication],
    [`genre`], [Specific publication type],
    [`edition`], [Edition of the work],
    [`url`], [URL; can also include an access date],
    [`serial-number.doi`], [DOI in the identifier structure],
    [`serial-number`], [General identifier, e.g. a standard number],
    [`affiliated`], [Contributors with roles, such as director or translator],
    [`chapter`], [Chapter number],
    [`time-range` / `runtime`], [Time segment or total running time],
    [`archive`], [Archive or collection],
    [`note`], [Supplementary note; display varies],
    [`language`], [Language of the work],
  ),
  [Important Hayagriva fields],
)

#note[
  Hayagriva has structures such as `parent` and `affiliated`
  that CSL-JSON models differently. An import may not preserve
  every role or specialized field when converting to CSL.
]



#pagebreak()
= Sources requiring special citation rules
<special-cases>

== Legislation, court decisions and other legal sources
<legal-sources>

Primary legal sources often follow specialized citation
rules. Depending on the requirements, they may be cited directly
in the text or listed separately rather than included among
ordinary bibliography entries.

This guide therefore does not offer a universal CSL-JSON
example for legislation or court judgments. CSL includes the
source types `legislation` and `legal_case`, but choosing one
does not automatically produce the required legal citation.
Follow the applicable rules for titles, sections, courts,
case numbers and source references.

Legal scholarship, such as journal articles and commentary
books, can instead use the corresponding article or book types.

== Personal communications and unpublished interviews
<personal-communication>

Private emails, conversations and other personal
communications are generally inaccessible to readers. Many
citation rules therefore require an in-text citation only,
not a bibliography entry. Follow the rules that apply.

Data you collect yourself, including interviews and focus
groups, are different. Document their collection and analysis
in the methods section.

#note[
  Publicly archived interviews, published interview articles
  and podcast interviews should be cited as the publications
  they actually are. Do not automatically classify personal
  communications as `article-journal`.
]

== AI-generated content and AI tools
<ai-sources>

AI-generated figures may require information about the
tool and how the material was produced. What you must disclose
depends on the applicable citation and assessment rules.

AI-generated answers are not scholarly primary sources.
If an AI tool is itself being studied or its use must be
disclosed, distinguish between a bibliographic reference to
the tool and documentation of how you used it.

Record only software versions, providers and web addresses
you can verify. Do not place tool or prompt disclosures into a
standard `title` field without checking the requirements.
Figure credits and disclosures about AI use may serve different
purposes. For an example of software metadata, see
"Software, apps and digital tools".

== Editions, translations and missing metadata
<translations-missing>

- #strong[Editions:] Record the edition you actually used.
  The citation style determines whether it appears in the reference.
- #strong[Translations:] Describe the edition you consulted.
  Include the translator or original publication date where the
  applicable rules require it. CSL-JSON provides `translator` and
  `original-date`, but the style controls their appearance.
- #strong[No publication date:] Do not infer one from file metadata
  or your access date. Follow the relevant rules for "n.d.".
- #strong[No author:] Check whether an institution, editor or
  other party is responsible. Do not invent an anonymous author.
- #strong[Article number instead of pages:] An article number
  is not a page number. Check whether the selected style renders
  it correctly.

#pagebreak()
= Citing sources in your paper
<citing>

== Standard citations
<normal-cites>

Use each source's citation key to refer to the selected
bibliography file. These examples belong in `content.typ`, whose
starter version already imports `project.typ`.

```typst
// Citation without a specific locator
#cite(<turing1950>)

// Citation with a page number
#cite(<turing1950>, supplement: [p. 435])
```

The `supplement` argument is built into Typst. Its text
is #strong[not automatically translated] between page labels
such as "S." and "p.". Citrus helpers can also specify other
types of locators.

== Locators for direct and indirect quotations
<page-locators>

Direct quotations require a precise locator. An indirect
citation may also need a page or section number, particularly
when it refers to a specific passage. General references to
an entire work may not require a locator, depending on the rules.

For example, `pp. 24–25` identifies a continuous page range,
while `pp. 12, 34` refers to separate pages.

For audio or video, use timestamps. For unpaginated webpages,
section headings or paragraph numbers may help readers locate
a passage. Follow the applicable citation style for presentation.

See Section 3.14, "Podcast episodes", for a timestamp example.

== Advanced citation helpers
<advanced-cites>

The helpers `narrative-cite()`, `secondary-cite()` and
`cite-same-author()` require Citrus with a CSL-JSON file.
The additional helpers `multicite()`, `nocite()` and `locator()`
also work only in Citrus mode; they are not available with
Typst's native bibliography engine.

```typst
// Author as part of the sentence
#narrative-cite(<turing1950>, page: 435)

// Cite several different works together
#multicite("turing1950", "norman2013")

// Include a source without a visible citation
#nocite("typst-docs")

// Locator other than a page number
#cite(<norman2013>, supplement: locator("chapter", "5"))
```

#strong[Secondary citations] should be used only when the
original source is unavailable. In many citation styles, only
the secondary source you actually consulted appears in the
bibliography. Follow the applicable rules.

The following example demonstrates syntax only; it does
not imply that the cited works have any actual relationship:

```typst
// Syntax example only; no actual source relationship
#secondary-cite(
  "Earlier Author", 1901,
  <turing1950>, page: 435,
)
```

For further functions and parameters, see the
#doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/user-guide.pdf")[English
User Guide: Citations and Bibliography].

#pagebreak(weak: true)

== Longer direct quotations

Depending on the applicable citation rules, longer direct
quotations may need to be set as separate block quotations.
The minimum length and exact formatting can vary.

In the current template, `block-quote()` applies a left
indent of 1.27 cm. If your citation rules require a different
layout, adjust that formatting. The function does not add a
citation: you must supply the source and precise locator.

```typst
#block-quote[
  Insert the verified text of a longer direct quotation here.
  // Add a citation with a precise locator.
]
```

The quoted text in the code sample is a placeholder,
not a quotation from a real source. Replace it with verified
text from a source you have consulted and add a citation.

= Troubleshooting
<troubleshooting>

#(guide.insert-table)(
  table(
    columns: (28%, 34%, 38%), inset: 5pt,
    [*Problem*], [*Likely cause*], [*Solution*],
    [JSON parse error], [Incorrect braces, commas or quotation marks],
    [Validate JSON; no `//` comments or trailing commas],
    [Unknown citation key], [Key not found in the active file],
    [Compare `id` and spelling; select the correct file],
    [Chapter missing its book], [`container-title` or `parent` missing],
    [Provide the complete containing-work details],
    [Wrong publication year], [Access date used as publication date],
    [Check `issued` or `date`],
    [Institution split into names], [Organization entered as a person],
    [Use `author.literal` or extra BibLaTeX braces],
    [Incorrect page locator], [`page` confused with cited page],
    [Keep article range in data; cite the page in text],
    [Advanced helper fails], [Wrong engine or file format],
    [Select Citrus + CSL-JSON and recompile],
    [Unexpected bibliography entry], [Style interprets metadata differently],
    [Review source type, fields and citation rules],
  ),
  [Common bibliography errors and solutions],
)

#pagebreak(weak: true)
= Final submission checklist
<submission-checklist>

- Have I actually consulted and verified every cited source?
- Are the sources suitable for the research question and the
  relevant assessment requirements?
- Have I selected the appropriate source type instead of
  treating everything as `webpage` or `misc`?
- Are contributors listed in the order shown in the source?
- Does the publication date match the edition I used?
- Have I recorded editions, book editors, volume/issue numbers
  and page ranges where applicable?
- Are DOIs accurate and URLs relevant and accessible?
- Does every citation key match an `id` in the selected file,
  and are the keys unique?
- Do direct quotations have precise locators, and do indirect
  citations follow the applicable rules?
- Have I checked author lists, year suffixes, punctuation and
  italics in the rendered citations and bibliography?
- Are original and third-party figures properly identified,
  credited and licensed where necessary?
- Does the bibliography's ordering and formatting comply with
  the applicable citation rules?
- Have I addressed any specific requirements for my assignment?

= Documentation sources and references
<sources>

#strong[Project sources:]
- `starter/config.typ`, `starter/references.json`,
  `starter/references.bib` and `starter/references.yaml`.
- `template/integrations/citation-engine.typ` and the bundled
  citation and bibliography components.
- #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/user-guide.de.pdf")[German
  user guide] (`docs/user-guide.de.typ`).
- #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/user-guide.pdf")[English
  user guide] (`docs/user-guide.typ`).

#strong[Technical references:]
- #doc-link("https://typst.app/docs/reference/model/bibliography/")[Typst: Bibliography].
- #doc-link("https://typst.app/docs/reference/model/cite/")[Typst: Cite].
- #doc-link("https://citeproc-js.readthedocs.io/en/latest/csl-json/markup.html")[CSL-JSON data format].
- #doc-link("https://github.com/typst/hayagriva/blob/main/docs/file-format.md")[Hayagriva: File format].
- #doc-link("https://www.biblatex.org/")[BibLaTeX documentation].

#line(length: 100%, stroke: 0.5pt)
#emph[Academic Template · Bibliography Guide · English edition ·
Package version 1.0.0]