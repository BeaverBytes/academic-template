/*
 * ==================================================================
 * ACADEMIC TEMPLATE - USER GUIDE (EN-US)
 * ==================================================================
 * User Guide for package version 1.0.1.
 *
 * Location: docs/user-guide.typ in the source repository.
 * From the repository root, run:
 *
 *   typst compile docs/user-guide.typ
 *   typst watch docs/user-guide.typ
 *
 * The guide uses the real make-document() API and its own configuration.
 * Its references.json file is stored in docs/ alongside this source.
 * It does not import or change a paper's config.typ or main.typ.
 * Code comments and identifiers are intentionally English.
 * ==================================================================
 */

#import "../template/lib.typ": make-document

#let guide-config = (
  language: "en",
  formatting: (
    paper: "a4",
    margin: 2cm,
    // Documentation-specific type sizes, still handled by the template.
    font: ("Arial", "Liberation Sans"),
    font-size: 10pt,
    line-spacing: 1.3,
    paragraph-spacing: 6pt,
    justify: true,
    hyphenate: true,
    heading-sizes: (16pt, 13pt, 11pt),
    heading-numbering: "1.1",
    footnote-size: 9pt,
    page-numbering: (
      front-matter: "I",
      main-matter: "1",
      main-start: 1,
      position: center + bottom,
      show-on-title-page: false,
    ),
    appendices-numbering: (
      numbering: "A1",
      figures: "per-appendix",
      tables: "per-appendix",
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
    title: "User Guide",
    subtitle: "English (US) | Version 1.0.1",
    author: "BeaverBytes",
    student-id: none,
    supervisor: none,
    location: none,
    submission-date: none,
    logo: none,
  ),
  table-of-contents: (enabled: true, depth: 2),
  list-of-figures: (enabled: true),
  list-of-tables: (enabled: true),
  abbreviation-list: (enabled: true),
  list-of-appendices: (enabled: true),
  source-notes: (show-own-work: true),
  bibliography: (
    enabled: true,
    engine: "citrus",
    file: "references.json",
    style: "iu",
  ),
)

#let guide-abbreviations = (
  api: (short: "API", long: "Application Programming Interface"),
  http: (short: "HTTP", long: "Hypertext Transfer Protocol"),
)

#let guide = make-document(
  config: guide-config,
  abbreviations: guide-abbreviations,
  bibliography-source: path("references.json"),
  bibliography-style: guide-config.bibliography.style,
)

// These styling helpers are for documentation only. They do not replace
// the academic template's page layout, heading style, or numbering.
#let accent = rgb("#1F6773")

#let doc-link(dest, body) = link(dest)[
  #text(fill: accent)[#underline(body)]
]

#let guide-label(body) = block(above: 7pt, below: 3pt)[
  #text(size: 8pt, weight: "bold", fill: accent)[#body]
]
#let live-example(body) = block(
  width: 100%,
  fill: rgb("#F2F7F8"),
  inset: 12pt,
  radius: 4pt,
  above: 4pt,
  below: 10pt,
  breakable: true,
)[#body]
#let technical-note(body) = block(
  width: 100%,
  fill: rgb("#F6F7FA"),
  inset: 10pt,
  radius: 3pt,
  above: 7pt,
  below: 8pt,
)[#body]

#show: guide.setup-document

// Real front matter: title page, contents and automatic lists.
#(guide.render-front-matter)()
#(guide.start-main-matter)()

// A light treatment for code samples, without replacing template styles.
#show raw.where(block: true): it => block(
  width: 100%,
  fill: rgb("#F2F5F8"),
  inset: 9pt,
  radius: 3pt,
  above: 4pt,
  below: 8pt,
  breakable: true,
)[#it]

#technical-note[
  #strong[Unofficial project.] Academic Template is independently
  developed and is not published, endorsed, or maintained by IU
  Internationale Hochschule. It is preconfigured for IU formatting and
  citation requirements, but you can adjust its settings for other
  institutions or assessments. Always check the rules that apply to
  your own work. This guide uses the actual template functions for its
  live examples. Illustrative results are labeled accordingly.
]

= Getting started
<getting-started>
Academic Template keeps your paper separate from the code that formats
it. The installed package handles layout and reusable functions. Your
project contains your writing, configuration, references, and optional
supplementary material. You normally only need to edit those project
files.

The template is preconfigured for IU Internationale Hochschule, but its
settings can be adapted in `config.typ`. For installation instructions
and updates, see the repository README in
#doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.md")[English]
or
#doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.de.md")[German].

== Create a paper
<create-a-paper>
You can create a paper in the Typst web app or from a terminal using the
Typst CLI. Choose whichever option suits you.

#strong[In the Typst web app:] Sign in at
#doc-link("https://typst.app/")[typst.app], select *Start from template*,
search for `academic-iu`, and create a project. You can edit
the files, view the live preview, and export your PDF directly in the
browser. This option requires the template to be available on Typst
Universe.

#strong[With the Typst CLI and Universe:] Install Typst CLI version
0.15.0 or newer. Open a terminal in the folder where you want to create
your paper. Once the package is published on Typst Universe, run:

```bash
typst init @preview/academic-iu:1.0.1 my-paper
cd my-paper
typst compile main.typ
```

#strong[With a locally installed package:] Follow the repository README
to install the source package first. Use `install.sh` on Linux or macOS,
or `install.ps1` on Windows. Then initialize your paper with:

```bash
typst init @local/academic-iu:1.0.1 my-paper
cd my-paper
typst compile main.typ
```

Both CLI workflows create a new project folder and build `main.pdf`.
The package import in `project.typ` identifies the version used by your
paper. Universe projects use `@preview`, while projects initialized
from the locally installed package use `@local`. The installer prepares
the local starter copy automatically, so you do not need to edit the
import in a new local project.

#strong[Typography:] The starter prefers Arial and falls back to
Liberation Sans when Arial is unavailable, such as in the web app.
Change the font in `config.typ` if required. A fallback font can affect
page breaks and spacing, so always check the final PDF against your
institution's requirements.

== Where to enter commands
<where-to-enter-the-commands>
Run `typst` commands in a #strong[terminal], not inside a `.typ` file.
On Windows you can use PowerShell. On Linux or macOS, use your normal
terminal. Visual Studio Code also provides an integrated terminal under
*Terminal → New Terminal*.

The name `my-paper` is an example. You can choose a different folder
name, such as `seminar-paper`. Typst creates the folder in the
terminal's current directory. The `cd my-paper` command switches to it.

After initialization, open the #strong[new paper folder] in your editor,
not the template source repository. In VS Code, choose *File → Open
Folder*. Open `config.typ` and `content.typ` from the file explorer.
You can use any editor that saves plain-text files.

