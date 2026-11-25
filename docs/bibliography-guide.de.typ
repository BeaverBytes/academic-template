/*
 * ==================================================================
 * ACADEMIC TEMPLATE - BIBLIOGRAPHY GUIDE (DE)
 * ==================================================================
 * Source of truth: current template implementation, CSL-JSON,
 * BibLaTeX and Hayagriva specifications. Technical identifiers
 * remain in their original language; explanatory prose is German.
 *
 * Store as docs/bibliography-guide.de.typ in the repository,
 * alongside docs/references.json (template/ is one level above).
 * Compile from repository root: typst compile docs/bibliography-guide.de.typ
 * ==================================================================
 */

#import "../template/lib.typ": make-document

#let guide-config = (
  language: "de",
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
    document-type: "Dokumentation",
    course: none,
    course-number: none,
    semester: none,
    title: "Literaturleitfaden",
    subtitle: [
      CSL-JSON · BibLaTeX · Hayagriva
      #linebreak()
      Deutsch | Version 1.0.0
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
  Dieser Literaturleitfaden dokumentiert das unabhängige Typst-Paket
  `iu-academic-template`. Er ist keine Veröffentlichung der IU
  Internationalen Hochschule. Für wissenschaftliche Arbeiten sind
  die jeweils geltenden Zitier- und Gestaltungsrichtlinien sowie die
  konkreten Prüfungsvorgaben maßgeblich.

  Die Beispiele dieses Leitfadens sind - mit Ausnahme des ausdrücklich
  gekennzeichneten Turing-Artikels - #strong[fiktiv]. Namen, Titel,
  Verlage und `example.org`-Adressen dienen ausschließlich der Erklärung
  und sind keine Quellen, die du in eine wissenschaftliche Arbeit übernehmen
  solltest. Keine bibliografischen Informationen erfinden.
]

= Einstieg: So verwaltest du Literatur
<getting-started>

Das Template trennt deine wissenschaftliche Arbeit von ihren Literaturdaten.
Du schreibst den Text in `content.typ`, stellst das Literaturverzeichnis in
`config.typ` ein und speicherst die Quellen in einer eigenen Datei, etwa
`references.json`. Die Einträge erscheinen nach dem verwendeten Zitierstil
im automatisch erzeugten Literaturverzeichnis.

Für den Einstieg reicht meistens #strong[CSL-JSON mit Citrus]. Das ist die
Standardeinstellung des Starters. Dieser Leitfaden erklärt außerdem die
Alternativen #strong[BibLaTeX] und #strong[Hayagriva YAML]. Er dient als
Nachschlagewerk. Du musst die einzelnen Quellenarten nicht auswendig kennen.

#note[
  #strong[Welche Quellen eignen sich?]

  Nicht jede Quelle, die sich in Zotero oder einer
  Literaturdatei erfassen lässt, eignet sich für eine
  wissenschaftliche Arbeit. Entscheidend sind die
  Fragestellung, die Qualität und Nachprüfbarkeit
  der Quelle sowie die geltenden Prüfungsvorgaben.

  Auch nichtwissenschaftliche Materialien können als
  Untersuchungsgegenstand relevant sein. Sie ersetzen
  jedoch nicht ohne Weiteres wissenschaftliche Fachliteratur.

  Eine technisch korrekte Quellenangabe allein macht
  eine Quelle noch nicht wissenschaftlich geeignet.
]

== In fünf Schritten zur ersten eigenen Quelle
<first-reference>
+ Öffne die `references.json` im Ordner deiner Arbeit.
+ Prüfe, welcher Quellentyp vorliegt: Buch, Artikel, Webseite usw.
+ Ergänze einen Datensatz mit einer eindeutigen `id`, passendem `type`
  und den tatsächlich belegbaren Metadaten.
+ Verwende denselben Schlüssel in `content.typ`, zum Beispiel
  `#cite(<turing1950>)` oder `@turing1950`.
+ Speichere die Dateien, kompiliere `main.typ` und prüfe sowohl
  den Kurzbeleg im Text als auch den Eintrag im Literaturverzeichnis.

#pagebreak(weak: true)
== Engine, Format und Zitierstil sind drei verschiedene Dinge
<engines-formats>

Die `engine` bestimmt, welches System die Literaturdaten verarbeitet
(`"citrus"` oder `"native"`). Über `file` wählst du die Literaturdatei
und damit ihr Datenformat (`.json`, `.bib` oder `.yaml`).
Mit `style` legst du fest, wie Kurzbelege und Literaturverzeichnis
formatiert werden (`"iu"` oder `"apa"`). Welche Kombinationen das
Template unterstützt, zeigt Tabelle 1.

#(guide.insert-table)(
  table(
    columns: (22%, 22%, 25%, 31%), inset: 5pt,
    [*Engine*], [*Datei*], [*Stilwahl*], [*Besonderheiten*],
    [`"citrus"`], [`.json`], [`"iu"` / `"apa"`],
    [Standard; erweiterte Zitationsfunktionen verfügbar],
    [`"citrus"`], [`.bib`], [`"iu"` / `"apa"`],
    [Literaturverarbeitung möglich; nicht sämtliche Spezialhilfen],
    [`"native"`], [`.yaml` / `.yml`], [`"iu"` / `"apa"`],
    [Typst-eigene Literaturverarbeitung],
    [`"native"`], [`.bib`], [`"iu"` / `"apa"`],
    [Typst-eigene Literaturverarbeitung],
  ),
  [Unterstützte Kombinationen in Academic Template],
)

Der Stil `"iu"` verwendet die mitgelieferte IU-orientierte CSL-Datei.
Der Stil `"apa"` wählt die entsprechende APA-Formatierung.
#strong[Ein funktionierender Stil ersetzt keine manuelle Prüfung der
aktuellen Prüfungsanforderungen.] Speziell bei seltenen Quellentypen
können die Darstellungen zwischen Engines variieren.

== Die Standardkonfiguration
<standard-config>

In `config.typ` ist diese Einstellung vorgesehen:

```typst
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.json",
  style: "iu",
),
```

Die Einstellung `file` muss exakt zur tatsächlich verwendeten
Literaturdatei passen. Die folgenden Beispiele zeigen alternative
Konfigurationen. Wenn du eine davon verwenden möchtest, ersetze
die bestehende `bibliography`-Konfiguration in `config.typ`,
statt eine zusätzliche anzulegen.

```typst
// BibLaTeX mit Citrus
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.bib",
  style: "iu",
),

// Hayagriva mit nativer Typst-Literaturverarbeitung
bibliography: (
  enabled: true,
  engine: "native",
  file: "references.yaml",
  style: "iu",
),
```

#note[
  #strong[Wichtig:] Die Dateiformate `.json`, `.bib` und `.yaml`
  sind nicht austauschbar. Die Starterdateien werden nicht automatisch
  synchronisiert. Pflege eine maßgebliche Literaturdatei.
]
== Literaturverwaltung mit Zotero
<zotero>

Du musst die Einträge in `references.json` nicht von Hand schreiben.
Mit #doc-link("https://www.zotero.org/")[Zotero] kannst du wissenschaftliche
Quellen sammeln, ihre bibliografischen Angaben verwalten und sie als
#strong[CSL-JSON-Datei] exportieren. Diese Datei kann unser Template direkt
mit der Standardeinstellung #strong[Citrus + CSL-JSON] verwenden.

Es gibt zwei Wege: einen #strong[manuellen Export ohne Erweiterung] und
einen #strong[automatisch aktualisierten Export mit Better BibTeX].
Zotero übernimmt dabei die Verwaltung der Literaturdaten; das Template
übernimmt die Quellenbelege und das Literaturverzeichnis nach dem
gewählten Zitierstil.

=== Quellen in Zotero vorbereiten

+ Installiere Zotero von der offiziellen Website. Der optionale
  Zotero Connector für deinen Browser erleichtert das Übernehmen von
  Quellen aus Bibliothekskatalogen und wissenschaftlichen Datenbanken.
+ Lege für deine wissenschaftliche Arbeit am besten eine eigene
  #strong[Sammlung] an, beispielsweise „Hausarbeit Psychologie“.
+ Füge deine Quellen hinzu, etwa über eine DOI, eine ISBN oder den
  Zotero Connector. Du kannst Angaben auch manuell erfassen.
+ Öffne jeden Eintrag und kontrolliere insbesondere #strong[Quellenart,
  Autor:innen, Titel, Veröffentlichungsdatum, Verlag oder Zeitschrift,
  Jahrgang, Heft, Seitenbereich und DOI]. Korrigiere unvollständige oder
  fehlerhaft übernommene Informationen direkt in Zotero.

#note[
  #strong[Wichtig:] Ein automatisch importierter Datensatz ist nicht
  zwingend vollständig oder richtig. Verwende für wissenschaftliche
  Arbeiten nur überprüfte Literaturangaben. Fehlende Angaben dürfen
  nicht erfunden werden.
]

=== Möglichkeit 1: CSL-JSON ohne Erweiterung exportieren

Für einen gelegentlichen Export reicht Zotero selbst aus:

+ Klicke in Zotero mit der rechten Maustaste auf die Sammlung deiner
  Arbeit und wähle #emph[Sammlung exportieren …] (beziehungsweise
  #emph[Export Collection …]).
+ Wähle als Exportformat #strong[CSL JSON].
+ Speichere die Datei als `references.json` #strong[im Hauptordner deiner
  wissenschaftlichen Arbeit] - dort, wo auch `config.typ` und
  `main.typ` liegen.
+ Prüfe, dass in `config.typ` weiterhin die richtige Datei und Engine
  ausgewählt sind.
+ Öffne die exportierte `references.json` und prüfe die `id` eines
  Eintrags. Verwende genau diesen Schlüssel beim Zitieren in
  `content.typ`.

Die passende Bibliografiekonfiguration in `config.typ` lautet:

```typst
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.json",
  style: "iu",
),
```

Dieser Export ist eine #strong[Momentaufnahme]. Wenn du in Zotero
Quellen hinzufügst, entfernst oder korrigierst, musst du die Datei
erneut exportieren.

#note[
  #strong[Achtung beim ersten Export:] Das Starterprojekt enthält
  bereits eine Beispiel-`references.json`. Sichere sie vor dem
  Überschreiben, falls du die Beispiele behalten möchtest. Wenn du
  sie durch deinen Zotero-Export ersetzt, musst du auch die bisherigen
  Beispielzitate in `content.typ` anpassen: Ein Zitierschlüssel
  funktioniert nur, wenn er in der aktuell ausgewählten
  Literaturdatei vorhanden ist.
]

#pagebreak(weak: true)
=== Möglichkeit 2: Automatischer Export mit Better BibTeX

Für längere Arbeiten ist die kostenlose Zotero-Erweiterung
#doc-link("https://retorque.re/zotero-better-bibtex/")[Better BibTeX]
praktisch. Sie kann die CSL-JSON-Datei nach Änderungen in deiner
Zotero-Sammlung automatisch neu erzeugen und unterstützt die
Verwaltung eindeutiger, möglichst stabiler Zitierschlüssel.

+ Lade die zur installierten Zotero-Version passende Erweiterung
  über die #doc-link("https://retorque.re/zotero-better-bibtex/installation/")[offizielle
  Installationsanleitung] herunter. Die heruntergeladene Datei hat
  die Endung `.xpi`.
+ Öffne in Zotero #emph[Werkzeuge > Plugins] beziehungsweise
  #emph[Tools > Plugins] und installiere die `.xpi`-Datei über die
  dort angebotene Funktion zur Installation aus einer Datei.
+ Klicke anschließend mit der rechten Maustaste auf die Sammlung
  deiner Arbeit und wähle #emph[Sammlung exportieren …].
+ Wähle diesmal #strong[Better CSL JSON] als Format - nicht
  #emph[Better BibTeX] oder #emph[Better CSL YAML].
+ Aktiviere die Option #strong[Keep updated] beziehungsweise
  #strong[Aktualisiert halten].
+ Speichere den Export als `references.json` in deinem
  Projektordner. Vergewissere dich, dass die bisherige Datei bei
  Bedarf gesichert wurde.

Wenn du einen Eintrag in der exportierten Sammlung änderst oder
hinzufügst, aktualisiert Better BibTeX die Datei automatisch,
#strong[solange Zotero auf deinem Computer läuft]. Die Aktualisierung
kann kurz verzögert erfolgen. Im lokalen Typst-Projekt werden diese
Änderungen beim nächsten Kompilieren berücksichtigt; mit
`typst watch main.typ` wird das PDF nach einer Dateiänderung
automatisch neu erstellt.

