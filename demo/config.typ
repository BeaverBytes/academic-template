/*
 * ============================================================
 * DOCUMENT CONFIGURATION
 * ============================================================
 *
 * Project-specific settings for a new academic paper.
 * Edit this file for each assignment.
 *
 * Required title page fields: university, document-type,
 * title, and author. Optional fields can be set to none.
 * ============================================================
 */

#let config = (

  // ==========================================================
  // GENERAL
  // ==========================================================

  // English demo. The submission date is fixed for reproducible output.
  // Document language: "de" or "en".
  language: "en",


  // ==========================================================
  // FORMATTING
  // ==========================================================

  formatting: (

    // Page
    paper: "a4",
    margin: 2cm,

    // Body text
    font: "Arial",
    font-size: 11pt,
    line-spacing: 1.5,
    paragraph-spacing: 6pt,
    justify: true,
    hyphenate: true,

    // Headings (levels 1–3)
    heading-sizes: (
      16pt,
      14pt,
      11pt,
    ),
    heading-numbering: "1.1",

    // Footnotes
    footnote-size: 10pt,

    // Page numbering
    page-numbering: (
      front-matter: "I",
      main-matter: "1",
      main-start: 1,
      position: center + bottom,
      show-on-title-page: false,
    ),

    // Appendix numbering
    // Figure/table modes: "none", "per-appendix", "continuous".
    appendices-numbering: (
      numbering: "A1",
      figures: "continuous",
      tables: "continuous",
    ),

  ),


  // ==========================================================
  // TITLE PAGE
  // ==========================================================

  title-page: (

    // University
    university: "Demo University",
    faculty: none,
    degree-program: "Computer Science - Bachelor of Science",

    // Assignment
    document-type: "Seminar Paper",
    course: "Academic Writing",
    course-number: none,
    semester: none,

    // Title
    title: "Structure and Traceability in Academic Documents",
    subtitle: "Sources, Citations, Visuals, and Document Navigation",

    // Author
    author: "Beaver Bytes",
    student-id: "ABC12345",

    // Supervisor
    supervisor: none,

    // Submission
    location: none,
    submission-date: datetime(year: 2026, month: 11, day: 15),

    // Set to image("assets/logo.svg", width: 6cm) once added.
    logo: image(
      "assets/beaverbytes-logo.svg",
      width: 6cm,
    ),
  ),


  // ==========================================================
  // DIRECTORIES
  // ==========================================================

  table-of-contents: (
    enabled: true,
    depth: 3,
  ),

  list-of-figures: (
    enabled: "auto",
  ),

  list-of-tables: (
    enabled: "auto",
  ),

  abbreviation-list: (
    enabled: true,
  ),

  list-of-appendices: (
    enabled: "auto",
  ),


  // ==========================================================
  // SOURCE NOTES
  // ==========================================================

  // Explicit source notes are always displayed.
  source-notes: (
    show-own-work: true,
  ),


  // ==========================================================
  // BIBLIOGRAPHY
  // ==========================================================

  // Supported file/engine combinations:
  // - "citrus" + .json or .bib
  // - "native" + .yaml, .yml, or .bib
  // Advanced citation helpers require Citrus + CSL-JSON.
  bibliography: (
    enabled: true,
    engine: "citrus",
    file: "references.json",
    style: "iu",
  ),

)