#technical-note[
  If the terminal reports `command not found` or says `typst` is not
  recognized, the Typst CLI is not available in that terminal.
  `package not found` means Typst cannot locate the package named in
  `project.typ`. Check the package name, version, and installation
  method before changing your document files.
]

== Your first complete build
<your-first-complete-build>
Start with `config.typ`. Replace the example title, author, course, and
other relevant paper details. Then open `content.typ` and replace the
sample text with your own writing. Save both files.

Always compile #strong[`main.typ`] from your project folder. It is the
entry point that assembles the complete document. Do not compile
`content.typ`, `config.typ`, or the other supporting `.typ` files
separately.

```bash
typst compile main.typ
```

This creates `main.pdf`. To rebuild the PDF whenever you save a source
file, run `typst watch main.typ` instead. Leave the terminal open while
you work, and stop watch mode with `Ctrl+C`.

In #strong[Visual Studio Code] with the Tinymist extension, edit your
project files directly. To export or preview the full document, open
`main.typ` and make sure it is the active editor file. Open the Command
Palette with `Ctrl+Shift+P` on Windows or Linux, or `Cmd+Shift+P` on
macOS. You can also press `Ctrl+P` or `Cmd+P` and type `>`. Look for
commands such as `Typst: Export the Opened File as PDF` or
`Typst Preview: Preview Opened File in Browser`. The available commands
depend on the installed extension.

In the #strong[Typst web app], the preview updates as you edit, and you
can export the finished PDF directly. Whichever workflow you use,
check the title page, body text, and formatting in the finished PDF.

= Know your project files
<know-your-project-files>
#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [File or folder], [Purpose], [Usually edited?],
  [`main.typ`],
  [Entry point that assembles the full document for compilation.],
  [No],
  [`project.typ`],
  [Imports the selected `@preview` or `@local` template package and
  exposes its functions.],
  [No],
  [`config.typ`],
  [Paper details, language, layout, lists, and bibliography settings.],
  [Yes],
  [`content.typ`],
  [Main chapters and text.],
  [Yes],
  [`appendices.typ`],
  [Optional appendices and supplementary material.],
  [When needed],
  [`abbreviations.typ`],
  [Definitions used by the abbreviation helpers.],
  [When needed],
  [`references.json`],
  [Default CSL-JSON bibliography database.],
  [Yes],
  [`references.bib`],
  [Optional BibLaTeX bibliography database.],
  [Optional],
  [`references.yaml`],
  [Optional Hayagriva YAML bibliography database.],
  [Optional],
  [`assets/`],
  [Images, diagrams, logos, and other files used in the paper. Create
  the folder when you need it.],
  [When needed],
  [`README.md`, `README.de.md`],
  [Short project instructions in English and German.],
  [Usually not],
  ),
  [Files in a newly initialized paper],
)

The `.json`, `.bib`, and `.yaml` reference files contain separate
example databases. They are #strong[not synchronized automatically].
Maintain the file selected in `config.typ`. You normally do not need
to edit `main.typ` or `project.typ`, and you do not need to copy the
package's implementation files into your paper.

= A simple working routine
<a-simple-working-routine>
Most of your work takes place in `content.typ` and `config.typ`, along
with whichever bibliography file you have selected. Use
`abbreviations.typ`, `appendices.typ`, and `assets/` when needed.

Keep the editable source files along with your PDF. The PDF is the
finished output, not the file you edit. Leave the existing
`#import "project.typ": *` line in `content.typ` so the template functions
remain available. Be careful not to remove required brackets, commas,
or quotation marks when editing configuration and reference files.

== Reading Typst examples
<reading-typst-examples>
The examples in this guide distinguish between #strong[text] and
#strong[code]. A sentence such as `This is my introduction.` can be
entered directly in `content.typ`. A function such as `#footnote[...]`
starts with `#` and takes arguments. Parentheses `(...)` generally
contain settings or function arguments. Square brackets `[...]` hold
content. A `//` comment is ignored by Typst.

Copy only the contents of an example's code block, not its visible
language label. Some examples show just part of a configuration or
reference file. Do not replace the whole file with a partial example.
If an edit causes an error, first check the brackets, commas, quotation
marks, and indentation.

= Typst basics: writing and formatting
<typst-basics-writing-and-formatting>
This chapter introduces #strong[standard Typst syntax]. These features
work in ordinary Typst documents as well as in this template. Try the
examples in `content.typ` unless otherwise stated. You do #strong[not]
need a new import for basic markup, spacing, footnotes, or links.

#strong[Key distinction:] Use `config.typ` for document-wide typography,
page layout, paragraph spacing, and numbering. Use the commands in this
chapter for the structure and occasional local formatting of your text.
Excessive manual line breaks or fixed spaces can make an academic
document harder to maintain.

== Text, paragraphs, and line breaks
<text-paragraphs-and-line-breaks>
A normal line break in the #strong[source file] usually remains within
the same paragraph. Leave an #strong[empty line] between paragraphs. Use
a trailing backslash followed by a line break when two lines must stay
in the same paragraph but appear on separate visual lines.

```typst
This sentence continues
on the next source line.

This is a new paragraph.

Address line one \
Address line two
```

#strong[Illustrative result:] The first two source lines form one
paragraph. The empty line starts a separate paragraph. The address
appears on two lines without creating two separate paragraphs.

For an explicit paragraph break, you can write `#parbreak()`. For a
forced line break, the function form is `#linebreak()`. The trailing
backslash is its shorter markup equivalent. Prefer ordinary paragraphs
for running academic text. See the
#doc-link("https://typst.app/docs/reference/model/par/")[Typst paragraph documentation]
for the distinction.
#pagebreak(weak: true)
== Manual page breaks
<manual-page-breaks>
Typst automatically flows text across pages. When a new page is
required, insert `#pagebreak()` between blocks:

```typst
= First Chapter

Chapter text.

#pagebreak()

= Next Chapter

The next chapter starts on a new page.
```
Use `#pagebreak(weak: true)` to avoid an extra blank page
when the current page is already empty.
A manual page break #strong[does not reset page numbering]. Numbering
for preliminary pages and the main text is controlled by
`formatting.page-numbering` in `config.typ`. Avoid using manual page
breaks to imitate the template’s already automated title page,
bibliography, or appendix transitions.

== Horizontal and vertical spacing
<horizontal-and-vertical-spacing>
Use `#h(...)` for #strong[horizontal spacing] within a line and
`#v(...)` for #strong[vertical spacing] between blocks. Typst supports
units such as `pt`, `mm`, and `cm`.

```typst
Left #h(1cm) Right

First block.

#v(12pt)

Second block.
```