#note[
  #strong[Die Daten bleiben in Zotero maßgeblich.] Bearbeite eine
  automatisch exportierte `references.json` nicht dauerhaft von Hand:
  Die nächste Synchronisierung kann solche Änderungen überschreiben.
  Ändere bibliografische Angaben deshalb in Zotero und kontrolliere
  anschließend den neuen Export.
]

=== Zitierschlüssel: Welche Kennung kommt in den Text?

Jeder CSL-JSON-Eintrag hat einen Schlüssel im Feld `id`. Das folgende
#strong[vereinfachte, fiktive Beispiel] zeigt die Datenstruktur:

```json
[
  {
    "id": "beispielbuch2024",
    "type": "book",
    "title": "Grundlagen wissenschaftlichen Arbeitens",
    "author": [
      { "family": "Beispiel", "given": "Mara" }
    ],
    "issued": { "date-parts": [[2024]] },
    "publisher": "Beispielverlag"
  }
]
```

Wenn in deiner #strong[tatsächlich exportierten] Datei der Wert
`"id": "beispielbuch2024"` steht, lautet der Quellenverweis in
`content.typ` beispielsweise:

```typst
// Der Schlüssel muss mit dem id-Feld übereinstimmen.
#cite(<beispielbuch2024>)
```

Der Schlüssel innerhalb von `<...>` muss exakt mit der exportierten
`id` übereinstimmen, einschließlich der Groß- und Kleinschreibung.
#strong[Übernimm den wirklichen Schlüssel aus deiner Datei] und
verlasse dich nicht darauf, dass Zotero immer einen bestimmten
Schlüssel wie `nachname2024` erzeugt.

Better BibTeX kann Zitierschlüssel systematisch erzeugen und verwalten.
Seit Zotero 8 gibt es dafür auch ein eigenes Feld für Zitierschlüssel.
Für das Template ist jedoch entscheidend, welcher Wert nach dem Export
im Feld `id` der Datei `references.json` steht. Ändert sich dieser Wert,
musst du die entsprechenden Quellenverweise in `content.typ` anpassen.

#pagebreak(weak: true)
=== Was du nach dem Export kontrollieren solltest

+ #strong[Datei:] Liegt `references.json` wirklich im Projektordner,
  und verweist `config.typ` genau auf diesen Dateinamen?
+ #strong[Zitierschlüssel:] Existiert die verwendete `id` in der Datei?
  Sind die Schlüssel eindeutig?
+ #strong[Quellenangaben:] Stimmen Quellentyp, Personenrollen, Datum,
  Titel, DOI beziehungsweise URL und weitere relevante Felder?
+ #strong[Ausgabe:] Erstelle `main.pdf` und kontrolliere Kurzbelege
  und Literaturverzeichnis. Eine gültige JSON-Datei garantiert
  noch keine korrekt erfassten bibliografischen Angaben.

Bei der Fehlermeldung #emph[Unknown citation key] fehlt meistens
der verwendete Schlüssel in der ausgewählten Literaturdatei, oder
seine Schreibweise stimmt nicht überein. Wenn ein automatischer
Export ausbleibt, prüfe, ob Zotero läuft, die richtige Sammlung
exportiert wird und der automatische Export in den Better-BibTeX-
Einstellungen aktiv ist.

=== Wenn du im Typst-Webeditor arbeitest

Auch für eine Arbeit im Browser kannst du Quellen mit Zotero
verwalten. Exportiere die Sammlung auf deinem Computer und lade die
`references.json` in das entsprechende Typst-Webprojekt hoch.

#strong[Wichtig:] Die Option #emph[Keep updated] aktualisiert die
lokale Datei. Sie synchronisiert sie #strong[nicht automatisch] mit
einer Kopie im Typst-Webeditor. Nach Änderungen an deiner Literatur
musst du die aktualisierte Datei dort erneut hochladen oder einen
separaten Synchronisierungsweg einrichten.

=== Weitere Informationen

- #doc-link("https://www.zotero.org/support/kb/exporting")[Zotero:
  Literaturdaten exportieren]
- #doc-link("https://www.zotero.org/support/dev/data_formats")[Zotero:
  unterstützte Datenformate]
- #doc-link("https://retorque.re/zotero-better-bibtex/installation/")[Better
  BibTeX: Installation]
- #doc-link("https://retorque.re/zotero-better-bibtex/installation/bundled-translators/")[Better
  BibTeX: Exportformate]

#pagebreak()

= Feldnamen, Datenstrukturen und Schreibweisen
<basic-fields>

== CSL-JSON: Was gehört in `references.json`?
<csl-json>

Eine CSL-JSON-Literaturdatei enthält ein JSON-Array (`[...]`) mit einem
Objekt (`{...}`) pro Werk. Hier ein vollständig lesbares Minimalbeispiel:

```json
[
  {
    "id": "beispielbuch2024",
    "type": "book",
    "title": "Grundlagen wissenschaftlichen Arbeitens",
    "author": [
      { "family": "Beispiel", "given": "Alexander" }
    ],
    "issued": { "date-parts": [[2024]] },
    "publisher": "Beispielverlag"
  }
]
```

Ein weiteres Objekt wird #strong[innerhalb derselben äußeren Liste]
durch ein Komma vom vorherigen Objekt getrennt. Es gibt kein Komma
hinter dem letzten Objekt. JSON erlaubt keine Kommentare mit `//`.

== Die wichtigsten CSL-JSON-Felder
<field-vocabulary>

Die folgenden Felder begegnen dir bei vielen Quellentypen. Die Tabelle
bezeichnet eine #strong[praktische Erfassungsempfehlung], nicht
sämtliche zwingenden Eigenschaften des formalen CSL-JSON-Schemas.

#(guide.insert-table)(
  table(
    columns: (24%, 76%), inset: 5pt,
    [*Feld*], [*Bedeutung / Verwendung*],
    [`id`], [Eindeutiger Zitierschlüssel des Datensatzes],
    [`type`], [Medientyp, z. B. `book`, `article-journal`, `webpage`],
    [`title`], [Titel der konkret zitierten Veröffentlichung],
    [`author`], [Verfassende Person(en) oder Institution(en)],
    [`editor`], [Herausgeber:innen, wenn das Werk solche besitzt],
    [`issued`], [Datum der Veröffentlichung als `date-parts`],
    [`container-title`], [Titel des übergeordneten Werks: Zeitschrift, Sammelband usw.],
    [`publisher`], [Verlag bzw. veröffentlichende Stelle],
    [`volume` / `issue`], [Zeitschriftenjahrgang und Heftnummer],
    [`page`], [Seitenbereich des veröffentlichten Artikels/Kapitels],
    [`edition`], [Auflage bei Büchern],
    [`DOI`], [Persistenter DOI, möglichst ohne URL-Präfix],
    [`URL`], [Internetadresse der Quelle],
    [`accessed`], [Abrufdatum im CSL-Datumsformat, falls nötig],
    [`number`], [Kennzeichnung wie Bericht-/Normnummer],
    [`genre`], [Art der Veröffentlichung, z. B. Dissertation],
    [`version`], [Version bei Software oder Datensätzen],
  ),
  [Häufige CSL-JSON-Felder],
)

== Namen korrekt erfassen
<names>

```json
"author": [
  { "family": "Meier", "given": "Anna" },
  { "family": "Müller", "given": "Ben" }
]
```

- `family` ist der Nachname; `given` sind Vornamen/Initialen.
- Die Reihenfolge der Personen entspricht der veröffentlichten Quelle.
- Eine Institution wird mit `literal` als Einheit gespeichert:

```json
"author": [
  { "literal": "Beispielinstitut für Bildung" }
]
```

- `author` und `editor` dürfen nicht beliebig vertauscht werden.
- Akademische Titel wie „Dr.“ gehören nicht in das Namensfeld.
- Wenn kein Name vorhanden ist, #strong[keine fiktive Person ergänzen].
  Maßgeblich ist die im Zitierleitfaden vorgegebene Behandlung
  fehlender Verfassender.

== Datumsangaben
<dates>

```json
"issued": { "date-parts": [[2025]] }
"issued": { "date-parts": [[2025, 6]] }
"issued": { "date-parts": [[2025, 6, 12]] }
"accessed": { "date-parts": [[2026, 11, 10]] }
```

Diese vier Zeilen zeigen #emph[alternative Feldbeispiele] und gehören
nicht unverändert alle in dasselbe Objekt. `issued` ist das
Veröffentlichungsdatum; `accessed` kann ein Abrufdatum festhalten.
Fehlende Tage oder Monate werden nicht geraten. Ein fehlendes Jahr
wird nicht durch das aktuelle Jahr ersetzt.

== DOI, URL, Seiten und Auflagen
<locators-and-identifiers>

- Im CSL-JSON-Feld `DOI` steht die DOI-Kennung ohne URL-Präfix,
  beispielsweise `10.1234/...` (als fiktives Muster).
- In `URL` steht eine reale, erreichbare Internetadresse.
- `page` beschreibt den #strong[Seitenbereich des ganzen Artikels oder
  Buchkapitels]. Die #strong[zitierte einzelne Seite] steht im
  Kurzbeleg, zum Beispiel mit `#cite(<turing1950>, supplement: [S. 435])`.
- In einer `.bib`-Datei werden Seitenbereiche üblicherweise mit
  `--` geschrieben, etwa `pages = {24--38}`.
- `edition` bezeichnet die Auflage. Die erste Auflage wird in
  vielen Zitierstilen nicht gesondert ausgewiesen. Maßgeblich
  sind die geltenden Zitierregeln.
- Vorhandene DOI- und URL-Angaben sollten korrekt erfasst werden.
  Welche Angaben im Literaturverzeichnis erscheinen und wann
  eine URL erforderlich ist, richtet sich nach dem verwendeten
  Zitierstil und den geltenden Zitierregeln.


== Feldübersetzung zwischen den drei Formaten
<field-crosswalk>

#(guide.insert-table)(
  table(
    columns: (16%, 25%, 25%, 28%), inset: 5pt,
    [*Angabe*], [*CSL-JSON*], [*BibLaTeX*], [*Hayagriva*],
    [Zitierschlüssel], [`id`], [Schlüssel in `@book{...}`], [Äußerer YAML-Schlüssel],
    [Quellentyp], [`type`], [`@book`, `@article` usw.], [`type`],
    [Titel], [`title`], [`title`], [`title`],
    [Autor:in], [`author`], [`author`], [`author`],
    [Herausgeber:in], [`editor`], [`editor`], [`editor`],
    [Datum], [`issued`], [`date`], [`date`],
    [Zeitschrift], [`container-title`], [`journaltitle`], [`parent.title`],
    [Sammelwerk], [`container-title`], [`booktitle`], [`parent.title`],
    [Seiten], [`page`], [`pages`], [`page-range`],
    [Heft], [`issue`], [`number`], [`parent.issue`],
    [Jahrgang], [`volume`], [`volume`], [`parent.volume`],
    [DOI], [`DOI`], [`doi`], [`serial-number.doi`],
    [URL], [`URL`], [`url`], [`url`],
    [Verlag], [`publisher`], [`publisher`], [`publisher`],
  ),
  [Häufige Feldentsprechungen],
)

#note[
  Die Tabelle ist eine praktische Orientierung, #strong[keine
  vollständige 1:1-Konvertierung]. Die drei Datenmodelle unterscheiden
  sich. Besonders Rollen, Datensätze, juristische Quellen und Medienarten
  werden nicht immer identisch abgebildet. Prüfe die Ausgabe.
]

== BibLaTeX: Grundsyntax
<biblatex>

Eine `.bib`-Datei enthält Einträge mit einem Quellentyp und einem
eindeutigen Zitierschlüssel. Beispielsweise bezeichnet `@book` ein
Buch, während `beispielbuch2024` der zugehörige Zitierschlüssel ist.
Im Feld `author` werden mehrere Personen mit `and` getrennt.
Die Schreibweise `Nachname, Vorname` hilft dabei, die Namensbestandteile
korrekt zuzuordnen.

```bib
@book{beispielbuch2024,
  author    = {Beispiel, Mara and Demo, Paul},
  title     = {Grundlagen wissenschaftlichen Arbeitens},
  date      = {2024},
  publisher = {Beispielverlag},
}
```