#strong[Illustrative result:] `Left` and `Right` are separated by 1 cm.
The second block has an additional 12 pt of space above it.
Actual spacing also depends on the template's paragraph settings.

Use manual spacing sparingly. Set line and paragraph spacing in
`config.typ`, *not* with repeated `#v()` calls. To prevent a line break
between two words, use a non-breaking space (`~`), such as `Figure~1`.

== Headings and document outline
<headings-and-document-outline>
Typst heading levels are indicated by one or more equals signs at the
#strong[start of the line], followed by a space:

```typst
= Introduction

== Research Question

=== Definition of Terms
```

Your template applies the configured heading numbering, sizes, and
list-of-contents depth. You normally do #strong[not] type `1.`, `1.1`,
or `1.1.1` into the heading text yourself. The `=` syntax describes the
structure. Its appearance comes from the template.

#pagebreak(weak: true)
== Emphasis, inline code, and escaping
<emphasis-inline-code-and-escaping>

#guide-label[Live output - standard Typst markup]
#live-example[
  This is *important*, this is _emphasized_, and this is
  #underline[underlined]. An inline file name looks like `config.typ`.
]

Typst markup is similar to Markdown but not identical. An asterisk on
each side means #strong[strong emphasis]. An underscore on each side
means #emph[emphasis] \(usually italic):

```typst
This is *important* and this is _emphasized_.

Use `config.typ` to change the defaults.

A literal hash sign: \#
```

Backticks mark literal code such as a filename. The backslash escapes a
special character such as `#` so Typst does not treat it as an
expression. For special formatting within a sentence, use a function
only when it adds meaning, for example `#underline[Important phrase]`.
Consistent document styling should still come from the template.

== Bulleted, numbered, and term lists
<bulleted-numbered-and-term-lists>

#guide-label[Live output - lists]
#live-example[
  - Literature review
  - Data collection
    - Interviews
    - Survey

  + Define the question
  + Gather evidence
  + Evaluate findings

  / API: Application Programming Interface
  / HTTP: Hypertext Transfer Protocol
]

A hyphen starts a bullet item. A plus sign starts a numbered item.
Indentation nests items. A slash followed by a term and a colon creates
a term list.

```typst
- Literature review
- Data collection
  - Interviews
  - Survey

+ Define the question
+ Gather evidence
+ Evaluate findings

/ API: Application Programming Interface
/ HTTP: Hypertext Transfer Protocol
```

#strong[Illustrative result:] Two bullet items with nested subitems, a
numbered three-step procedure, and a two-entry term-definition list. The
numbered list uses automatic item numbers. Do not manually insert `1.`,
`2.`, or `3.` as text. These lists differ from the automatically generated lists
(contents, figures, tables, abbreviations, and appendices)
configured in `config.typ`.

#pagebreak(weak: true)
== Footnotes and links
<footnotes-and-links>
Typst provides footnotes and hyperlinks without extra packages:

```typst
This observation needs a note#footnote[An explanatory note.].

Read the #link("https://typst.app/docs/")[Typst documentation].
```

#strong[Illustrative result:] A numbered footnote marker is created in
the text, with its note at the foot of the page. The phrase "Typst
documentation" becomes a clickable hyperlink in the PDF. A footnote is
#strong[not a replacement for a proper source citation] when the
academic rules require one.

== Labels and cross-references
<labels-and-cross-references>
Attach a label to a heading and refer to it elsewhere using `@`:

```typst
= Methodology <sec-methodology>

Our methodological approach is described here.

As explained in @sec-methodology, ...
```

Typst resolves the reference automatically. Use the same principle for
figures \(`@fig-architecture`) and tables \(`@tab-evaluation`) created
using the template’s labeled insertion functions. Keep labels short and
unique.

== Formulas and basic math
<formulas-and-basic-math>

Place a mathematical expression between dollar signs (`$`).
A formula without spaces immediately inside the dollar signs
appears inline with the surrounding text. Adding spaces creates
a separate, centered display equation.

For example:

```typst
The formula $a^2 + b^2 = c^2$ is inline.

$ a^2 + b^2 = c^2 $
```

#guide-label[Live output - basic math]
#live-example[
  The formula $a^2 + b^2 = c^2$ is inline.

  $ a^2 + b^2 = c^2 $
]

Typst also supports mathematical functions and symbols, such
as summations, square roots, and fractions.

The following example calculates the sum of the first $n$
positive integers and shows a simple square root:

```typst
$ sum_(i=1)^n i = (n(n+1)) / 2 $

$ sqrt(16) = 4 $
```

#guide-label[Live output - sums and square roots]
#live-example[
  $ sum_(i=1)^n i = (n(n+1)) / 2 $

  $ sqrt(16) = 4 $
]

In math mode, `_` creates a subscript and `^` creates a
superscript. The `sum` symbol represents summation, while
`sqrt(...)` produces a square root. Fractions can be written
using `/`, and parentheses group expressions together.

For more mathematical functions, symbols, and advanced
equations, refer to the
#doc-link("https://typst.app/docs/reference/math/")[Typst math documentation].

== Markup versus template functions
<markup-versus-template-functions>
#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Task], [Standard Typst], [Our template],
  [Write a heading],
  [`= Heading`],
  [Its appearance is set by `config.typ`.],
  [Start a paragraph],
  [Blank line],
  [Paragraph spacing is configured centrally.],
  [Insert a page break],
  [`#pagebreak()`],
  [Major document sections already manage their transitions.],
  [Create a bullet list],
  [`- Item`],
  [No custom helper needed.],
  [Cite a source],
  [`@turing1950` or `#cite(<turing1950>)`],
  [Advanced helpers include `#narrative-cite()` and `#multicite()`.],
  [Insert a figure],
  [`#image(...)`],
  [`#insert-figure()` adds caption, source note, numbering, and list
  integration.],
  [Insert a table],
  [`#table(...)`],
  [`#insert-table()` adds the template’s table conventions.],
  ),
  [Standard Typst and template functions],
)

For further reference, see the official
#doc-link("https://typst.app/docs/reference/syntax/")[Typst syntax overview]
and
#doc-link("https://typst.app/docs/reference/layout/")[Typst layout functions].
The remaining chapters explain our additional template API.

= Configure your paper
<configure-your-paper>
Open `config.typ` in your paper project. This file defines the `config`
dictionary used by the template. Change the values you need, but keep
the required sections and fields in place. The template checks them
when it compiles your document.