In BibLaTeX ist das Datum häufig `date = {YYYY-MM-DD}`. Für ein
klassisches Buch reicht meistens das Jahr. Bei Zeitschriftenartikeln
heißt der Zeitschriftentitel `journaltitle` und die Heftnummer
`number`. Schreibe Organisationen als zusammengehörige Namen in
zusätzliche geschweifte Klammern, zum Beispiel
`author = {{Beispielinstitut}}`.

== Hayagriva: Grundsyntax
<hayagriva>

#code-intro[
Hayagriva ist ein YAML-basiertes Literaturformat. Jeder Eintrag beginnt
mit einem eindeutigen Schlüssel und enthält eingerückte Felder.
]

```yaml
beispielbuch2024:
  type: book
  title: Grundlagen wissenschaftlichen Arbeitens
  author: Beispiel, Mara
  date: 2024
  publisher: Beispielverlag
```

Bei Artikeln und Buchkapiteln beschreibt `parent` die übergeordnete
Veröffentlichung, beispielsweise eine Zeitschrift oder einen Sammelband.
Im folgenden Beispiel enthält `parent` die Angaben zur Zeitschrift,
während `page-range` den Seitenbereich des Artikels bezeichnet:

```yaml
artikel2024:
  type: article
  title: Ein beispielhafter Fachartikel
  author: Beispiel, Mara
  date: 2024
  page-range: 17-29
  parent:
    type: periodical
    title: Zeitschrift für Beispielstudien
    volume: 8
    issue: 2
```

In YAML ist #strong[Einrückung wichtig]. Verwende zur Vermeidung von
Problemen Leerzeichen statt Tabulatoren. Setze Werte mit
Doppelpunkten oder anderen Sonderzeichen bei Bedarf in Anführungszeichen.

#pagebreak()
= Quellenarten: Beispiele und Feld-für-Feld-Erklärungen
<source-types>

Die folgenden Abschnitte sind als Nachschlagewerk aufgebaut. Zu jeder
Quellenart erhältst du eine Einordnung, ein vollständig geklammertes
CSL-JSON-Einzelbeispiel, die Bedeutungen sämtlicher wesentlicher
Felder und - soweit sinnvoll - entsprechende BibLaTeX- und
Hayagriva-Beispiele.

#strong[Wichtig für das Kopieren:] Jedes CSL-JSON-Beispiel unten ist
für sich eine vollständige Referenzdatei mit einem Eintrag. Wenn du
schon eine `references.json` mit mehreren Einträgen hast, übernimm
nur das Objekt zwischen `{` und `}` in die bestehende äußere Liste
und setze das notwendige Trennkomma. Die BibLaTeX- und YAML-Beispiele
zeigen ebenfalls jeweils eine einzelne Quelle.

#note[
  #strong[Allgemeine Pflichtfelder in CSL-JSON:]

  Jedes CSL-JSON-Beispiel enthält die beiden grundlegenden Felder
  `id` und `type`:

  - `id`: Eindeutiger Zitierschlüssel, mit dem die Quelle im
    Dokument referenziert wird, beispielsweise `beispiel-buch-2024`.
  - `type`: Quellenart, die bestimmt, wie der Datensatz
    bibliografisch eingeordnet wird, beispielsweise `book`,
    `chapter` oder `article-journal`.

  Da diese Felder bei allen Quellenarten dieselbe Grundfunktion
  erfüllen, werden sie in den einzelnen Feldtabellen nicht erneut
  aufgeführt. Die Tabellen konzentrieren sich auf die
  bibliografischen Angaben der jeweiligen Quellenart.
]

== Monografie und E-Book
<books>

Eine Monografie ist ein zusammenhängendes Buch einer oder mehrerer Autor:innen. Gedruckte Bücher und E-Books werden grundsätzlich nach der Art des Werkes, nicht nach dem Dateiformat, eingeordnet.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-buch-2024",
    "type": "book",
    "title": "Grundlagen wissenschaftlichen Arbeitens",
    "author": [
      {
        "family": "Beispiel",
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
    "publisher": "Beispielverlag"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Autor:innen], [Reihenfolge beachten; Institution nur bei Urheberschaft],
    [`title`], [Buchtitel], [Titel und Untertitel übernehmen],
    [`issued`], [Erscheinungsjahr], [Jahr der verwendeten Ausgabe; keine Daten erfinden],
    [`edition`], [Auflage], [Verwendete Auflage erfassen; Ausgabe stilabhängig],
    [`publisher`], [Verlag], [Unbedingt für ein reguläres Verlagsbuch],
    [`DOI` / `URL`], [Online-Fundstelle], [Vorhandene Kennungen erfassen; Ausgabe stilabhängig],
  ),
  [Felder für Monografie und E-Book],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@book{beispiel-buch-2024,
  author    = {Beispiel, Mara},
  title     = {Grundlagen wissenschaftlichen Arbeitens},
  date      = {2024},
  edition   = {2},
  publisher = {Beispielverlag},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-buch-2024:
  type: book
  title: Grundlagen wissenschaftlichen Arbeitens
  author: Beispiel, Mara
  date: 2024
  edition: 2
  publisher: Beispielverlag
```


#note[
  #strong[Worauf achten?] Ein PDF mit Verlag und ISBN ist häufig ein E-Book. Ist es dagegen nur eine online veröffentlichte Handreichung, kann eine andere Quellenart passender sein.
]


== Herausgegebenes Sammelwerk als Ganzes
<edited-volumes>

#code-intro[
Wenn du das gesamte herausgegebene Buch als Werk heranziehst, sind die Herausgeber:innen maßgeblich. Zitierst du dagegen ein einzelnes Kapitel, benötigst du die Quellenart „Sammelbandbeitrag“.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-sammelwerk-2023",
    "type": "book",
    "title": "Perspektiven der Bildungsforschung",
    "editor": [
      {
        "family": "Muster",
        "given": "Lena"
      },
      {
        "family": "Demo",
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
    "publisher": "Beispielverlag"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`editor`], [Herausgeber:innen], [Unbedingt, wenn keine Autor:innen des Gesamtwerks ausgewiesen sind],
    [`title`], [Titel des Sammelwerks], [Unbedingt],
    [`issued`], [Erscheinungsjahr], [Unbedingt],
    [`publisher`], [Verlag], [Unbedingt bei Verlagsbuch],
    [`DOI` / `URL`], [Online-Fundstelle], [Vorhandene Angaben erfassen; Ausgabe stilabhängig],
  ),
  [Felder für ein herausgegebenes Sammelwerk],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@collection{beispiel-sammelwerk-2023,
  editor    = {Muster, Lena and Demo, Paul},
  title     = {Perspektiven der Bildungsforschung},
  date      = {2023},
  publisher = {Beispielverlag},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-sammelwerk-2023:
  type: book
  title: Perspektiven der Bildungsforschung
  editor: ["Muster, Lena", "Demo, Paul"]
  date: 2023
  publisher: Beispielverlag
```


#note[
  #strong[Worauf achten?] In CSL-JSON unterscheidest du `editor` von `author`; die Herausgeberschaft nicht künstlich als Autorenschaft erfassen.
]
]

== Beitrag in einem Sammelband
<chapters>

Bei einem eigenständig verfassten Kapitel innerhalb eines herausgegebenen Buchs werden Kapitelautor:innen und Herausgeber:innen getrennt eingetragen.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-kapitel-2022",
    "type": "chapter",
    "title": "Soziale Beziehungen im Kindesalter",
    "author": [
      {
        "family": "Kapitel",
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
    "container-title": "Handbuch der pädagogischen Praxis",
    "editor": [
      {
        "family": "Herausgeber",
        "given": "Timo"
      }
    ],
    "page": "55-78",
    "publisher": "Beispielverlag"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Autor:innen des Kapitels], [Unbedingt: nicht durch die Herausgeber:innen ersetzen],
    [`title`], [Kapiteltitel], [Unbedingt],
    [`container-title`], [Titel des Sammelbands], [Unbedingt],
    [`editor`], [Herausgeber:innen des Bandes], [Soweit in der Quelle angegeben],
    [`page`], [Seitenbereich des gesamten Kapitels], [Nicht mit der konkret zitierten Seite verwechseln],
    [`issued`], [Erscheinungsjahr], [Unbedingt],
    [`publisher`], [Verlag], [Unbedingt bei Verlagsbuch],
    [`DOI / URL`], [Fundort], [Nur bei tatsächlicher Verfügbarkeit],
  ),
  [Felder für Beitrag in einem Sammelband],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@incollection{beispiel-kapitel-2022,
  author    = {Kapitel, Nora},
  title     = {Soziale Beziehungen im Kindesalter},
  booktitle = {Handbuch der pädagogischen Praxis},
  editor    = {Herausgeber, Timo},
  date      = {2022},
  pages     = {55--78},
  publisher = {Beispielverlag},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-kapitel-2022:
  type: chapter
  title: Soziale Beziehungen im Kindesalter
  author: Kapitel, Nora
  date: 2022
  page-range: 55-78
  parent:
    type: book
    title: Handbuch der pädagogischen Praxis
    editor: Herausgeber, Timo
    publisher: Beispielverlag
```


#note[
  #strong[Worauf achten?] Bei Hayagriva steht der übergeordnete Band unter `parent`. In BibLaTeX heißt sein Titel `booktitle`.
]


== Wissenschaftlicher Zeitschriftenartikel
<journal>

#code-intro[
Für wissenschaftliche Fachartikel ist die Zeitschrift der Container; Jahrgang, Heft und Seitenbereich identifizieren die veröffentlichte Fassung.


#note[Dieses Beispiel verwendet die reale Turing-Quelle aus dem Starter. Alle übrigen bibliografischen Beispieldaten im folgenden Nachschlagewerk sind fiktiv.]


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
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
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Verfasser:innen des Artikels], [Unbedingt],
    [`title`], [Artikeltitel], [Unbedingt],
    [`container-title`], [Name der Zeitschrift], [Unbedingt],
    [`issued`], [Publikationsjahr], [Unbedingt],
    [`volume`], [Jahrgang/Band], [Wenn vorhanden],
    [`issue`], [Heftnummer], [Wenn vorhanden],
    [`page`], [Artikel-Seitenbereich], [Nur echte Seiten; Artikelnummer gesondert prüfen],
    [`DOI`], [Digital Object Identifier], [Wenn vorhanden: ohne vorangestelltes `https://doi.org/` im Datenfeld],
    [`URL`], [Internetadresse], [Onlineartikel ohne DOI; soweit vom Zitierstil verlangt],
  ),
  [Felder für wissenschaftliche Zeitschriftenartikel],
)


#note-label[BibLaTeX - entsprechender Eintrag]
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


#note-label[Hayagriva YAML - entsprechender Eintrag]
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
  #strong[Worauf achten?]

  Dieses Beispiel ist eine reale, bereits im Starter
  enthaltene Quelle. Angaben zu einer ausdrücklich
  zitierten Seite gehören in den Textbeleg, nicht in
  `page` des Literaturdatensatzes.

  Besitzt ein Zeitschriftenartikel einen DOI, wird
  dieser angegeben. Ist kein DOI vorhanden, kann
  bei einem öffentlich zugänglichen Onlineartikel
  stattdessen die URL verwendet werden, sofern dies
  den geltenden Zitierregeln entspricht.

  Eine Artikelnummer ist keine Seitenzahl. Prüfe bei solchen
  Veröffentlichungen die Erfassung und die Ausgabe gesondert.
  Verwende stets die tatsächlichen Angaben der zitierten Fassung.
]

== Zeitungs- und Magazinartikel
<newspaper>