== Language and formatting
<language-and-formatting>
```typst
#let config = (
  language: "de", // "de" or "en"
  formatting: (
    paper: "a4",
    margin: 2cm,
    font: ("Arial", "Liberation Sans"),
    font-size: 11pt,
    line-spacing: 1.5,
    paragraph-spacing: 6pt,
    justify: true,
    hyphenate: true,
    heading-sizes: (16pt, 14pt, 11pt),
    heading-numbering: "1.1",
    footnote-size: 10pt,
    // Page and appendix numbering: see Sections 5.3 and 5.6.
  ),
  // Other configuration sections, such as title-page and bibliography.
)
```

This is an #strong[excerpt], not a complete `config.typ` file. Keep the
other settings in your project's configuration, including the nested
page-numbering and appendix-numbering dictionaries. You can change
individual values without rebuilding the configuration from scratch.

#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Setting], [Meaning], [Starter value],
  [`language`],
  [Generated labels and locale \(`"de"` or `"en"`).],
  [`"de"`],
  [`formatting.paper`],
  [Page size.],
  [`"a4"`],
  [`formatting.margin`],
  [Page margins.],
  [`2cm`],
  [`formatting.font`],
  [Preferred font and fallback when the preferred font is unavailable.],
  [`("Arial", "Liberation Sans")`],
  [`formatting.font-size`],
  [Body-text size.],
  [`11pt`],
  [`formatting.line-spacing`],
  [Line-spacing factor used by the template.],
  [`1.5`],
  [`formatting.paragraph-spacing`],
  [Space after paragraphs.],
  [`6pt`],
  [`formatting.justify`],
  [Justified paragraphs.],
  [`true`],
  [`formatting.hyphenate`],
  [Automatic hyphenation.],
  [`true`],
  [`formatting.heading-sizes`],
  [Sizes of heading levels 1–3.],
  [`(16pt, 14pt, 11pt)`],
  [`formatting.heading-numbering`],
  [Heading numbering pattern.],
  [`"1.1"`],
  [`formatting.footnote-size`],
  [Footnote font size.],
  [`10pt`],
  ),
  [Key configuration settings],
)

== Title-page fields
<title-page-fields>
The `title-page` section contains your paper's identifying details. The
following excerpt shows the fields you are most likely to edit:

```typst
title-page: (
  university: "IU Internationale Hochschule",
  faculty: none,
  degree-program: none,
  document-type: "Hausarbeit",
  course: none,
  course-number: none,
  semester: none,
  title: "Title of the paper",
  subtitle: none,
  author: "First Last",
  student-id: none,
  supervisor: none,
  location: none,
  submission-date: datetime.today(),
  logo: none,
),
```

The `university`, `document-type`, `title`, and `author` fields are
required. Optional fields can remain `none`. You can replace
`datetime.today()` with a specific Typst `datetime` if needed. Before
submitting, verify the date and all personal details.

If you are permitted to use a logo, place the image in your project's
`assets/` folder and set the `logo` field, for example:

```typst
logo: image("assets/logo.svg", width: 6cm),
```

No official IU logo is supplied by this starter project.

== Page numbering
<page-numbering>
Page numbering is configured under `formatting.page-numbering` in
`config.typ`:

```typst
page-numbering: (
  front-matter: "I",
  main-matter: "1",
  main-start: 1,
  position: center + bottom,
  show-on-title-page: false,
),
```

#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Setting], [Accepted values / example], [What it changes],
  [`front-matter`],
  [For example, `"I"`, `"i"`, `"1"`, or `none`],
  [Numbering style for preliminary pages \(table of contents and other
  preliminary lists). Typst also supports custom numbering
  patterns/functions. `none` hides the printed number.],
  [`main-matter`],
  [For example, `"1"`, `"I"`, `"i"`, or `none`],
  [Numbering style in the main text, bibliography, and following pages.
  Other valid Typst patterns/functions may be used.],
  [`main-start`],
  [Positive integer, such as `1`],
  [Resets the logical page counter when the main text starts.],
  [`position`],
  [Typst alignment, such as `center + bottom` or `right + bottom`],
  [Positions the printed page number.],
  [`show-on-title-page`],
  [`true` or `false`],
  [The setting is validated but is not currently applied. The title
  page hides its printed number regardless of this value. Keep `false`
  for the current behavior.],
  ),
  [Page numbering configuration],
)

#strong[Example:] With `front-matter: "I"`, `main-matter: "1"`, and
`main-start: 1`, preliminary pages use Roman numerals \(I, II, III, …).
The first page of the main text begins with 1. The physical page count
and the printed logical page number need not match. With
`position: right + bottom`, the printed number moves to the bottom-right
area.

The title page comes before the preliminary lists and still counts as a
page. As a result, the first visible Roman numeral may not be #strong[I].
Check the finished PDF rather than assuming that the table of contents
starts with a particular printed number.

== Automatically generated lists
<preliminary-lists>
The list settings are separate top-level dictionaries in `config.typ`,
#strong[not] members of `formatting.page-numbering`:

```typst
table-of-contents: (
  enabled: true,
  depth: 3,
  include-appendices: false,
),
list-of-figures: (enabled: "auto"),
list-of-tables: (enabled: "auto"),
abbreviation-list: (enabled: true),
list-of-appendices: (enabled: "auto"),
```

#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Section], [Valid `enabled` values], [Exact behavior],
  [`table-of-contents`],
  [`true`, `false`],
  [Show or hide the table of contents. `depth` must be a positive
  integer and controls the deepest heading level shown:
  `1` shows chapters only, `2` also includes sections,
  and `3` includes subsections.
  Set `include-appendices: true` to include main appendices,
  but not their subsections. Defaults to `false`.],
  [`list-of-figures`],
  [`true`, `false`, `"auto"`],
  [`true` shows the list when at least one eligible figure exists.
  `false` hides it. `"auto"` shows it from #strong[three] eligible
  numbered figures onward.],
  [`list-of-tables`],
  [`true`, `false`, `"auto"`],
  [The same rule applies to tables. `"auto"` requires at least
  #strong[three] eligible numbered tables.],
  [`abbreviation-list`],
  [`true`, `false`],
  [Include only abbreviations actually used via `#abbr()`. An empty list
  is suppressed, even when `enabled: true`.],
  [`list-of-appendices`],
  [`true`, `false`, `"auto"`],
  [`true` shows the list when at least one main appendix exists.
  `"auto"` requires #strong[two or more main appendices]. `false`
  hides the list.],
  ),
  [Automatically generated list settings],
)

#strong[Example:] A document with two numbered figures and
`list-of-figures: (enabled: "auto")` will not show a list of figures.
Changing that setting to `true` will show one. An appendix that contains
unnumbered figures does not cause the figure-list threshold to increase.

The table of contents, list of figures, list of tables, and list of
abbreviations appear before the main text. The list of appendices
appears after the bibliography, immediately before the appendices.