#code-intro[
Für Zeitungs- und Magazininhalte ist häufig das genaue Veröffentlichungsdatum relevant. Artikel von Zeitungswebsites werden nicht automatisch zu gewöhnlichen Webseiten.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-zeitung-2025",
    "type": "article-newspaper",
    "title": "Neue Perspektiven auf das Lernen",
    "author": [
      {
        "family": "Bericht",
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
    "container-title": "Beispielzeitung",
    "URL": "https://example.org/zeitung/lernen"
  }
]
```
]
#note-label[CSL-JSON – Magazinartikel als Variante]
```json
[
  {
    "id": "beispiel-magazin-2025",
    "type": "article-magazine",
    "title": "Digitale Medien im Alltag",
    "author": [
      {
        "family": "Beispiel",
        "given": "Lena"
      }
    ],
    "issued": {
      "date-parts": [[2025, 9]]
    },
    "container-title": "BildungsMagazin",
    "issue": "9",
    "page": "22-25"
  }
]
```

#note[
  #strong[Unterschied zwischen Zeitung und Magazin:]
  Für Zeitungsartikel verwendest du `article-newspaper`,
  für Magazinartikel `article-magazine`.

  `container-title` enthält den Namen der Zeitung oder
  des Magazins. `issue` bezeichnet die Ausgabenummer,
  `page` den Seitenbereich. Trage nur tatsächlich
  vorhandene Angaben ein.
]


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Artikelautor:in], [Wenn genannt; bei fehlender Autorenschaft mit Titel beginnen],
    [`title`], [Überschrift des Artikels], [Unbedingt],
    [`container-title`], [Zeitungs- oder Magazintitel], [Unbedingt],
    [`issued`], [Tag, Monat, Jahr], [So präzise wie veröffentlicht],
    [`issue`], [Ausgabenummer], [Falls beim Magazin angegeben],
    [`page`], [Druckseiten], [Nur bei vorhandenem gedruckten Seitenbereich],
    [`URL / DOI`], [Onlineadresse], [Falls öffentlich zugänglich; DOI hat Vorrang],
  ),
  [Felder für Zeitungs- und Magazinartikel],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@article{beispiel-zeitung-2025,
  author       = {Bericht, Mila},
  title        = {Neue Perspektiven auf das Lernen},
  journaltitle = {Beispielzeitung},
  date         = {2025-06-12},
  url          = {https://example.org/zeitung/lernen},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-zeitung-2025:
  type: article
  title: Neue Perspektiven auf das Lernen
  author: Bericht, Mila
  date: 2025-06-12
  url: https://example.org/zeitung/lernen
  parent:
    type: periodical
    title: Beispielzeitung
```


#note[
  #strong[Worauf achten?] Alle `example.org`-Adressen in diesem Leitfaden sind absichtliche Platzhalter - keine recherchierten Veröffentlichungen.
]


== Webseite einer Institution
<webpages>

#code-intro[
Für einzelne Informationsseiten ohne Buch-, Fachartikel- oder Berichtcharakter ist `webpage` passend. Eine Institution kann selbst Autorin sein.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-web-2025",
    "type": "webpage",
    "title": "Informationen zur Medienbildung",
    "author": [
      {
        "literal": "Beispielinstitut für Bildung"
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
    "URL": "https://example.org/medienbildung"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Institution als Verfasserin], [Institution als Einheit; nicht mit `family` erfassen],
    [`title`], [Titel der konkreten Unterseite], [Unbedingt: nicht nur „Startseite“],
    [`issued`], [Veröffentlichungs- oder Aktualisierungsdatum], [Nur wenn nachweisbar; fehlendes Datum nicht erfinden],
    [`URL`], [Direkter stabiler Link], [Bei öffentlich verfügbarer Webseite],
    [`accessed`], [Abrufdatum], [Falls nach Zitierregeln nötig, etwa bei veränderlichen Seiten],
  ),
  [Felder für Webseite einer Institution],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-web-2025,
  author = {{Beispielinstitut für Bildung}},
  title  = {Informationen zur Medienbildung},
  date   = {2025-03-05},
  url    = {https://example.org/medienbildung},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-web-2025:
  type: web
  title: Informationen zur Medienbildung
  author: Beispielinstitut für Bildung
  date: 2025-03-05
  url: https://example.org/medienbildung
```


#note[
  #strong[Worauf achten?] Fehlt das Datum, `issued` weglassen. Die konkrete Ausgabe des Zitationsstils entscheidet über „n.d.“ und entsprechende Zusätze.
]
]

== Blogbeitrag
<blog>

Blogbeiträge sind einzelne Veröffentlichungen innerhalb eines Blogs.
Sie können von Personen oder Institutionen verfasst werden.
Erfasse den konkreten Beitrag mit seinem Titel, dem
Veröffentlichungsdatum und, sofern vorhanden, dem Namen des Blogs.
In CSL-JSON verwendest du dafür den Quellentyp `post-weblog`.

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-blog-2024",
    "type": "post-weblog",
    "title": "Lernen mit digitalen Werkzeugen",
    "author": [
      {
        "family": "Schreib",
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
    "container-title": "Bildungsnotizen",
    "URL": "https://example.org/blog/werkzeuge"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (20%, 25%, 50%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Beitragsautor:in], [Wenn genannt; sonst redaktionelle Verantwortung prüfen],
    [`title`], [Beitragstitel], [Unbedingt],
    [`container-title`], [Name des Blogs], [Wenn angegeben],
    [`issued`], [Veröffentlichungsdatum], [Möglichst mit Tag und Monat],
    [`URL`], [Direkte Beitragsadresse], [Bei öffentlichem Zugang],
  ),
  [Felder für Blogbeitrag],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-blog-2024,
  author       = {Schreib, Klara},
  title        = {Lernen mit digitalen Werkzeugen},
  organization = {Bildungsnotizen},
  date         = {2024-09-18},
  url          = {https://example.org/blog/werkzeuge},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-blog-2024:
  type: article
  title: Lernen mit digitalen Werkzeugen
  author: Schreib, Klara
  date: 2024-09-18
  url: https://example.org/blog/werkzeuge
  parent:
    type: blog
    title: Bildungsnotizen
```


#note[
  #strong[Worauf achten?] Bei BibLaTeX ist `@online` eine pragmatische Eingabe; die Wiedergabe des Blognamens hängt vom verwendeten CSL-Stil und der Importumsetzung ab.
]


== Forschungsbericht, Gutachten und Online-PDF
<reports>

Berichte einer Forschungseinrichtung oder Behörde werden als Bericht erfasst - auch wenn du sie als PDF herunterlädst. Entscheidend ist die Dokumentart.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-bericht-2023",
    "type": "report",
    "title": "Jugend und digitale Teilhabe",
    "author": [
      {
        "literal": "Institut für Beispielstudien"
      }
    ],
    "issued": {
      "date-parts": [
        [
          2023
        ]
      ]
    },
    "publisher": "Institut für Beispielstudien",
    "number": "12/2023",
    "URL": "https://example.org/publikationen/bericht.pdf"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (20%, 30%, 50%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Verantwortliche Institution], [Wenn selbst verfassende Einrichtung],
    [`title`], [Dokumenttitel], [Unbedingt],
    [`issued`], [Publikationsjahr], [Falls ermittelbar],
    [`publisher`], [Veröffentlichende Stelle], [Falls angegeben; doppelte Nennungen stilabhängig],
    [`number`], [Berichts-/Reihennummer], [Falls vorhanden],
    [`URL / DOI`], [Fundstelle], [DOI bevorzugen; URL bei öffentlichem Zugang],
    [`genre`], [Berichtsart], [Optional, z. B. Forschungsbericht oder Gutachten],
  ),
  [Felder für Forschungsbericht, Gutachten und Online-PDF],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@report{beispiel-bericht-2023,
  author      = {{Institut für Beispielstudien}},
  title       = {Jugend und digitale Teilhabe},
  date        = {2023},
  institution = {Institut für Beispielstudien},
  number      = {12/2023},
  url         = {https://example.org/publikationen/bericht.pdf},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-bericht-2023:
  type: report
  title: Jugend und digitale Teilhabe
  author: Institut für Beispielstudien
  date: 2023
  organization: Institut für Beispielstudien
  serial-number: "12/2023"
  url: https://example.org/publikationen/bericht.pdf
```


#note[
  #strong[Worauf achten?] Nicht jedes PDF ist ein `report`: E-Books bleiben Bücher, Zeitschriftenartikel bleiben Artikel.
]


== Dissertation oder Hochschulschrift
<theses>

#code-intro[
Bei Hochschulschriften sind die Art der Abschlussarbeit und die verleihende Hochschule zentral. Bei einer publizierten Dissertation können zusätzlich Verlag oder Datenbank relevant sein.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-dissertation-2021",
    "type": "thesis",
    "title": "Digitale Lernprozesse in der Weiterbildung",
    "author": [
      {
        "family": "Studie",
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
    "publisher": "Beispieluniversität",
    "URL": "https://example.org/dissertation.pdf"
  }
]
```
]

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Verfasser:in], [Unbedingt],
    [`title`], [Arbeitstitel], [Unbedingt],
    [`issued`], [Jahr], [Unbedingt, soweit angegeben],
    [`genre`], [Art der Hochschulschrift], [Z. B. Dissertation oder Masterarbeit],
    [`publisher`], [Hochschule bzw. veröffentlichende Stelle], [Korrekt der Quelle entnehmen],
    [`URL / DOI`], [Öffentliche Fundstelle], [Vorhandene Angaben erfassen; Ausgabe stilabhängig],
  ),
  [Felder für Dissertation oder Hochschulschrift],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@thesis{beispiel-dissertation-2021,
  author      = {Studie, Leonie},
  title       = {Digitale Lernprozesse in der Weiterbildung},
  type        = {Dissertation},
  institution = {Beispieluniversität},
  date        = {2021},
  url         = {https://example.org/dissertation.pdf},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-dissertation-2021:
  type: thesis
  title: Digitale Lernprozesse in der Weiterbildung
  author: Studie, Leonie
  date: 2021
  genre: Dissertation
  organization: Beispieluniversität
  url: https://example.org/dissertation.pdf
```


#note[
  Nicht jede Hochschulschrift ist automatisch als wissenschaftliche
  Quelle geeignet. Prüfe die fachliche Qualität, Nachvollziehbarkeit
  und Zitierwürdigkeit der Arbeit anhand der geltenden Anforderungen.
]
]

== Eigene frühere Prüfungsleistung (unveröffentlicht)
<unpublished>

#code-intro[
Wenn ausnahmsweise eine eigene frühere Prüfungsleistung zitiert wird, ist sie als unveröffentlichtes Werk mit Arbeitsart und Hochschule zu kennzeichnen. Die wissenschaftliche Eignung muss eigens begründet sein.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-eigenarbeit-2024",
    "type": "manuscript",
    "title": "Analyse eines pädagogischen Projekts",
    "author": [
      {
        "family": "Studierend",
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
    "genre": "Unveröffentlichte Projektarbeit",
    "publisher": "Beispielhochschule"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Verfasser:in], [Unbedingt],
    [`title`], [Vollständiger Titel], [Unbedingt],
    [`issued`], [Jahr der Arbeit], [Wenn angegeben],
    [`genre`], [Art und Veröffentlichungsstatus], [Z. B. unveröffentlichte Projektarbeit],
    [`publisher`], [Hochschule], [Beispielhochschule],
    [`URL`], [Öffentliche Adresse], [Normalerweise nicht vorhanden; keine fingierte URL],
  ),
  [Felder für eine frühere eigene Prüfungsleistung],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@unpublished{beispiel-eigenarbeit-2024,
  author = {Studierend, Alex},
  title  = {Analyse eines pädagogischen Projekts},
  date   = {2024},
  note   = {Unveröffentlichte Projektarbeit, Beispielhochschule},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-eigenarbeit-2024:
  type: misc
  title: Analyse eines pädagogischen Projekts
  author: Studierend, Alex
  date: 2024
  note: Unveröffentlichte Projektarbeit, Beispielhochschule
```


#note[
  #strong[Worauf achten?] Die BibLaTeX- und Hayagriva-Beispiele
  erfassen unveröffentlichte Arbeiten auf unterschiedliche Weise.
  Prüfe deshalb, ob die Art der Arbeit und ihr
  Veröffentlichungsstatus im erzeugten Literaturverzeichnis
  korrekt dargestellt werden und die Angaben den geltenden
  Zitierregeln entsprechen.
]


== Konferenzbeitrag / Proceedings
<proceedings>

Ein veröffentlichtes Konferenzpaper gehört meist in einen Proceedings-Band oder eine Fachzeitschrift. Entscheidend ist die tatsächlich zitierte Veröffentlichung.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-konferenz-2022",
    "type": "paper-conference",
    "title": "Partizipation in digitalen Lernräumen",
    "author": [
      {
        "family": "Tagung",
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
    "container-title": "Proceedings der Beispielkonferenz 2022",
    "event-title": "Beispielkonferenz 2022",
    "event-place": "Berlin, Deutschland",
    "page": "81-94",
    "publisher": "Beispielverlag"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Paper-Autor:innen], [Unbedingt],
    [`title`], [Titel des Papers], [Unbedingt],
    [`container-title`], [Titel des Proceedings-Bands], [Falls als Sammelband publiziert],
    [`issued`], [Publikationsjahr], [Unbedingt],
    [`page`], [Seitenbereich], [Wenn vorhanden],
    [`publisher`], [Verlag], [Wenn bekannt],
    [`event-title`], [Name der Konferenz], [Optional, wenn angegeben],
    [`event-place`], [Veranstaltungsort], [Optional, wenn angegeben],
    [`DOI / URL`], [Online-Fundstelle], [Wenn vorhanden],
  ),
  [Felder für Konferenzbeitrag / Proceedings],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@inproceedings{beispiel-konferenz-2022,
  author     = {Tagung, Sina},
  title      = {Partizipation in digitalen Lernräumen},
  booktitle  = {Proceedings der Beispielkonferenz 2022},
  eventtitle = {Beispielkonferenz 2022},
  venue      = {Berlin, Deutschland},
  date       = {2022},
  pages      = {81--94},
  publisher  = {Beispielverlag},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-konferenz-2022:
  type: article
  title: Partizipation in digitalen Lernräumen
  author: Tagung, Sina
  date: 2022
  location: Berlin, Deutschland
  page-range: 81-94
  parent:
    type: proceedings
    title: Proceedings der Beispielkonferenz 2022
    publisher: Beispielverlag
```


#note[
  #strong[Worauf achten?] Ist das Paper in einer Zeitschrift veröffentlicht, verwende stattdessen die Kategorie „Zeitschriftenartikel“.
]


== Lexikon-, Handbuch- und Enzyklopädieeintrag
<reference-entries>

#code-intro[
Bei einem nachweisbaren, redaktionell betreuten Nachschlagewerk wird ein einzelner Eintrag als Teil des Gesamtwerks aufgenommen. Wikipedia und nicht überprüfbare Autorenschaft sind gesondert hinsichtlich Zitierwürdigkeit zu beurteilen.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-lexikon-2020",
    "type": "entry-encyclopedia",
    "title": "Frühpädagogik",
    "author": [
      {
        "family": "Lexikon",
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
    "container-title": "Lexikon der Bildungswissenschaft",
    "publisher": "Beispielverlag",
    "page": "210-213"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Autor:in des Eintrags], [Wenn ausgewiesen; sonst verantwortliche Institution ermitteln],
    [`title`], [Stichwort/Eintragstitel], [Unbedingt],
    [`container-title`], [Titel des Nachschlagewerks], [Unbedingt],
    [`issued`], [Jahr / Ausgabe], [Soweit angegeben],
    [`publisher`], [Verlag oder herausgebende Stelle], [Bei gedruckten Nachschlagewerken],
    [`page`], [Seitenbereich des Eintrags], [Bei Druckfassung, wenn vorhanden],
    [`URL / DOI`], [Online-Fundstelle], [Wenn relevant],
  ),
  [Felder für Lexikon-, Handbuch- und Enzyklopädieeintrag],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@inreference{beispiel-lexikon-2020,
  author    = {Lexikon, Robin},
  title     = {Frühpädagogik},
  booktitle = {Lexikon der Bildungswissenschaft},
  publisher = {Beispielverlag},
  pages     = {210--213},
  date      = {2020},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-lexikon-2020:
  type: entry
  title: Frühpädagogik
  author: Lexikon, Robin
  date: 2020
  page-range: 210-213
  parent:
    type: reference
    title: Lexikon der Bildungswissenschaft
    publisher: Beispielverlag
```


#note[
  #strong[Worauf achten?] Online-Lexika ohne stabile Veröffentlichungsdaten können andere Felder erfordern. Es gilt immer der tatsächlich benutzte Eintrag.
]


== Datensatz / statistische Datenbank
<datasets>

#code-intro[
Datensätze sind eigenständige Datenpublikationen. Bei Datenbankauswertungen musst du die eigentliche Datenquelle nennen; bei dynamischen Abfragen auch die Nachvollziehbarkeit der Auswahl dokumentieren.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-datensatz-2025",
    "type": "dataset",
    "title": "Beispieldaten zur Mediennutzung",
    "author": [
      {
        "literal": "Beispiel-Forschungszentrum"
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
    "publisher": "Beispiel-Forschungszentrum",
    "URL": "https://example.org/daten/mediennutzung"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Institution als Ersteller:in], [Institutionen; Personen mit `family` und `given`],
    [`title`], [Datensatztitel], [Unbedingt; ggf. Unterauswahl benennen],
    [`issued`], [Veröffentlichungsjahr], [Wenn vorhanden],
    [`version`], [Verwendete Datenversion], [Wichtig bei fortlaufenden Aktualisierungen],
    [`publisher`], [Datenrepository oder Institution], [Wenn angegeben],
    [`DOI / URL`], [Permanente Fundstelle], [Stabile DOI bevorzugen],
    [`accessed`], [Abrufdatum], [Bei veränderlichen Daten und soweit nach Zitierregeln erforderlich],
  ),
  [Felder für Datensätze und statistische Datenbanken],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-datensatz-2025,
  author       = {{Beispiel-Forschungszentrum}},
  title        = {Beispieldaten zur Mediennutzung},
  date         = {2025},
  version      = {1.2},
  organization = {Beispiel-Forschungszentrum},
  url          = {https://example.org/daten/mediennutzung},
  note         = {Datensatz},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-datensatz-2025:
  type: misc
  title: Beispieldaten zur Mediennutzung
  author: Beispiel-Forschungszentrum
  date: 2025
  organization: Beispiel-Forschungszentrum
  url: https://example.org/daten/mediennutzung
  note: Datensatz, Version 1.2
```


#note[
  #strong[Worauf achten?] In BibLaTeX/Hayagriva zeigen wir hier bewusst eine allgemeine kompatible Erfassung. Nicht alle CSL-Datensatzmetadaten werden bei der Formatkonvertierung gleich wiedergegeben.
]


== Podcast-Episode
<podcasts>

Zitiere die konkrete Podcast-Episode, nicht nur die Podcastreihe.
Für eine nachvollziehbare Quellenangabe sind insbesondere die
verantwortliche Person und ihre Rolle, der Episodentitel, das
Veröffentlichungsdatum und die Art des Formats relevant.

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-podcast-2024",
    "type": "broadcast",
    "title": "Erfahrungen aus der Sozialen Arbeit",
    "author": [
      {
        "family": "Mikrofon",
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
    "container-title": "Gespräche über Forschung",
    "genre": "Audio-Podcast",
    "URL": "https://example.org/podcast/folge-8"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Verantwortliche Person], [Hier: Moderatorin; Rollenausgabe stilabhängig],
    [`title`], [Titel der Episode], [Unbedingt],
    [`container-title`], [Name der Podcastreihe], [Soweit vorhanden],
    [`issued`], [Tag, Monat, Jahr], [Wenn angegeben],
    [`genre`], [Format], [Z. B. Audio-Podcast; Darstellung stilabhängig],
    [`URL`], [Episode], [Öffentlich zugänglicher Link],
    [`number`], [Folgen-Nummer], [Wenn vorhanden],
  ),
  [Felder für Podcast-Episode],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-podcast-2024,
  author = {Mikrofon, Jana},
  title  = {Erfahrungen aus der Sozialen Arbeit},
  date   = {2024-11-02},
  url    = {https://example.org/podcast/folge-8},
  note   = {Audio-Podcast; Gespräche über Forschung},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-podcast-2024:
  type: audio
  title: Erfahrungen aus der Sozialen Arbeit
  author: Mikrofon, Jana
  date: 2024-11-02
  url: https://example.org/podcast/folge-8
  note: Audio-Podcast; Gespräche über Forschung
```


#note[
  #strong[Worauf achten?] Bei direkten Zitaten aus Audio- und
  Videomaterial dienen Zeitstempel als genaue Fundstellen.
  Beachte die jeweils geltenden Zitierregeln.
]

#note-label[Beispiel: Zeitstempel im Kurzbeleg]
```typst
// Fiktive Podcastquelle aus diesem Abschnitt
#cite(<beispiel-podcast-2024>, supplement: [12:34])
```

Der Schlüssel muss in deiner Literaturdatei vorhanden sein.
Ob und wie der Zeitstempel gekennzeichnet wird, hängt vom Zitierstil ab.

== Onlinevideo / Video auf Social Media
<online-video>

#code-intro[
Für Videos sind der Kanal bzw. die verantwortliche Person, der konkrete Videotitel, das Datum, die Plattform und der Link maßgeblich.
]
#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-video-2024",
    "type": "motion_picture",
    "title": "Einführung in die qualitative Forschung",
    "author": [
      {
        "literal": "Beispielkanal"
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
    "genre": "Onlinevideo",
    "publisher": "Videoplattform",
    "URL": "https://example.org/videos/qualitativ"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Verantwortlicher Kanal], [Bei Institutionen oder Kanalnamen als Gruppe erfassen],
    [`title`], [Videotitel], [Unbedingt],
    [`issued`], [Datum der Veröffentlichung], [Wenn vorhanden],
    [`genre`], [Medienart], [Z. B. Video / Onlinevideo],
    [`publisher`], [Plattform], [Sofern das Schema sie als Anbieter abbildet],
    [`URL`], [Link zum Video], [Unbedingt für öffentliches Video],
    [`accessed`], [Abrufdatum], [Nur bei begründet veränderlichen Inhalten],
  ),
  [Felder für Onlinevideo / Video auf Social Media],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-video-2024,
  author       = {{Beispielkanal}},
  title        = {Einführung in die qualitative Forschung},
  date         = {2024-07-18},
  organization = {Videoplattform},
  url          = {https://example.org/videos/qualitativ},
  note         = {Video},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-video-2024:
  type: video
  title: Einführung in die qualitative Forschung
  author: Beispielkanal
  date: 2024-07-18
  url: https://example.org/videos/qualitativ
  note: Onlinevideo
```


#note[
  #strong[Worauf achten?] Veröffentlicht eine Person ein Video auf einer Plattform, ist der Plattformbetreiber nicht automatisch der Urheber.
]


== Film, Hörbuch und andere audiovisuelle Werke
<audiovisual>

#code-intro[
Filme und Hörbücher sind eigenständige Werke. Bei Filmen zählen häufig Regie/Produktion, Jahr und Produktionsfirma. Hörbücher können bei inhaltlicher Abweichung ausdrücklich als Hörbuch bezeichnet werden.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-film-2021",
    "type": "motion_picture",
    "title": "Lernen im Wandel",
    "director": [
      {
        "family": "Regie",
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
    "publisher": "Beispielstudio",
    "genre": "Spielfilm"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`director`], [Regie], [Für Film je nach Metadaten und Zitationsstil maßgeblich],
    [`title`], [Filmtitel], [Unbedingt],
    [`issued`], [Jahr], [Unbedingt falls bekannt],
    [`genre`], [Werksart], [Film / Hörbuch / andere Art der Aufzeichnung],
    [`publisher`], [Studio / Produktionsfirma], [Wenn ermittelbar],
    [`URL`], [Streamingfundstelle], [Nicht automatisch erforderlich; Zugriffssituation prüfen],
  ),
  [Felder für Film, Hörbuch und andere audiovisuelle Werke],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@misc{beispiel-film-2021,
  title        = {Lernen im Wandel},
  date         = {2021},
  howpublished = {Film; Regie: Sam Regie},
  publisher    = {Beispielstudio},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-film-2021:
  type: video
  title: Lernen im Wandel
  date: 2021
  publisher: Beispielstudio
  genre: Spielfilm
  affiliated:
    - role: Director
      names: Regie, Sam
```

#note[
  #strong[Worauf achten?]
Die Rolle `director` wird nicht von jeder Zitierengine und jedem
Zitierstil gleichermaßen berücksichtigt. Prüfe deshalb, ob die
Regieangabe im erzeugten Literaturverzeichnis entsprechend den
geltenden Zitierregeln dargestellt wird.

]

#note-label[CSL-JSON – Hörbuch als weiteres Einzelbeispiel]

Das folgende fiktive Beispiel zeigt eine gekürzte Hörbuchfassung. Die Sprecherin wird gesondert erfasst.