These examples use `"auto"` for figure, table, and appendix lists.
Check the actual settings in #strong[your project's] `config.typ` and
adjust them to your needs. Even with `enabled: true`, an empty list is
not printed. The automatic thresholds are template behavior, not
universal academic requirements.

== Source notes
<source-notes>
```typst
source-notes: (
  show-own-work: true,
),
```

If you omit `source:` when calling `insert-figure()` or
`insert-table()`, the template displays an automatic own-work note when
`show-own-work` is `true`. Set it to `false` to hide that automatic note.
A source note you explicitly provide remains visible in either case.

== Appendix numbering
<appendix-numbering>
Set the numbering modes under `formatting.appendices-numbering` in
`config.typ`:

```typst
appendices-numbering: (
  numbering: "A1",
  figures: "per-appendix",
  tables: "per-appendix",
),
```

The figure and table modes are independent:

#(guide.insert-table)(
  table(
  columns: 2,
  align: (col, row) => (left,left,).at(col),
  inset: 6pt,
  [Mode], [Intended effect inside appendices],
  [`"none"`],
  [No appendix figure/table number.],
  [`"per-appendix"`],
  [Use the appendix identifier and a counter within each main
  appendix.],
  [`"continuous"`],
  [Continue the corresponding main-document counter.],
  ),
  [Appendix figure and table numbering modes],
)

The starter uses `"per-appendix"` for both figures and tables. Within
each main appendix, numbering starts again and includes the appendix
identifier. Choose the modes required for your assessment. Unlike the
automatically generated list settings, these modes do not accept
`"auto"`. Check your university's current guidelines or your course
instructions before changing these settings.

= Write and structure your paper
<write-and-structure-your-paper>
Write your paper in `content.typ`. Keep the existing
`#import "project.typ": *` line at the top of the file because it makes
the template functions available. Start your chapters with `=` and use
`==` or `===` for lower heading levels. The template takes care of
heading numbering and formatting, so you do not need to number
chapters manually.

The sample headings in `content.typ` are placeholders. Replace them
with a structure that suits your assessment. The #strong[Typst basics]
chapter above explains headings and other markup in more detail. For
additional features, consult the official
#doc-link("https://typst.app/docs/")[Typst documentation].

= Citations and bibliography
<citations-and-bibliography>
The recommended setup is #strong[Citrus + CSL-JSON + IU style]:

```typst
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.json",
  style: "iu",
),
```

To use APA instead, change `style: "iu"` to `style: "apa"` in
`config.typ`. This also works with the recommended Citrus and CSL-JSON
setup. Other engine and file combinations are supported, but you need
to check the exported metadata and the rendered citations carefully.
The #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf")[Bibliography Guide]
explains the formats and citation behavior in more detail.

Supported bibliography formats:

#(guide.insert-table)(
  table(
  columns: 2,
  align: (col, row) => (left,left,).at(col),
  inset: 6pt,
  [Engine], [Supported bibliography files],
  [`"citrus"`],
  [CSL-JSON \(`.json`), BibLaTeX \(`.bib`)],
  [`"native"`],
  [Hayagriva \(`.yaml`, `.yml`), BibLaTeX \(`.bib`)],
  ),
  [Supported bibliography formats],
)

The starter includes example `.bib` and `.yaml` files alongside
`references.json`. These files are #strong[not kept in sync]. Edit the
file selected in `config.typ` and use citation keys from that file.
The #doc-link(
  "https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf"
)[Bibliography Guide] covers the source types, formats, and output rules.


== Add your first source (CSL-JSON)
<add-your-first-source-csl-json>
By default, your project stores references in `references.json` using
CSL-JSON. Open that file to add a source. Each entry needs a unique `id`
that becomes its citation key in `content.typ`.

The following example shows one book. For other source types, required
fields, and alternative formats, consult the #doc-link(
  "https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf"
)[Bibliography Guide].


This is a #strong[complete JSON example], not Typst markup. If your
`references.json` already contains entries, add the new object inside
the existing outer list and separate adjacent objects with commas:

```json
[
  {
    "id": "examplebook2020",
    "type": "book",
    "title": "Example Book Title",
    "author": [
      { "family": "Example", "given": "Alex" }
    ],
    "issued": { "date-parts": [[2020]] },
    "publisher": "Example Publisher"
  }
]
```

The entry contains #strong[fictitious details] for demonstration only.
Replace them with the verified details of a source you actually used.
Do not invent missing bibliographic information. You can then cite its
`id` in `content.typ`:

```typst
This statement is supported by a source @examplebook2020.
```

A citation key must match the reference `id` exactly, including
capitalization. Save both files, compile `main.typ`, and check the
citation and reference list in the resulting PDF. If you delete an
example entry, remove or replace any citations that use its key.

#strong[Important:] JSON does not allow comments beginning with `//`,
single-quoted strings, or a trailing comma after the final object in a
list. Do not paste Typst code into the JSON file. For `.bib` or `.yaml`
files, the syntax is different. Select the matching engine in
`config.typ`.
For source types and required fields, see the #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf")[Bibliography Guide] and the official #doc-link("https://docs.citationstyles.org/en/stable/specification.html")[CSL specification].

== Standard citations
<ordinary-citations>
Use a key that exists in your bibliography database:

```typst
The question of whether machines can think was explored
in early research @turing1950.

// Equivalent explicit syntax:
The question of whether machines can think was explored
in early research #cite(<turing1950>).
```

The sample database includes the citation key `turing1950`. The `@`
syntax is a concise way to cite a reference in running text. The
`#cite()` function provides the explicit alternative. Both are
standard Typst citation forms and are separate from the template's
advanced helpers.

When using the native engine, you can add a page reference with
`supplement`. Use `p.` for English and `S.` for German:

```typst
// English
#cite(<turing1950>, supplement: [p. 435])

// German
#cite(<turing1950>, supplement: [S. 435])
```

Typst does not translate the supplement text automatically.
For Citrus-specific page handling, see `narrative-cite()` below
and the #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf")[Bibliography Guide].

== Advanced citation helpers: requirements
<advanced-citation-helpers-requirements>
The helpers `narrative-cite()`, `secondary-cite()`, and
`cite-same-author()` require *Citrus + CSL-JSON*. The Citrus utilities
`multicite()`, `nocite()`, and `locator()` are not supported by the
native engine. The starter database contains `turing1950`, `norman2013`,
and `typst-docs`.

Your `content.typ` already imports `project.typ`, so the examples
show only the calls you add to your document. Here,
`narrative-cite()`, `secondary-cite()`, and `cite-same-author()`
use labels such as `<turing1950>`, while `multicite()` and
`nocite()` use string keys such as `"turing1950"`.

See the #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf")[Bibliography Guide] for details.

== Narrative citations and page ranges
<narrative-citations-and-page-ranges>