```json
[
  {
    "id": "beispiel-hoerbuch-2024",
    "type": "book",
    "title": "Einführung in die Lernforschung",
    "author": [
      {
        "family": "Beispiel",
        "given": "Mara"
      }
    ],
    "narrator": [
      {
        "family": "Stimme",
        "given": "Lena"
      }
    ],
    "issued": {
      "date-parts": [[2024]]
    },
    "genre": "Hörbuch",
    "publisher": "Beispiel Audioverlag",
    "note": "Gekürzte Hörbuchfassung",
    "URL": "https://example.org/hoerbuch/einfuehrung"
  }
]
```

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Autor:innen], [Verfassende des ursprünglichen Werks],
    [`narrator`], [Sprecher:innen], [Falls bekannt; Anzeige abhängig vom Zitationsstil],
    [`title`], [Werktitel], [Titel der tatsächlich verwendeten Ausgabe],
    [`issued`], [Erscheinungsjahr], [Jahr der verwendeten Hörbuchfassung],
    [`genre`], [Medienart], [Hörbuch, wenn die Kennzeichnung erforderlich ist],
    [`publisher`], [Verlag], [Verlag der verwendeten Hörbuchausgabe],
    [`note`], [Zusatzinformation], [Zum Beispiel gekürzte Fassung; nicht immer sichtbar],
    [`URL`], [Online-Fundstelle], [Falls für die konkrete Ausgabe relevant],
  ),
  [Zusätzliche Felder für Hörbücher],
)

#note-label[BibLaTeX – entsprechender Hörbucheintrag]

```bib
@book{beispiel-hoerbuch-2024,
  author    = {Beispiel, Mara},
  title     = {Einführung in die Lernforschung},
  date      = {2024},
  publisher = {Beispiel Audioverlag},
  note      = {Gekürzte Hörbuchfassung; gesprochen von Lena Stimme},
  url       = {https://example.org/hoerbuch/einfuehrung},
}
```

#note-label[Hayagriva YAML – entsprechender Hörbucheintrag]

```yaml
beispiel-hoerbuch-2024:
  type: book
  title: Einführung in die Lernforschung
  author: Beispiel, Mara
  date: 2024
  publisher: Beispiel Audioverlag
  url: https://example.org/hoerbuch/einfuehrung
  note: "Gekürzte Hörbuchfassung; gesprochen von Lena Stimme"
```

#note[
  #strong[Worauf achten?]
  Ob eine Hörbuchfassung gesondert gekennzeichnet werden muss,
  richtet sich nach den geltenden Zitierregeln. Besonders bei
  gekürzten oder anderweitig abweichenden Fassungen sowie bei
  Zitaten mit Zeitstempeln ist die eindeutige Kennzeichnung
  der verwendeten Ausgabe wichtig.

  Das CSL-JSON-Feld `narrator` kann die Sprecher:innen erfassen. Unser mitgelieferter IU-Stil gibt diese Rolle jedoch nicht ausdrücklich aus. Auch die Zusatzangaben der BibLaTeX- und Hayagriva-Beispiele werden nicht in jeder Importkombination gleich dargestellt. Überprüfe deshalb den erzeugten Literaturverzeichniseintrag.
]


== Foto, Grafik, Illustration und Bilddatenbank
<images>

#code-intro[
Abbildungen brauchen nicht nur einen Literaturdatensatz: Bei fremden Bildern sind auch Quellenhinweis unter der Abbildung und gegebenenfalls Lizenznachweis wichtig.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-bild-2022",
    "type": "graphic",
    "title": "Beispielhafte Lernumgebung",
    "author": [
      {
        "family": "Bild",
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
    "genre": "Fotografie",
    "publisher": "Beispielbildarchiv",
    "URL": "https://example.org/bildarchiv/lernen"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Urheber:in], [Nicht mit dem Plattformbetreiber verwechseln],
    [`title`], [Bildtitel], [Unbedingt, falls angegeben],
    [`issued`], [Jahr], [Wenn veröffentlicht],
    [`genre`], [Art des Bilds], [Z. B. Foto, Illustration, Grafik],
    [`publisher`], [Archiv / Datenbank], [Wenn sinnvoll],
    [`URL`], [Konkrete Objektseite], [Bei Onlinebildern],
  ),
  [Felder für Foto, Grafik, Illustration und Bilddatenbank],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-bild-2022,
  author       = {Bild, Robin},
  title        = {Beispielhafte Lernumgebung},
  date         = {2022},
  organization = {Beispielbildarchiv},
  url          = {https://example.org/bildarchiv/lernen},
  note         = {Fotografie},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-bild-2022:
  type: artwork
  title: Beispielhafte Lernumgebung
  author: Bild, Robin
  date: 2022
  url: https://example.org/bildarchiv/lernen
  note: Fotografie; Lizenzbedingungen prüfen
```


#note[
  #strong[Worauf achten?]
  Selbst erstellte Tabellen und Abbildungen benötigen in der Regel
  keinen eigenen Literaturverzeichniseintrag. Werden fremde Inhalte
  übernommen oder bearbeitet, sind die erforderlichen Quellenangaben
  und gegebenenfalls die Lizenzbedingungen zu beachten.
]


== Normen und Standards
<standards>
#code-intro[
Normen besitzen oft eine normierte Kennung und einen herausgebenden Normungsträger. Eine Norm wird nicht als gewöhnlicher Blogbeitrag oder Webseite erfasst.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-norm-2023",
    "type": "standard",
    "title": "Anforderungen an ein Beispielverfahren",
    "author": [
      {
        "literal": "Beispiel-Normungsinstitut"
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
    "publisher": "Beispiel-Normungsinstitut"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Normungsinstitution], [Unbedingt],
    [`title`], [Vollständiger Normtitel], [Unbedingt],
    [`issued`], [Ausgabejahr], [Unbedingt wenn angegeben],
    [`number`], [Normnummer inklusive Ausgabe], [Wichtig für eindeutige Identifikation],
    [`publisher`], [Veröffentlichende Institution], [Nur bei unterschiedlicher/verlangter Angabe],
    [`DOI / URL`], [Fundstelle], [Falls vorhanden],
  ),
  [Felder für Normen und Standards],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@manual{beispiel-norm-2023,
  author       = {{Beispiel-Normungsinstitut}},
  title        = {Anforderungen an ein Beispielverfahren},
  date         = {2023},
  number       = {BN 1234:2023},
  organization = {Beispiel-Normungsinstitut},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-norm-2023:
  type: misc
  title: Anforderungen an ein Beispielverfahren
  author: Beispiel-Normungsinstitut
  date: 2023
  serial-number: BN 1234:2023
  note: Norm; BN 1234:2023
```


#note[
  #strong[Worauf achten?]
  Für die eindeutige Identifikation einer Norm sind die Normnummer
  und gegebenenfalls die herausgebende Stelle wichtig.
  Ob diese Angaben im Literaturverzeichnis vollständig erscheinen,
  hängt von der Zitierengine und dem verwendeten Zitierstil ab.
  Prüfe deshalb die Ausgabe anhand der geltenden Zitierregeln.
]


== Software, App und digitale Werkzeuge
<software>

Ob Software im Literaturverzeichnis aufgeführt werden muss, richtet
sich nach den geltenden Zitierregeln und ihrer Verwendung in der
wissenschaftlichen Arbeit. Ein Nachweis ist insbesondere dann
relevant, wenn die Software selbst untersucht, aus ihr zitiert
oder eine bestimmte Version für die Nachvollziehbarkeit der
Ergebnisse benötigt wird. Programme, die lediglich beiläufig
erwähnt werden, erfordern nicht grundsätzlich einen
Literaturverzeichniseintrag.

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-software-2025",
    "type": "software",
    "title": "AnalyseTool",
    "author": [
      {
        "literal": "Beispielsoftware GmbH"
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
    "URL": "https://example.org/analysesoftware"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Firma / Institution], [Einzelpersonen mit `family` und `given` erfassen],
    [`title`], [Programmname], [Unbedingt],
    [`issued`], [Jahr der verwendeten Version], [Soweit verfügbar],
    [`version`], [Exakte Version], [Besonders wichtig bei reproduzierbarer Analyse],
    [`genre`], [Softwareart / Plattform], [Z. B. Computer Software, Windows],
    [`URL`], [Projekt- oder Produktseite], [Falls verfügbar],
    [`publisher`], [Vertrieb / App Store], [Falls von Hersteller verschieden],
  ),
  [Felder für Software, App und digitale Werkzeuge],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@misc{beispiel-software-2025,
  author  = {{Beispielsoftware GmbH}},
  title   = {AnalyseTool},
  version = {3.1},
  date    = {2025},
  url     = {https://example.org/analysesoftware},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-software-2025:
  type: misc
  title: AnalyseTool
  author: Beispielsoftware GmbH
  date: 2025
  url: https://example.org/analysesoftware
  note: Computer Software, Version 3.1
```


#note[
  #strong[Worauf achten?] Das BibLaTeX-Beispiel verwendet bewusst `@misc`, weil dieser Typ von Importpipelines breit unterstützt wird. Die Versionsangabe kann dabei stilabhängig erscheinen; im PDF prüfen.
]


== Digitales oder physisches Spiel
<games>

#code-intro[
  Spiele können selbst Gegenstand wissenschaftlicher Untersuchungen
  sein. Entscheidend ist, die tatsächlich verwendete Ausgabe
  eindeutig zu erfassen. Bei digitalen Spielen sind insbesondere
  Entwicklerstudio, Plattform und gegebenenfalls Versionsnummer
  relevant. Bei Brett- und Kartenspielen können zusätzlich der
  Verlag und die Spielart wichtig sein.
]

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-spiel-2024",
    "type": "software",
    "title": "Lernwelten",
    "author": [
      {
        "literal": "Beispielstudio"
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
    "genre": "Digitales Spiel, Android",
    "publisher": "Beispiel App Store",
    "URL": "https://example.org/spiele/lernwelten"
  }
]
```

#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Entwicklerstudio], [Einzelpersonen mit `family` und `given` erfassen],
    [`title`], [Spieletitel], [Unbedingt],
    [`issued`], [Jahr der verwendeten Version], [Wenn bekannt],
    [`version`], [Spielversion], [Bei digitalem Spiel, soweit vorhanden],
    [`genre`], [Softwareart / Plattform], [Bei digitalen Spielen, z. B. Mobile App, Android],
    [`medium`], [Art des physischen Spiels], [Bei Brett- oder Kartenspielen, z. B. Brettspiel],
    [`publisher`], [Vertrieb / Verlag], [Falls für die Ausgabe relevant],
    [`URL`], [Offizielle Produktadresse], [Falls vorhanden],
  ),
  [Felder für Digitales oder physisches Spiel],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@misc{beispiel-spiel-2024,
  author       = {{Beispielstudio}},
  title        = {Lernwelten},
  date         = {2024},
  version      = {2.0},
  publisher    = {Beispiel App Store},
  howpublished = {Digitales Spiel, Android},
  url          = {https://example.org/spiele/lernwelten},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-spiel-2024:
  type: misc
  title: Lernwelten
  author: Beispielstudio
  date: 2024
  publisher: Beispiel App Store
  url: https://example.org/spiele/lernwelten
  note: Digitales Spiel, Android, Version 2.0
```

#note-label[CSL-JSON – Brettspiel als weiteres Einzelbeispiel]

Physische Spiele wie Brett- und Kartenspiele werden ähnlich wie Bücher erfasst. Statt einer Softwareversion sind insbesondere die verantwortliche Person beziehungsweise das Entwicklerstudio, der Titel, das Erscheinungsjahr, der Verlag und die Spielart relevant.

```json
[
  {
    "id": "beispiel-brettspiel-2023",
    "type": "book",
    "title": "Lernpfade",
    "author": [
      {
        "family": "Beispiel",
        "given": "Mara"
      }
    ],
    "issued": {
      "date-parts": [[2023]]
    },
    "medium": "Brettspiel",
    "publisher": "Beispielverlag"
  }
]
```

#note-label[BibLaTeX – entsprechender Brettspieleintrag]

```bib
@book{beispiel-brettspiel-2023,
  author    = {Beispiel, Mara},
  title     = {Lernpfade},
  date      = {2023},
  publisher = {Beispielverlag},
  note      = {Brettspiel},
}
```

#note-label[Hayagriva YAML – entsprechender Brettspieleintrag]

```yaml
beispiel-brettspiel-2023:
  type: book
  title: Lernpfade
  author: Beispiel, Mara
  date: 2023
  publisher: Beispielverlag
  note: Brettspiel
```

#note[
  #strong[Worauf achten?] Für physische Spiele eignet sich ein buchähnliches Datenmodell. Das CSL-JSON-Feld `medium` kennzeichnet hier die Spielart. Die BibLaTeX- und Hayagriva-Beispiele verwenden dafür pragmatisch das Feld `note`.

  Ob die Kennzeichnung im generierten Literaturverzeichnis tatsächlich als `[Brettspiel]` erscheint, hängt von der Zitierengine und dem verwendeten Stil ab und muss überprüft werden.

  Bei digitalen Spielen gelten dagegen die zuvor beschriebenen Angaben zu Version, Plattform und Softwareart. Die Beispieldaten sind fiktiv.
]

== Social-Media-Beitrag (Text, Bild oder Video)
<social>

Zitiere die tatsächlich veröffentlichte Nachricht bzw. den konkreten Post mit nachvollziehbarem Konto, Datum, Kurztext und Plattform.


#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-social-2025",
    "type": "post",
    "title": "Digitale Teilhabe beginnt beim Zugang",
    "author": [
      {
        "literal": "Beispielorganisation"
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
    "container-title": "Beispielnetzwerk",
    "URL": "https://example.org/social/post-20"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author.literal`], [Konto / Institution], [Konto als Einheit; Personen gesondert erfassen],
    [`title`], [Beitragstext oder sprechender Kurztitel], [Gemäß Quelle, ggf. gekürzt und kenntlich gemacht],
    [`issued`], [Tag, Monat, Jahr], [Wenn verfügbar],
    [`container-title`], [Plattform], [Je nach CSL-Stil nicht unbedingt sichtbar],
    [`URL`], [Permanenter Link zum Beitrag], [Wenn verfügbar],
    [`genre`], [Medienart], [Optional: Bild-/Videobeitrag, Textpost],
  ),
  [Felder für Social-Media-Beitrag (Text, Bild oder Video)],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@online{beispiel-social-2025,
  author       = {{Beispielorganisation}},
  title        = {Digitale Teilhabe beginnt beim Zugang},
  date         = {2025-02-20},
  organization = {Beispielnetzwerk},
  url          = {https://example.org/social/post-20},
  note         = {Social-Media-Beitrag},
}
```

#block(breakable: false)[
#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-social-2025:
  type: post
  title: Digitale Teilhabe beginnt beim Zugang
  author: Beispielorganisation
  date: 2025-02-20
  url: https://example.org/social/post-20
  note: Beispielnetzwerk
```


#note[
  #strong[Worauf achten?] Prüfe Zitierwürdigkeit: Social-Media-Posts können Quellen zur Analyse sein, ersetzen jedoch keine wissenschaftliche Fachliteratur.
]
]

== Preprint / vorläufiges Manuskript
<preprint>

Ein Preprint ist eine vorläufig veröffentlichte Fassung eines
wissenschaftlichen Manuskripts, die noch unbegutachtet sein kann.
Prüfe, ob inzwischen eine endgültig veröffentlichte Fassung
vorliegt. Erfasse und zitiere stets die Version, die du tatsächlich
eingesehen hast. Bei einem Preprint sollte der vorläufige
Veröffentlichungsstatus erkennbar sein.

#note-label[CSL-JSON - vollständiges Einzelbeispiel]
```json
[
  {
    "id": "beispiel-preprint-2024",
    "type": "manuscript",
    "title": "Neue Zugänge zur Datenauswertung",
    "author": [
      {
        "family": "Vorab",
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
    "publisher": "Beispiel-Repositorium",
    "URL": "https://example.org/preprint/2024-01"
  }
]
```


#(guide.insert-table)(
  table(
    columns: (24%, 31%, 45%), inset: 5pt,
    [*Feld*], [*Bedeutung*], [*Erfassungshinweis*],
    [`author`], [Autor:innen], [Unbedingt],
    [`title`], [Manuskripttitel], [Unbedingt],
    [`issued`], [Einstell-/Publikationsjahr], [Wenn vorhanden],
    [`genre`], [Status der Fassung], [Preprint / unveröffentlichtes Manuskript],
    [`publisher`], [Repository / Einrichtung], [Wenn vorhanden],
    [`DOI / URL`], [Stabile Versionsadresse], [Wenn vorhanden],
    [`version`], [Version des Preprints], [Bei mehrfach aktualisierten Manuskripten],
  ),
  [Felder für Preprint / vorläufiges Manuskript],
)


#note-label[BibLaTeX - entsprechender Eintrag]
```bib
@unpublished{beispiel-preprint-2024,
  author = {Vorab, Mina},
  title  = {Neue Zugänge zur Datenauswertung},
  date   = {2024},
  note   = {Preprint, Beispiel-Repositorium},
  url    = {https://example.org/preprint/2024-01},
}
```


#note-label[Hayagriva YAML - entsprechender Eintrag]
```yaml
beispiel-preprint-2024:
  type: manuscript
  title: Neue Zugänge zur Datenauswertung
  author: Vorab, Mina
  date: 2024
  url: https://example.org/preprint/2024-01
  note: Preprint, Beispiel-Repositorium
```


#note[
  #strong[Worauf achten?] Ob ein Preprint als zitierwürdige Quelle für deine Arbeit geeignet ist, musst du fachlich bewerten.
]


#pagebreak()
= Ausführliches Feldlexikon nach Datenformat
<format-field-glossaries>

Die Quellentyp-Kapitel erklären die konkrete Verwendung. Dieses Feldlexikon
hilft, wenn du einen Eintrag aus Zotero, Citavi oder einer Datenbank
übernimmst und einzelne technische Namen nicht kennst.

== CSL-JSON: weitere nützliche Felder
<additional-csl-fields>

#(guide.insert-table)(
  table(
    columns: (24%, 76%), inset: 5pt,
    [*Feld*], [*Erklärung*],
    [`translator`], [Namensliste der Übersetzenden; relevant für übersetzte Werke],
    [`original-date`], [Ursprüngliches Veröffentlichungsdatum einer späteren Ausgabe],
    [`original-title`], [Originaltitel des Werks],
    [`event-title`], [Name einer Veranstaltung oder Konferenz],
    [`event-place`], [Ort einer Veranstaltung; nicht mit Verlag verwechseln],
    [`ISBN` / `ISSN`], [Standardisierte Kennungen für Bücher bzw. fortlaufende Publikationen],
    [`collection-title`], [Titel einer Reihe; nicht identisch mit `container-title`],
    [`medium`], [Trägermedium; Darstellung ist vom CSL-Stil abhängig],
    [`number-of-pages`], [Gesamtumfang eines Buchs; nicht mit `page` verwechseln],
    [`abstract`], [Zusammenfassung; dient eher der Datenverwaltung],
    [`note`], [Ergänzende Anmerkung zum Werk; Darstellung abhängig vom Zitierstil],
    [`status`], [Publikationsstatus, z. B. vorab oder angenommen, falls bekannt],
  ),
  [Zusätzliche CSL-JSON-Felder],
)

#strong[Pflicht im JSON-Schema] sind die Datensatzkennung `id` und der
Quellentyp `type`; welche weiteren Angaben für ein korrektes
Literaturverzeichnis gebraucht werden, hängt von der Quellenart ab.
Die Tabellen in den vorigen Kapiteln benennen deshalb die
praktisch erforderlichen bibliografischen Felder.

== BibLaTeX: Felder im Überblick
<bib-fields>

#(guide.insert-table)(
  table(
    columns: (26%, 74%), inset: 5pt,
    [*Feld*], [*Erklärung / typische Quellenart*],
    [`author`], [Autor:innen; mehrere Personen mit `and` trennen],
    [`editor`], [Herausgeber:innen eines Bandes],
    [`title`], [Titel des konkreten Werkes],
    [`subtitle`], [Separater Untertitel, falls so erfasst],
    [`booktitle`], [Titel des Sammelbands oder der Proceedings bei `@incollection` / `@inproceedings`],
    [`journaltitle`], [Name der Fachzeitschrift, Zeitung oder des Magazins],
    [`date`], [Veröffentlichungsdatum im ISO-Format oder als Jahr],
    [`year`], [Alternative ältere Jahresangabe, wenn `date` nicht verwendet wird],
    [`edition`], [Auflage eines Buchs],
    [`volume`], [Band oder Zeitschriftenjahrgang],
    [`number`], [Heftnummer oder Berichtsnummer; hängt vom Eintragstyp ab],
    [`pages`], [Seitenbereich des Artikels/Kapitels, z. B. `12--26`],
    [`publisher`], [Verlag oder veröffentlichende Stelle],
    [`institution`], [Hochschule, Forschungseinrichtung oder Behörde],
    [`organization`], [Veranstalter:in oder übergeordnete Organisation],
    [`type`], [Art einer Hochschulschrift oder eines Berichts],
    [`version`], [Version eines Datensatzes, Programms oder Materials],
    [`doi`], [DOI ohne URL-Präfix],
    [`url`], [Internetadresse],
    [`urldate`], [Abrufdatum (`JJJJ-MM-TT`); Verwendung und Ausgabe stilabhängig],
    [`note`], [Zusatzangaben, je nach Stil angezeigt oder ignoriert],
    [`translator`], [Übersetzer:innen],
    [`eventtitle`], [Titel der Veranstaltung],
    [`eventdate`], [Datum der Veranstaltung],
    [`isbn` / `issn`], [Identifikationsnummern von Büchern bzw. Zeitschriften],
  ),
  [Wichtige BibLaTeX-Felder],
)

== Hayagriva: Felder und verschachtelte Container
<hayagriva-fields>

#(guide.insert-table)(
  table(
    columns: (31%, 69%), inset: 5pt,
    [*Feld*], [*Erklärung / Verwendung*],
    [`type`], [Art des Mediums; z. B. `book`, `article`, `chapter`, `report`, `web`],
    [`title`], [Titel des Datensatzes],
    [`author`], [Name oder Liste der Verfassenden],
    [`editor`], [Herausgeber:innen eines Werks],
    [`date`], [Datum in ISO-Schreibweise],
    [`parent`], [Übergeordnetes Werk, etwa Fachzeitschrift oder Sammelband],
    [`parent.type`], [Art des übergeordneten Werks: `periodical`, `book`, `proceedings`, `blog` usw.],
    [`parent.title`], [Titel des übergeordneten Werks],
    [`parent.volume`], [Jahrgang des Periodikums],
    [`parent.issue`], [Heftnummer des Periodikums],
    [`page-range`], [Seitenbereich des Beitrags im übergeordneten Werk],
    [`publisher`], [Verlag der Publikation],
    [`organization`], [Organisation hinter der Veröffentlichung],
    [`genre`], [Spezifische Publikationsart],
    [`edition`], [Auflage des Werks],
    [`url`], [Webadresse; bei Bedarf mit Abrufdatum],
    [`serial-number.doi`], [DOI in der Kennungsstruktur],
    [`serial-number`], [Allgemeine Kennung, z. B. Normnummer],
    [`affiliated`], [Mitwirkende mit Rollen, z. B. Regie oder Übersetzung],
    [`chapter`], [Kapitelnummer innerhalb eines Werkes],
    [`time-range` / `runtime`], [Zeitbereich innerhalb eines Mediums bzw. Gesamtlaufzeit],
    [`archive`], [Archiv oder Sammlung],
    [`note`], [Zusatzinformation; stilabhängig sichtbar],
    [`language`], [Sprache des Werks],
  ),
  [Wichtige Hayagriva-Felder],
)

#note[
  Hayagriva kennt beispielsweise `parent` und `affiliated`, die in
  CSL-JSON anders modelliert werden. Es ist #strong[nicht] sicher,
  dass ein Import alle Rollen und Sonderfelder verlustfrei in den
  gewählten CSL-Stil überträgt.
]



#pagebreak()
= Sonderfälle mit eigenen Zitierregeln
<special-cases>

== Gesetze, Gerichtsurteile und juristische Texte
<legal-sources>

Für Gesetze, Gerichtsentscheidungen und andere juristische
Primärquellen gelten häufig besondere Zitierregeln. Je nach
Vorgabe werden sie direkt im Text oder in einem gesonderten
Verzeichnis nachgewiesen, statt wie gewöhnliche Fachliteratur
im Literaturverzeichnis zu erscheinen.

Deshalb enthält dieser Leitfaden kein allgemeingültiges
CSL-JSON-Beispiel für Gesetze oder Gerichtsurteile.
Die CSL-Quellentypen `legislation` und `legal_case` sind zwar
vorhanden, gewährleisten aber nicht automatisch die geforderte
juristische Zitierweise. Beachte die geltenden Regeln für
Normtitel, Paragraphen, Gerichte, Aktenzeichen und Fundstellen.

Juristische Fachaufsätze und Kommentare können dagegen
mit den passenden Quellentypen für Artikel oder Bücher
erfasst werden.

== Persönliche Kommunikation und nicht veröffentlichte Interviews
<personal-communication>