#guide-label[Live output - narrative citation (US English)]
#live-example[
  Without page number: #(guide.narrative-cite)(<demo-turing1950>).

  Single page: #(guide.narrative-cite)(<demo-turing1950>, page: 435).

  Page range: #(guide.narrative-cite)(<demo-turing1950>, page: "435–436").
]

#strong[Purpose:] Put the author's name in the sentence instead of the
entire citation in parentheses.

```typst
#narrative-cite(<turing1950>)
#narrative-cite(<turing1950>, page: 435)
#narrative-cite(<turing1950>, page: "435–436")
```

#strong[Illustrative result \(English):] `Turing (1950)`,
`Turing (1950, p. 435)`, `Turing (1950, pp. 435–436)`.

#strong[Illustrative result \(German):] `Turing (1950)`,
`Turing (1950, S. 435)`, `Turing (1950, S. 435–436)`.

The `page:` argument works in both languages. The configured language
determines whether the page prefix is `p.`, `pp.`, or `S.`. For another
kind of locator, use `location: [Chapter 3]` or the equivalent German
text. Supply either `page:` or `location:`, not both. The selected
citation style can affect the final punctuation.

== Secondary citations \(`secondary-cite`)
<secondary-citations-secondary-cite>

#guide-label[Live output - secondary citation]
#live-example[
  #(guide.secondary-cite)(
    "Earlier Researcher", 1901, <demo-turing1950>, page: 435,
  )
]
#technical-note[
  "Earlier Researcher" and the year 1901 are fictional.
  This example demonstrates how to format a secondary citation,
  not a real relationship between sources.
]

#strong[Purpose:] Cite an original work known only through a secondary source you read. Prefer the original where possible and use secondary citations only when justified. Only the consulted source appears in the bibliography.

```typst
// Synthetic formatting example: not a factual source relationship.
#secondary-cite(
  "Earlier Researcher",
  1901,
  <turing1950>,
  page: 435,
)

// Mention the original author as part of the sentence.
#secondary-cite(
  "Earlier Researcher",
  1901,
  <turing1950>,
  page: 435,
  narrative: true,
)
```

#strong[Illustrative result \(English):]
`(Earlier Researcher, 1901, as cited in Turing, 1950, p. 435)`.
The narrative form is
`Earlier Researcher (1901, as cited in Turing, 1950, p. 435)`.

#strong[Illustrative result \(German):]
`(Earlier Researcher, 1901, zitiert nach Turing, 1950, S. 435)`.

Parameters: `original-author` \(name as text/content), `original-year`
\(year), and `secondary-key` \(label in the CSL-JSON database). Optional
`page:`, `location:`, and `narrative: true`. The example is
#strong[synthetic] and should not be copied as a genuine attribution of
Turing’s paper.

== Multiple publications by the same author \(`cite-same-author`)
<multiple-publications-by-the-same-author-cite-same-author>

#guide-label[Live output - same-author citation]
#live-example[
  #(guide.cite-same-author)((
    <iuReed2019>, <iuReed2021A>, <iuReed2021B>,
  ))
]

#strong[Purpose:] Combine two or more works whose CSL-JSON author lists
are #strong[identical] into a single author–years citation. The helper
orders works by year, removes duplicate keys, and registers every cited
work.

```typst
// Example IDs from the guide's database, not the basic starter.
#cite-same-author((
  <iuReed2019>,
  <iuReed2021A>,
  <iuReed2021B>,
))
```

#strong[Illustrative result:] `(Reed, 2019, 2021a, 2021b)` — actual
author spelling, year suffixes, and punctuation follow the reference
data and citation state.

Pass the citation keys as an array. This requires two pairs of
parentheses: the outer pair belongs to the function call, and the
inner pair contains the citation keys. The three example keys come
from this User Guide's bibliography, not the basic starter database.
The works attributed to Emma Reed and published by Example Press
are fictional test records, not verified publications. Replace them
with keys for works with identical author lists in your own
`references.json`. The helper rejects works with different author
lists.

== Several different sources in one citation \(`multicite`)
<several-different-sources-in-one-citation-multicite>

#guide-label[Live output - grouped citation]
#live-example[
  #(guide.multicite)("demo-turing1950", "demo-norman2013")
]

#strong[Purpose:] Cite multiple distinct works at the same place in your
text, letting Citrus produce a combined citation according to the
selected CSL style.

```typst
#multicite("turing1950", "norman2013")

// Add a page supplement for one cited source.
#multicite(
  (key: "turing1950", supplement: [p. 435]),
  "norman2013",
)
```

#strong[Illustrative result:] A single grouped citation, for example
`(Norman, 2013; Turing, 1950)`, containing both works. The order,
separators, and exact formatting depend on the selected CSL style.
Unlike `cite-same-author()`, the works #strong[do not] need to have
identical authors.

`multicite()` accepts string keys or dictionaries with `key` and
`supplement`. It can also accept a reference-content block such as
`#multicite[@turing1950 @norman2013]`.

#pagebreak(weak: true)
== Register sources without an in-text citation \(`nocite`)
<register-sources-without-an-in-text-citation-nocite>
Use `nocite()` only if you intentionally need an entry in the
bibliography without a visible citation. The exact academic
permissibility depends on your assignment.

```typst
#nocite("typst-docs")
// #nocite("*") // Include all reference entries (when appropriate).
```

== Structured locators \(`locator`)
<structured-locators-locator>
For Citrus citation supplements, `locator()` identifies a locator type
beyond a plain page number. For example:

```typst
#cite(<norman2013>, supplement: locator("chapter", "5"))
```

The supported locator labels and their rendered names depend on Citrus
and the selected CSL style.

== Block quotations \(`block-quote`)
<block-quotations-block-quote>
The `block-quote()` helper indents longer quotations by 1.27 cm.
Unlike the advanced citation helpers above, it can also be used with
the native bibliography engine. It #strong[does not add a citation for
you], so include one where appropriate.

```typst
#block-quote[
  Insert a verbatim quotation from a source you have consulted.
  // Add a citation with the exact page or other locator.
]
```

The text in this example is a placeholder, not an actual quotation.
Replace it with the verified wording of a source you have consulted,
and include an appropriate citation with a precise locator before
using it in an academic paper.

All rendered outputs above are #strong[illustrations], not
pixel-identical screenshots from a compiled example. Verify the final
document output against the citation guidelines applicable to your
assessment.

= Abbreviations
<abbreviations>
Define abbreviations in `abbreviations.typ`, then use the `abbr()`
helper in your main text. The template expands an abbreviation on its
first use and shows only the short form on later uses.