Persönliche Mitteilungen wie private E-Mails oder Gespräche sind für
Dritte normalerweise nicht zugänglich. Sie werden deshalb häufig
nur im Text nachgewiesen und nicht in das Literaturverzeichnis
aufgenommen. Die genaue Kennzeichnung richtet sich nach den
geltenden Zitierregeln.

Davon zu unterscheiden sind selbst erhobene Forschungsdaten,
beispielsweise Interviews oder Fokusgruppen. Ihre Erhebung und
Auswertung werden im Methodenteil dokumentiert.

#note[
  Bei öffentlich archivierten Interviews, veröffentlichten
  Interviewartikeln oder Podcastinterviews ist die jeweilige
  publizierte Quelle zu erfassen. Den Sonderfall „persönliche
  Kommunikation“ nicht pauschal als `article-journal` anlegen.
]

== KI-generierte Inhalte und KI-Werkzeuge
<ai-sources>

Bei KI-generierten Abbildungen können besondere Angaben zum
verwendeten Werkzeug und zur Erstellung erforderlich sein.
Welche Nachweise notwendig sind, richtet sich nach den geltenden
Zitierregeln und gegebenenfalls den Prüfungsvorgaben.

KI-generierte Antworten sind keine wissenschaftlichen Originalquellen.
Wird ein KI-Werkzeug selbst untersucht oder muss seine Verwendung
nachgewiesen werden, sind die bibliografische Erfassung und die
Dokumentation des Einsatzes voneinander zu unterscheiden.

Erfasse nur wirklich verwendete Softwareversionen, Anbieter und
nachprüfbare Programmadressen. Bei KI-generierten Abbildungen
gehört die Offenlegung des Werkzeugs bzw. Prompts nicht einfach
ungeprüft in ein Standardfeld `title`. Die Quellenangabe unter der
Abbildung und die Dokumentation des Einsatzes sind getrennt zu
beurteilen. Für ein technisches Beispiel zur Software siehe den
Abschnitt „Software, App und digitale Werkzeuge“.

== Mehrere Auflagen, Übersetzungen und fehlende Daten
<translations-missing>

- #strong[Auflagen:] Erfasse die tatsächlich verwendete Auflage.
  Ob sie gesondert ausgegeben wird, richtet sich nach dem Zitierstil.
- #strong[Übersetzung:] Erfasse die tatsächlich verwendete Ausgabe.
  Angaben zu Übersetzer:innen und zur Originalveröffentlichung
  ergänzt du, soweit sie nach den geltenden Zitierregeln
  erforderlich sind. In CSL-JSON stehen dafür unter anderem
  die Felder `translator` und `original-date` zur Verfügung.
  Ob diese Angaben im Literaturverzeichnis erscheinen,
  hängt vom verwendeten Zitierstil ab.
- #strong[Kein Erscheinungsdatum:] Kein Datum aus Dateieigenschaften
  oder dem Abrufzeitpunkt ableiten. Bei undatierten Quellen die
  entsprechenden Regeln zu `n.d.` beachten.
- #strong[Kein Autor:] Erst die Verantwortlichkeit von Institution,
  Redaktion oder Herausgeberschaft klären; nicht blind „Anonym“
  erfinden.
- #strong[Artikelnummer statt Seiten:] Eine Artikelnummer ist keine
  Seitenzahl. Prüfe, ob der gewählte Zitierstil sie korrekt ausgibt.

#pagebreak()
= In der wissenschaftlichen Arbeit zitieren
<citing>

== Normale Kurzbelege
<normal-cites>

Die Daten aus der ausgewählten Literaturliste werden über den
Zitierschlüssel angesprochen. Diese Beispiele sind für `content.typ`
bestimmt, dessen Starterdatei bereits `project.typ` importiert.

```typst
// Kurzbeleg ohne konkrete Fundstelle
#cite(<turing1950>)

// Kurzbeleg mit Seitenangabe
#cite(<turing1950>, supplement: [S. 435])
```

Das Argument `supplement` ist eine normale Typst-Funktionalität.
Sein Text wird #strong[nicht automatisch] nach `S.` oder `p.`
übersetzt. Mit den Citrus-Hilfsfunktionen kannst du andere
Fundstellen strukturiert angeben.

== Fundstellen bei direkten und indirekten Zitaten
<page-locators>

Bei direkten Zitaten ist eine genaue Fundstelle erforderlich.
Auch bei indirekten Zitaten können konkrete Seiten- oder
Abschnittsangaben nötig sein, insbesondere wenn auf eine
bestimmte Textstelle Bezug genommen wird. Bei allgemeinen
Verweisen auf ein Werk kann die Fundstelle je nach den
geltenden Zitierregeln entfallen.

Beispiele für Seitenangaben sind `S. 24–25` für einen
zusammenhängenden Seitenbereich und `S. 12, 34` für
nicht aufeinanderfolgende Seiten.

Bei Audio- und Videomaterial dienen Zeitstempel als
Fundstellen. Bei Webseiten ohne Seitenzahlen können
beispielsweise Abschnittsüberschriften oder Absatzangaben
zur Orientierung verwendet werden. Die genaue Darstellung
richtet sich nach den geltenden Zitierregeln.

Ein Beispiel für einen Zeitstempel als Fundstelle findest du
in Abschnitt 3.14 „Podcast-Episode“.

== Erweiterte Funktionen des Templates
<advanced-cites>

Die Funktionen `narrative-cite()`, `secondary-cite()` und
`cite-same-author()` setzen Citrus mit einer CSL-JSON-Datei voraus.
Die zusätzlichen Funktionen `multicite()`, `nocite()` und `locator()`
stehen ebenfalls nur im Citrus-Modus zur Verfügung. Bei Verwendung
der nativen Typst-Engine sind diese Funktionen nicht verfügbar.

```typst
// Autor:in im Satz
#narrative-cite(<turing1950>, page: 435)

// Mehrere verschiedene Werke gemeinsam zitieren
#multicite("turing1950", "norman2013")

// Quelle ohne sichtbaren Kurzbeleg registrieren
#nocite("typst-docs")

// Andere Fundstelle als eine Seitenzahl
#cite(<norman2013>, supplement: locator("chapter", "5"))
```

#strong[Sekundärzitate] sollten nur verwendet werden, wenn die Originalquelle
nicht zugänglich ist. Im Literaturverzeichnis wird häufig nur die
tatsächlich eingesehene Sekundärquelle aufgeführt. Maßgeblich sind
die geltenden Zitierregeln.

Das folgende Beispiel veranschaulicht ausschließlich die Syntax
und stellt keine tatsächliche Quellenbeziehung dar:

```typst
// Nur ein Syntaxbeispiel; keine tatsächliche Quellenbeziehung
#secondary-cite(
  "Frühere Autorin", 1901,
  <turing1950>, page: 435,
)
```

Weitere Funktionen und Parameter erklärt das Kapitel
„Zitieren und Literaturverzeichnis“ im
#doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/user-guide.de.pdf")[deutschen Benutzerhandbuch].


== Längere wörtliche Zitate

Längere wörtliche Zitate werden je nach den geltenden Zitierregeln
als eigenständige Blockzitate formatiert. Die erforderliche
Mindestlänge und die genaue Gestaltung können sich unterscheiden.

Die Funktion `block-quote()` setzt im aktuellen Template einen
linken Einzug von 1,27 cm. Falls deine Zitierregeln eine andere
Gestaltung verlangen, muss die Formatierung angepasst werden.
Die Funktion ergänzt keinen Quellenbeleg; füge ihn mit einer
genauen Fundstelle selbst hinzu.

```typst
#block-quote[
  Hier steht der Wortlaut eines längeren direkten Zitats.
  // Ergänze einen Quellenbeleg mit genauer Fundstelle.
]
```

Der Text im Codeblock ist ein Platzhalter, kein Originalzitat.
Ersetze ihn durch den überprüften Wortlaut einer tatsächlich
eingesehenen Quelle und ergänze einen Kurzbeleg mit genauer Fundstelle.

= Häufige Fehler und Lösungen
<troubleshooting>

#(guide.insert-table)(
  table(
    columns: (28%, 34%, 38%), inset: 5pt,
    [*Problem*], [*Wahrscheinliche Ursache*], [*Was tun?*],
    [JSON parse error], [Fehler bei Klammern, Kommas oder Anführungszeichen],
    [JSON-Syntax prüfen; kein `//` und kein Schlusskomma],
    [Unknown citation key], [Zitierschlüssel fehlt in der aktiven Datei],
    [`id` und Schreibweise vergleichen; richtige Datei aktivieren],
    [Buchbeitrag ohne Sammelband], [`container-title` oder `parent` fehlt],
    [Übergeordnetes Werk vollständig angeben],
    [Falsches Jahr], [Abrufdatum statt Publikationsdatum verwendet],
    [`issued` / `date` prüfen],
    [Institutionsname zerlegt], [Körperschaft als Person erfasst],
    [`author.literal` oder zusätzliche BibLaTeX-Klammern verwenden],
    [Falsche Seitenangabe], [`page` verwechselt mit Seitenzahl des Zitats],
    [Artikelbereich in Datenbank; Fundstelle im Textbeleg],
    [Erweiterte Funktion scheitert], [Falsche Engine oder Dateiformat],
    [Citrus + CSL-JSON wählen und neu kompilieren],
    [Unerwartete Bibliografieausgabe], [Stil verarbeitet den Datensatz anders],
    [Quellentyp und Felder prüfen; mit Zitierregeln vergleichen],
  ),
  [Häufige Fehler in Literaturdaten],
)

#pagebreak(weak: true)
= Checkliste vor der Abgabe
<submission-checklist>

- Sind alle verwendeten Quellen überprüfbar und tatsächlich gelesen?
- Sind die Quellen für die wissenschaftliche Fragestellung geeignet
  und entsprechen sie den geltenden Prüfungsvorgaben?
- Ist die #strong[richtige Quellenart] gewählt, statt alles als
  `webpage` oder `misc` zu erfassen?
- Sind Namen in der Originalreihenfolge eingetragen?
- Stimmt das Erscheinungsdatum der tatsächlich verwendeten Ausgabe?
- Sind Auflagen, Sammelbandherausgeber:innen, Heft- und Seitenangaben
  eingetragen, soweit sie zu dieser Quelle gehören?
- Ist ein vorhandener DOI korrekt? Ist die angegebene URL sinnvoll
  und zugänglich?
- Stimmen die verwendeten Zitierschlüssel exakt mit den
  `id`-Werten überein, und sind diese eindeutig?
- Sind direkte Zitate mit genauen Fundstellen belegt und werden
  bei indirekten Zitaten die geltenden Zitierregeln eingehalten?
- Werden die vom Zitierstil erzeugten Autorenlisten, Jahreszusätze,
  Interpunktion und Kursivierungen korrekt dargestellt?
- Sind selbst erzeugte Abbildungen und fremde Materialien entsprechend
  gekennzeichnet und lizenziert?
- Entsprechen die Sortierung und Formatierung des
  Literaturverzeichnisses den geltenden Zitierregeln?
- Sind auch die besonderen Vorgaben deiner Prüfungsleistung
  berücksichtigt?


= Grundlagen und Quellen dieser Dokumentation
<sources>

#strong[Projektinterne Grundlage:]
- `starter/config.typ`, `starter/references.json`,
  `starter/references.bib` und `starter/references.yaml`.
- `template/integrations/citation-engine.typ` sowie die
  mitgelieferten Zitier- und Bibliografiekomponenten.
- #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/user-guide.de.pdf")[Deutsches Benutzerhandbuch]
  (`docs/user-guide.de.typ`).
- #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/user-guide.pdf")[Englisches Benutzerhandbuch]
  (`docs/user-guide.typ`).

#strong[Technische Referenzen:]
- #doc-link("https://typst.app/docs/reference/model/bibliography/")[Typst: Bibliography].
- #doc-link("https://typst.app/docs/reference/model/cite/")[Typst: Cite].
- #doc-link("https://github.com/citation-style-language/schema/blob/master/schemas/input/csl-data.json")[CSL-JSON-Datenschema].
- #doc-link("https://github.com/typst/hayagriva/blob/main/docs/file-format.md")[Hayagriva: Dateiformat].
- #doc-link("https://www.overleaf.com/learn/latex/Bibliography_management_with_biblatex")[BibLaTeX-Übersicht].

#line(length: 100%, stroke: 0.5pt)
#emph[Academic Template - Literaturleitfaden · Deutsche Fassung ·
Paketversion 1.0.0.]