#guide-label[Live output - first and later use]
#live-example[
  The term #(guide.abbr)("api") refers to an interface between
  programs. The abbreviation #(guide.abbr)("api") is used again
  later. Communication can use #(guide.abbr)("http").
]

Add entries to the dictionary in `abbreviations.typ`:

```typst
#let abbreviations = (
  api: (
    short: "API",
    long: "Application Programming Interface",
  ),
  http: (
    short: "HTTP",
    long: "Hypertext Transfer Protocol",
  ),
)
```

Then refer to their keys in `content.typ`:

```typst
The term #abbr("api") refers to an interface between
programs. The abbreviation #abbr("api") is used again
later. Communication can use #abbr("http").
```

On first use, `#abbr("api")` produces "Application Programming
Interface (API)". Later uses produce "API". You can override this
behavior with `#abbr("api", full: true)` to show the long and short
forms together, or `#abbr("api", full: false)` to show only the short
form. Both overrides still register the abbreviation as used.

Only entries used through `abbr()` appear in the abbreviation list.
They are listed once and sorted alphabetically by their short forms.
An unused definition does not appear in the list. If no abbreviations
are used, the list is omitted. You can also disable the list through
`abbreviation-list.enabled` in `config.typ`.

= Figures and tables
<figures-and-tables>
The template API adds consistent titles, numbering, optional notes,
source lines, and list registration to regular Typst content. The
starter's `content.typ` already imports `project.typ`, so you can use
these helpers there without adding another import.

== Insert a figure
<insert-a-figure>

#guide-label[Live output - the actual figure component]
#(guide.insert-figure)(
  rect(
    width: 9cm,
    height: 2.3cm,
    fill: rgb("#F3F8FA"),
    stroke: 0.8pt + rgb("#91B4BC"),
    radius: 4pt,
  )[
    #align(center)[
      #v(16pt)
      *Input* #h(8pt) → #h(8pt) *Processing* #h(8pt) → #h(8pt) *Output*
    ]
  ],
  title: [Example research workflow],
  note: [This diagram is constructed directly in Typst.],
  label: <guide-workflow>,
)

The live output above shows a diagram created directly in Typst.
The following example demonstrates how to insert an existing image file.

```typst
#insert-figure(
  image("assets/diagram.png", width: 8cm),
  title: [System architecture],
  note: [Simplified conceptual view.],
  label: <fig-architecture>,
)
```

Place the image file in `assets/` or adjust the path to match its
location. When `source-notes.show-own-work` is `true`, the template adds
an own-work note if you do not supply a source. For material based on
another work, add an explicit source note instead:

```typst
source: [Adapted from Smith (2024, p. 12).],
```

The `source:` argument controls the note displayed below the figure.
It does #strong[not replace a required citation or bibliography entry].
The example name and year are placeholders. Use verified source
details and the citation format required by your assessment.

You can refer to a labeled figure with Typst’s reference syntax, for
example `@fig-architecture`.
#pagebreak(weak: true)
== Insert a table
<insert-a-table>

#guide-label[Live output - the actual table component]
#(guide.insert-table)(
  table(
    columns: (1fr, 1fr),
    inset: 7pt,
    [Component], [Description],
    [Configuration], [Project-specific settings],
    [Template], [Shared document layout],
    [Bibliography], [Reference database],
  ),
  [Components of a Typst project],
  note: [A compact table produced through insert-table().],
  label: <tab-evaluation>,
)

#block(breakable: false)[
```typst
#insert-table(
  table(
    columns: (1fr, 1fr),
    inset: 7pt,
    [Component], [Description],
    [Configuration], [Project-specific settings],
    [Template], [Shared document layout],
    [Bibliography], [Reference database],
  ),
  [Components of a Typst project],
  note: [A compact table produced through insert-table().],
  label: <tab-evaluation>,
)
```
]

By default, `border-style: "all"` keeps the native table grid. Use
`border-style: "horizontal"` when you want only the separators
#strong[between rows], without an outer border or vertical lines:

```typst
#insert-table(
  table(
    columns: (3cm, 3cm),
    align: left,
    [Criterion], [Result],
    [Accuracy], [High],
    [Cost], [Low],
  ),
  [Evaluation summary],
  border-style: "horizontal",
)
```


#guide-label[Live output - horizontal table borders]
#(guide.insert-table)(
  table(
    columns: (3cm, 3cm),
    align: left,
    [Criterion], [Result],
    [Accuracy], [High],
    [Cost], [Low],
  ),
  [Evaluation summary],
  border-style: "horizontal",
)


To align text inside a table, use Typst's native `align:` argument,
such as `align: (left, right)` for two columns. This changes the
#strong[cell content], not the table's position on the page. The
`border-style:` argument controls the visible grid independently. If
your installed version does not accept an option shown here, check the
repository README for installation and update instructions.

Pass the native Typst table and its title as the first two arguments to
`insert-table()`. You can also provide `source:`, `note:`, and `label:`.
The automatic own-work note follows `source-notes.show-own-work` in
`config.typ`, just as it does for figures.

Use `@tab-evaluation` to cross-reference the table. For actual
submissions, confirm that the selected caption style and supporting
notes meet your course’s rules.

= Appendices
<appendices>
Place supplementary material in `appendices.typ`. The starter includes
an example that is commented out, so a new paper has no appendix until
you add one.

```typst
#import "project.typ": (
  insert-appendix,
  insert-appendix-section,
)

#insert-appendix(
  [Research Materials],
  label: <app-research>,
  intro: [A brief introduction to the supplementary materials.],
)[
  #insert-appendix-section(
    [Questionnaire],
    label: <app-questionnaire>,
  )[
    Questionnaire content goes here.
  ]
]
```

Use `insert-appendix()` for each main appendix and
`insert-appendix-section()` for any sections within it. Each main
appendix starts on a new page. Without an `intro:` argument, the first
section can follow its main appendix heading on the same page. If you
provide `intro:`, the first section starts on a new page. Additional
sections also start on new pages.

The `formatting.appendices-numbering` settings in `config.typ` control
the numbering of appendices and their figures and tables. Depending on
your chosen pattern, the headings might read "Appendix A: Research
Materials" and "Appendix A1: Questionnaire". The actual prefixes
follow the document language.

The appendix list is controlled by `list-of-appendices.enabled` in
`config.typ`. With `enabled: "auto"`, it appears when there are at
least two #strong[main appendices]. Sections within an appendix do not
count toward that threshold. Set `enabled: true` to show the list when
at least one main appendix exists, or `enabled: false` to hide it.

Main appendices can also appear in the table of contents.
Set `table-of-contents.include-appendices` to `true`
to enable this behavior. Appendix subsections are excluded.

This setting is independent of `list-of-appendices.enabled`.
If omitted or set to `false`, main appendices are not included
in the table of contents.

= Save, update, and reuse your work
<save-update-and-reuse-your-work>
Each paper has its own folder, configuration, content, and references.
You can work on several papers independently while using the same
installed template library. To create another paper, open a terminal
in the folder where you want to create it and use the appropriate
command:

```bash
typst init @preview/academic-iu:1.0.1 another-paper
```

For a locally installed package, use:

```bash
typst init @local/academic-iu:1.0.1 another-paper
```

Both commands create a new `another-paper` folder. The `@preview`
command requires a published Universe package. The `@local` command
requires the package to have been installed on your computer first.

Keep a backup of the #strong[entire paper folder], including its
`.typ` files, selected bibliography file, and any images or other
assets. A generated PDF is useful for reviewing or submitting your
work, but it does not replace the editable sources. Someone opening
your project on another computer also needs the corresponding template
package to compile it.

The import in `project.typ` selects the package and version used by
your paper. A project using `@preview` stays on the published version
specified there until you deliberately change the import. After
switching versions, compile the paper again and check the result.

For an `@local` package, update your cloned source repository with
`git pull`, or download and extract the latest source ZIP. Then rerun
`install.sh` or `install.ps1` from the updated repository folder.
This updates the locally installed package. Existing papers that
import the same `@local` package name and version will use the updated
library code when you compile them again. The installer does
#strong[not] overwrite their project files, including `project.typ`.
Papers importing other versions remain unaffected.

Before updating a paper you need to submit, keep its previous PDF for
comparison. After rebuilding, review page breaks, citations, headings,
figure and table captions, and the reference list. See the repository
README for full installation and update instructions.

= Localization and document output
<localization-and-document-output>
Setting `language: "de"` selects German generated terms and date
formatting. Setting `language: "en"` selects US-English generated terms
and formatting. This covers labels such as source notes, appendix
headings, and figure/table prefixes. It does #strong[not] translate your
chapter headings, bibliography data, or title-page values.


For example, German figure captions use the abbreviation `Abb.` instead of the English `Figure`.
Automatic own-work source notes are localized to the configured language.

If you switch languages, update `document-type`, your chapter titles,
quotation conventions, and the substantive content as appropriate. Check
the output PDF again.

= Troubleshooting and quality checks
<troubleshooting-and-quality-checks>
#(guide.insert-table)(
  table(
  columns: (0.5fr, 1fr, 1.3fr),
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Symptom], [Likely cause], [What to check],
  [Package not found],
  [The `@preview` version is unavailable, or the `@local` package is
  missing or has a different name or version.],
  [Check the import in `project.typ`. For `@local`, rerun the installer.
  For `@preview`, check that the specified version is published.
  Restart Tinymist if the command-line build works.],
  [JSON parse error],
  [The selected JSON reference file is empty or invalid.],
  [Check the file selected in `config.typ`, validate its JSON syntax,
  and compile again.],
  [Unknown citation key],
  [The citation key is missing from the selected reference file.],
  [Check the spelling of the key and the bibliography file selected
  in `config.typ`.],
  [Advanced citation helper error],
  [A different bibliography engine or an unsupported file format
  is selected.],
  [Use Citrus with CSL-JSON for the advanced citation helpers, or
  switch to standard citations.],
  [Missing font],
  [The configured font is not available.],
  [Install the required font or choose an available one in
  `formatting.font`. Check the resulting layout.],
  [Unwanted logo],
  [A logo is configured for the title page.],
  [Set `logo: none` under `title-page` in `config.typ`.],
  [No abbreviation list],
  [No abbreviation has been used through `#abbr()`, or the list is
  disabled.],
  [Use `#abbr()` with a defined key and check
  `abbreviation-list.enabled`.],
  [No appendix list],
  [The list is disabled or the automatic threshold has not been met.],
  [Check `list-of-appendices.enabled`. In `"auto"` mode, at least two
  main appendices are needed.],
  [Unexpected appendix figure or table numbers],
  [A different appendix numbering mode is configured.],
  [Check `formatting.appendices-numbering` in `config.typ`.],
  [Unexpected argument in a template helper],
  [The installed package does not support the option being used.],
  [Check the package version in `project.typ` and update the local
  installation if necessary.],
  ),
  [Common problems and solutions],
)

When an error appears, start with the #strong[first relevant message]
in the terminal or your editor's Problems panel. It often identifies
a file and line number. Open that location and check the surrounding
code. A missing bracket or comma may be on the previous line.

Save your changes and compile `main.typ` from the paper folder. If
Tinymist reports unresolved labels while `content.typ` is open,
open `main.typ` or select it as the main document using *Pin Main*.
Before exporting through the VS Code Command Palette, make sure
`main.typ` is the active file.

Changes to the source repository do not automatically update an
installed `@local` package. If your paper does not reflect a template
change, rerun the installer and compile again. If you use `@preview`,
check the package version referenced in `project.typ` instead.

Before submitting, review the title page, dates, page numbers,
spacing, page breaks, figures, tables, source notes, citations,
reference list, and accessibility. Check the requirements for your
assessment. A successful build does #strong[not] guarantee compliance
with academic or institutional guidelines.

= Further reading
<further-reading>
- #doc-link("https://typst.app/docs/")[Official Typst documentation] —
  language, markup, and CLI reference.
- Repository README in
  #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.md")[English]
  and
  #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.de.md")[German]
  — setup, installation, and updates. New paper projects also include
  their own short README in both languages.
- Bibliography Guide in
  #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf")[English]
  and
  #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf")[German]
  — source data, citation methods, file formats, and bibliography output.
- #doc-link("https://github.com/BeaverBytes/academic-template/tree/main/demo")[Demo project]
  — an example paper showing the template's features and finished layout.
- The current IU academic-writing and citation guidelines provided by
  your institution — authoritative submission requirements.

#line(length: 100%, stroke: 0.5pt)

#emph[Academic Template — User Guide · Package version 1.0.1.]


// The bibliography is generated by the actual template implementation.
#(guide.render-bibliography)()

// Appendix example: shares the main-document figure/table counters.
#(guide.render-appendices)[
  #(guide.insert-appendix)(
    [Documentation examples],
    label: <guide-appendix>,
  )[
    This appendix is produced by the academic template itself. The
    guide's configuration uses per-appendix numbering for appendix tables
    and figures.

    #(guide.insert-appendix-section)(
      [Additional sample table],
      label: <guide-appendix-table>,
    )[
      #(guide.insert-table)(
        table(
          columns: (1fr, 1fr),
          inset: 6pt,
          [Setting], [Value],
          [Figures], [`"per-appendix"`],
          [Tables], [`"per-appendix"`],
        ),
        [Appendix numbering configuration],
      )
    ]
  ]
]
