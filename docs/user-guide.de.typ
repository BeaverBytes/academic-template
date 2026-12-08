/*
 * ==================================================================
 * ACADEMIC TEMPLATE - BENUTZERHANDBUCH (DE)
 * ==================================================================
 * Deutsche Ausgabe des Benutzerhandbuchs für Paketversion 1.0.1.
 *
 * Speicherort: docs/user-guide.de.typ im Quellrepository.
 * Im Wurzelverzeichnis des Repositories ausführen:
 *
 *   typst compile docs/user-guide.de.typ
 *   typst watch docs/user-guide.de.typ
 *
 * This guide uses the real make-document() API and its own configuration.
 * Its references.json file is stored in docs/ alongside this source.
 * It does not import or change a paper's config.typ or main.typ.
 * Code comments and identifiers are intentionally English.
 * ==================================================================
 */

#import "../template/lib.typ": make-document

#let guide-config = (
  language: "de",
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
    document-type: "Dokumentation",
    course: none,
    course-number: none,
    semester: none,
    title: "Benutzerhandbuch",
    subtitle: "Deutsch | Version 1.0.1",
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
  breakable: false,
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
  breakable: false,
)[#it]

#technical-note[
  #strong[Unabhängiges, inoffizielles Projekt.] Academic Template wird
  unabhängig entwickelt und weder von der IU Internationale Hochschule
  veröffentlicht noch von ihr unterstützt oder betreut. Die
  Voreinstellungen orientieren sich an den Formatierungs- und
  Zitiervorgaben der IU. Du kannst sie aber auch für andere Hochschulen
  oder Prüfungsleistungen anpassen. Prüfe immer, welche Vorgaben für
  deine eigene Arbeit gelten. Dieses Handbuch nutzt für seine direkt
  dargestellten Beispiele die tatsächlichen Template-Funktionen.
  Rein illustrative Ergebnisse sind entsprechend gekennzeichnet.
]

= Erste Schritte
<getting-started>
Academic Template trennt deine wissenschaftliche Arbeit von dem Code,
der sie formatiert. Das installierte Paket übernimmt das Layout und
stellt wiederverwendbare Funktionen bereit. In deinem Projekt liegen
hingegen deine Texte, Einstellungen, Literaturquellen und bei Bedarf
zusätzliche Materialien. Normalerweise musst du nur diese
projektspezifischen Dateien bearbeiten.

Das Template ist für die IU Internationale Hochschule vorkonfiguriert.
Die Einstellungen kannst du in `config.typ` anpassen. Hinweise zur
Installation und zu Updates findest du in den README-Dateien des Repositories
auf #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.de.md")[Deutsch]
oder #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.md")[Englisch].

== Eine neue Arbeit erstellen
<create-a-paper>
Du kannst eine neue Arbeit im Typst-Webeditor oder über die
Kommandozeile mit der Typst-CLI anlegen. Wähle den Weg, der am besten
zu deiner Arbeitsweise passt.

#strong[Im Typst-Webeditor:] Melde dich auf
#doc-link("https://typst.app/")[typst.app] an, wähle *Start from template*,
suche nach `academic-iu` und erstelle ein Projekt. Du kannst
die Dateien direkt im Browser bearbeiten, die Live-Vorschau nutzen
und das fertige PDF exportieren. Voraussetzung ist, dass das Template
auf Typst Universe verfügbar ist.

#strong[Mit der Typst-CLI und Typst Universe:] Installiere die Typst-CLI
in Version 0.15.0 oder neuer. Öffne ein Terminal in dem Ordner, in dem
die neue Arbeit angelegt werden soll. Sobald das Paket auf Typst
Universe veröffentlicht ist, führe Folgendes aus:

```bash
typst init @preview/academic-iu:1.0.1 my-paper
cd my-paper
typst compile main.typ
```

#strong[Mit einem lokal installierten Paket:] Installiere zuerst das
Paket anhand der README-Anleitung des Repositories. Verwende dazu
`install.sh` unter Linux oder macOS beziehungsweise `install.ps1` unter
Windows. Anschließend legst du die Arbeit so an:

```bash
typst init @local/academic-iu:1.0.1 my-paper
cd my-paper
typst compile main.typ
```

Beide Varianten erstellen einen neuen Projektordner und erzeugen
`main.pdf`. Der Import in `project.typ` legt fest, welche Paketversion
deine Arbeit verwendet. Projekte mit einem Paket aus Typst Universe
nutzen `@preview`, Projekte mit lokal installiertem Paket dagegen
`@local`. Das Installationsskript bereitet die lokale Startervorlage
automatisch vor. Den Import in einem neu angelegten lokalen Projekt
musst du daher nicht selbst ändern.

#strong[Schriftarten:] Die Startervorlage bevorzugt Arial und verwendet
Liberation Sans als Ersatz, wenn Arial nicht verfügbar ist – etwa im
Webeditor. Bei Bedarf kannst du die Schriftart in `config.typ` ändern.
Da sich durch eine Ersatzschrift Zeilen- und Seitenumbrüche verschieben
können, solltest du das fertige PDF immer mit den Vorgaben deiner
Hochschule abgleichen.

#pagebreak(weak: true)
== Wo werden die Befehle eingegeben?
<where-to-enter-the-commands>
`typst`-Befehle gibst du in einem #strong[Terminal] ein, nicht in
einer `.typ`-Datei. Unter Windows eignet sich PowerShell, unter Linux
oder macOS das jeweilige Terminal. Auch Visual Studio Code besitzt
ein integriertes Terminal unter *Terminal → New Terminal*.

`my-paper` ist nur ein Beispielname. Du kannst den Projektordner auch
`seminar-paper` nennen. Typst erstellt den Ordner im aktuellen
Arbeitsverzeichnis des Terminals. Mit `cd my-paper` wechselst du
anschließend hinein.

Öffne nach dem Anlegen den #strong[neuen Projektordner] in deinem
Editor, nicht das Quellrepository des Templates. In VS Code wählst du
*File → Open Folder*. Anschließend kannst du `config.typ` und
`content.typ` im Datei-Explorer öffnen. Jeder Editor, der reine
Textdateien speichern kann, ist geeignet.

#technical-note[
  Wenn das Terminal `command not found` meldet oder `typst` nicht
  erkennt, ist die Typst-CLI dort nicht verfügbar. Die Meldung
  `package not found` bedeutet dagegen, dass Typst das in
  `project.typ` angegebene Paket nicht findet. Prüfe dann zunächst
  Paketname, Version und Installationsweg, bevor du Dateien deiner
  Arbeit veränderst.
]

== Dein erstes vollständiges PDF erstellen
<your-first-complete-build>
Öffne zuerst `config.typ` und ersetze die Beispielangaben zu Titel,
Name, Kurs und den weiteren für deine Arbeit relevanten Daten.
Ersetze danach in `content.typ` den Beispieltext durch deinen eigenen
Text. Speichere beide Dateien.

Kompiliere aus deinem Projektordner immer #strong[`main.typ`]. Diese
Datei ist der Einstiegspunkt, der alle Bestandteile des Dokuments
zusammenführt. `content.typ`, `config.typ` und die übrigen
unterstützenden `.typ`-Dateien werden nicht einzeln kompiliert.

```bash
typst compile main.typ
```

Dadurch entsteht `main.pdf`. Soll das PDF bei jeder Änderung an einer
Quelldatei automatisch neu erstellt werden, verwende stattdessen
`typst watch main.typ`. Lass das Terminal während der Arbeit geöffnet;
mit `Ctrl+C` beendest du den Überwachungsmodus.

#strong[In Visual Studio Code mit Tinymist:] Bearbeite deine
Projektdateien wie gewohnt. Öffne `main.typ` und achte darauf, dass
diese Datei aktiv ist, wenn du das gesamte Dokument als PDF exportieren
oder in der Vorschau anzeigen möchtest. Die Befehlspalette öffnest du
unter Windows und Linux mit `Ctrl+Shift+P`, unter macOS mit
`Cmd+Shift+P`. Alternativ kannst du `Ctrl+P` beziehungsweise `Cmd+P`
drücken und `>` eingeben. Suche beispielsweise nach
`Typst: Export the Opened File as PDF` oder
`Typst Preview: Preview Opened File in Browser`. Welche Befehle
verfügbar sind, hängt von der installierten Erweiterung ab.

#strong[Im Typst-Webeditor:] Die Vorschau aktualisiert sich während
des Schreibens. Das fertige PDF kannst du direkt aus dem Browser
exportieren. Unabhängig vom gewählten Arbeitsweg solltest du im PDF
insbesondere Deckblatt, Text und Formatierung kontrollieren.

= Die Dateien deines Projekts kennenlernen
<know-your-project-files>
#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Datei oder Ordner], [Funktion], [Üblicherweise bearbeiten?],
  [`main.typ`],
  [Einstiegspunkt, der alle Dokumentteile für die Kompilierung zusammenführt.],
  [Nein],
  [`project.typ`],
  [Importiert das ausgewählte `@preview`- oder `@local`-Paket und stellt
  dessen Funktionen bereit.],
  [Nein],
  [`config.typ`],
  [Angaben zur Arbeit, Sprache, Layout, Verzeichnisse und Literaturverwaltung.],
  [Ja],
  [`content.typ`],
  [Kapitel und wissenschaftlicher Haupttext.],
  [Ja],
  [`appendices.typ`],
  [Optionale Anhänge und ergänzende Materialien.],
  [Bei Bedarf],
  [`abbreviations.typ`],
  [Definitionen für die Abkürzungsfunktionen.],
  [Bei Bedarf],
  [`references.json`],
  [Standard-Literaturdatenbank im CSL-JSON-Format.],
  [Ja],
  [`references.bib`],
  [Optionale Literaturdatenbank im BibLaTeX-Format.],
  [Optional],
  [`references.yaml`],
  [Optionale Literaturdatenbank im Hayagriva-YAML-Format.],
  [Optional],
  [`assets/`],
  [Bilder, Diagramme, Logos und andere benötigte Dateien. Lege den
  Ordner bei Bedarf an.],
  [Bei Bedarf],
  [`README.md`, `README.de.md`],
  [Kurzanleitungen zum Projekt auf Englisch und Deutsch.],
  [Normalerweise nicht],
  ),
  [Dateien einer neu angelegten Arbeit],
)

Die Beispieldatenbanken `.json`, `.bib` und `.yaml` enthalten
unterschiedliche Literaturdaten. Sie werden #strong[nicht automatisch
synchronisiert]. Pflege die Datei, die in `config.typ` ausgewählt ist.
`main.typ` und `project.typ` musst du normalerweise nicht ändern.
Den Implementierungscode des Pakets brauchst du auch nicht in deine
Arbeit zu kopieren.
#pagebreak(weak: true)
= Ein einfacher Arbeitsablauf
<a-simple-working-routine>
Die meiste Zeit arbeitest du in `content.typ`, `config.typ` und der
ausgewählten Literaturdatei. Bei Bedarf kommen `abbreviations.typ`,
`appendices.typ` und Dateien im Ordner `assets/` hinzu.

Bewahre die bearbeitbaren Quelldateien zusammen mit dem PDF auf.
Das PDF ist das fertige Ausgabeformat, nicht die Datei, in der du
schreibst. Lass in `content.typ` die vorhandene Importzeile
`#import "project.typ": *` stehen, damit die Template-Funktionen
verfügbar bleiben. Achte beim Bearbeiten von Konfigurations- und
Literaturdateien darauf, keine erforderlichen Klammern, Kommata
oder Anführungszeichen zu löschen.

== Typst-Beispiele richtig lesen
<reading-typst-examples>
Die Beispiele in diesem Handbuch unterscheiden zwischen #strong[Text]
und #strong[Code]. Einen Satz wie `Dies ist meine Einleitung.` kannst
du direkt in `content.typ` schreiben. Ein Funktionsaufruf wie
`#footnote[...]` beginnt mit `#` und nimmt Argumente entgegen.
Runde Klammern `(...)` enthalten meist Einstellungen oder
Funktionsargumente; eckige Klammern `[...]` umschließen Inhalte.
Kommentare, die mit `//` beginnen, ignoriert Typst.

Kopiere aus einem Codeblock nur den eigentlichen Code, nicht die
Sprachbezeichnung darüber. Manche Beispiele zeigen lediglich einen
Ausschnitt einer Konfigurations- oder Literaturdatei. Ersetze deshalb
niemals die gesamte Datei durch ein unvollständiges Beispiel. Wenn
nach einer Änderung ein Fehler auftritt, prüfe zuerst Klammern,
Kommata, Anführungszeichen und Einrückungen.

= Typst-Grundlagen: Schreiben und Formatieren
<typst-basics-writing-and-formatting>
In diesem Kapitel lernst du die #strong[Standard-Syntax von Typst]
kennen. Sie funktioniert sowohl mit diesem Template als auch in
gewöhnlichen Typst-Dokumenten. Sofern nichts anderes angegeben ist,
kannst du die Beispiele in `content.typ` ausprobieren. Für einfache
Textauszeichnung, Abstände, Fußnoten oder Links brauchst du
#strong[keine] zusätzlichen Imports.

#strong[Wichtiger Unterschied:] Globale Einstellungen zu Schrift,
Seitenlayout, Absatzabständen und Nummerierung gehören in
`config.typ`. Die Befehle dieses Kapitels dienen der Textstruktur und
gezielten Formatierung einzelner Stellen. Zu viele manuelle
Zeilenumbrüche oder feste Abstände erschweren die spätere Bearbeitung
einer wissenschaftlichen Arbeit.

== Text, Absätze und Zeilenumbrüche
<text-paragraphs-and-line-breaks>
Ein einfacher Zeilenumbruch in der #strong[Quelldatei] erzeugt
normalerweise noch keinen neuen Absatz. Zwischen zwei Absätzen lässt
du eine #strong[Leerzeile]. Sollen zwei Zeilen zum selben Absatz
gehören, aber in der Ausgabe sichtbar getrennt werden, setze einen
Backslash ans Ende der ersten Zeile.

```typst
Dieser Satz geht
in der nächsten Quellzeile weiter.

Das ist ein neuer Absatz.

Adresszeile eins \
Adresszeile zwei
```

#strong[Beispielhafte Ausgabe:] Die ersten beiden Quellzeilen bilden
einen gemeinsamen Absatz. Nach der Leerzeile beginnt ein neuer Absatz.
Die Adresse erscheint in zwei Zeilen, ohne dass zwei separate Absätze
entstehen.

Einen Absatzumbruch kannst du auch ausdrücklich mit `#parbreak()`
erzeugen; für einen erzwungenen Zeilenumbruch gibt es `#linebreak()`.
Der Backslash am Zeilenende ist die kürzere Schreibweise dafür.
Für wissenschaftlichen Fließtext solltest du reguläre Absätze
bevorzugen. Die Unterschiede erklärt auch die
#doc-link("https://typst.app/docs/reference/model/par/")[Typst-Dokumentation zu Absätzen].

#pagebreak(weak: true)
== Manuelle Seitenumbrüche
<manual-page-breaks>
Typst verteilt Text normalerweise automatisch auf die Seiten. Wenn
ein Seitenwechsel ausdrücklich nötig ist, füge `#pagebreak()` zwischen
zwei Blöcken ein:

```typst
= Erstes Kapitel

Kapiteltext.

#pagebreak()

= Nächstes Kapitel

Dieses Kapitel beginnt auf einer neuen Seite.
```

Ein manueller Seitenumbruch #strong[setzt die Seitenzählung nicht
zurück]. Die Nummerierung des Vorspanns und des Hauptteils stellst du
unter `formatting.page-numbering` in `config.typ` ein. Nutze keine
zusätzlichen manuellen Umbrüche, um die bereits automatisch verwalteten
Übergänge beim Deckblatt, Literaturverzeichnis oder Anhang nachzubauen.

== Horizontale und vertikale Abstände
<horizontal-and-vertical-spacing>
Mit `#h(...)` fügst du #strong[horizontalen Abstand] innerhalb einer
Zeile ein, mit `#v(...)` #strong[vertikalen Abstand] zwischen Blöcken.
Typst unterstützt Maßeinheiten wie `pt`, `mm` und `cm`.

```typst
Links #h(1cm) Rechts

Erster Block.

#v(12pt)

Zweiter Block.
```

#strong[Beispielhafte Ausgabe:] Zwischen „Links“ und „Rechts“ liegt
ein Abstand von 1 cm. Vor dem zweiten Block werden zusätzlich 12 pt
vertikaler Abstand eingefügt. Der sichtbare Gesamtabstand hängt auch
von den Absatzregeln des Templates ab.

Setze manuelle Abstände sparsam ein. Versuche vor allem #strong[nicht],
den Zeilen- oder Absatzabstand deiner Arbeit durch viele `#v()`-Aufrufe
nachzubilden. Diese Werte gehören in `config.typ`. Sollen zwei Wörter
beim Zeilenumbruch zusammenbleiben, verwende ein geschütztes
Leerzeichen \(`~`), zum Beispiel `Abbildung~1`.

== Überschriften und Dokumentgliederung
<headings-and-document-outline>
In Typst erzeugst du Überschriften mit einem oder mehreren
Gleichheitszeichen am #strong[Zeilenanfang], gefolgt von einem
Leerzeichen:

```typst
= Einleitung

== Forschungsfrage

=== Begriffsdefinitionen
```

Das Template steuert die Nummerierung, Schriftgrößen und die Tiefe des
Inhaltsverzeichnisses anhand deiner Einstellungen. Kapitelnummern wie
`1.`, `1.1` oder `1.1.1` schreibst du deshalb #strong[nicht] selbst
vor die Überschrift. Die `=`-Zeichen bestimmen die Struktur, das
Template gestaltet die Darstellung.

#pagebreak(weak: true)
== Hervorhebungen, Code im Text und Sonderzeichen
<emphasis-inline-code-and-escaping>

#guide-label[Direkte Ausgabe – Standard-Typst-Auszeichnung]
#live-example[
  Das ist *wichtig*, das ist _hervorgehoben_ und das ist
  #underline[unterstrichen]. Ein Dateiname im Fließtext sieht so aus:
  `config.typ`.
]

Die Auszeichnungssprache von Typst ähnelt Markdown, ist aber nicht
ganz identisch. Ein Text zwischen Sternchen wird #strong[fett]
dargestellt. Unterstriche markieren eine #emph[Hervorhebung]
\(normalerweise kursiv):

```typst
Das ist *wichtig* und das ist _hervorgehoben_.

Ändere die Vorgaben in `config.typ`.

Ein wörtliches Rautezeichen: \#
```

Mit Backticks kennzeichnest du wörtlichen Code wie Dateinamen.
Ein Backslash maskiert ein Sonderzeichen wie `#`, damit Typst es nicht
als Ausdruck interpretiert. Für besondere Formatierungen innerhalb
eines Satzes kannst du bei Bedarf eine Funktion wie
`#underline[Wichtige Formulierung]` verwenden. Die einheitliche
Dokumentgestaltung sollte aber weiterhin vom Template kommen.

== Aufzählungen, nummerierte Listen und Begriffslisten
<bulleted-numbered-and-term-lists>

#guide-label[Direkte Ausgabe – Listen]
#live-example[
  - Literaturrecherche
  - Datenerhebung
    - Interviews
    - Umfrage

  + Forschungsfrage formulieren
  + Belege zusammentragen
  + Ergebnisse bewerten

  / API: Application Programming Interface
  / HTTP: Hypertext Transfer Protocol
]

Ein Bindestrich beginnt einen Aufzählungspunkt, ein Pluszeichen einen
nummerierten Listenpunkt. Durch Einrückung entstehen Unterpunkte.
Ein Schrägstrich, gefolgt von einem Begriff und einem Doppelpunkt,
erzeugt eine Begriffsliste.

```typst
- Literaturrecherche
- Datenerhebung
  - Interviews
  - Umfrage

+ Forschungsfrage formulieren
+ Belege zusammentragen
+ Ergebnisse bewerten

/ API: Application Programming Interface
/ HTTP: Hypertext Transfer Protocol
```

#strong[Beispielhafte Ausgabe:] Zwei Aufzählungspunkte mit
Unterpunkten, eine nummerierte Liste mit drei Schritten und eine
Begriffsliste mit zwei Einträgen. Nummerierte Listen werden automatisch
durchnummeriert. Die Ziffern `1.`, `2.` oder `3.` musst du nicht selbst
als Text voranstellen. Diese gewöhnlichen Listen unterscheiden sich
von den #strong[automatisch erzeugten Verzeichnissen] \(Inhalt,
Abbildungen, Tabellen, Abkürzungen und Anhänge), die du in `config.typ`
konfigurierst.

#pagebreak(weak: true)
== Fußnoten und Links
<footnotes-and-links>
Typst unterstützt Fußnoten und Hyperlinks ohne zusätzliche Pakete:

```typst
Diese Beobachtung braucht eine Anmerkung#footnote[Eine Erläuterung.].

Lies die #link("https://typst.app/docs/")[Typst-Dokumentation].
```

#strong[Beispielhafte Ausgabe:] Im Text entsteht eine nummerierte
Fußnotenmarkierung, die zur Anmerkung am unteren Seitenrand gehört.
„Typst-Dokumentation“ wird im PDF zu einem anklickbaren Link.
Eine Fußnote ist #strong[kein Ersatz für einen korrekten Quellenbeleg],
wenn die wissenschaftlichen Vorgaben einen solchen verlangen.

== Labels und Querverweise
<labels-and-cross-references>
Gib einer Überschrift ein Label und verweise an anderer Stelle
mit `@` darauf:

```typst
= Methodik <sec-methodology>

Hier beschreiben wir unser methodisches Vorgehen.

Wie in @sec-methodology erläutert, ...
```

Typst löst den Verweis automatisch auf. Genauso kannst du auf
Abbildungen \(`@fig-architecture`) und Tabellen \(`@tab-evaluation`)
verweisen, die über die entsprechenden Template-Funktionen ein Label
erhalten haben. Halte Labels kurz und eindeutig.

== Formeln und einfache Mathematik
<formulas-and-basic-math>

Mathematische Ausdrücke schreibst du zwischen Dollarzeichen (`$`).
Wenn unmittelbar nach dem öffnenden und vor dem schließenden
Dollarzeichen #strong[kein Leerzeichen] steht, erscheint die Formel
im laufenden Text. Mit Leerzeichen an diesen Stellen wird sie als
eigenständige, zentrierte Formel dargestellt.

Beispiel:

```typst
Die Formel $a^2 + b^2 = c^2$ steht im Fließtext.

$ a^2 + b^2 = c^2 $
```

#guide-label[Direkte Ausgabe – einfache Mathematik]
#live-example[
  Die Formel $a^2 + b^2 = c^2$ steht im Fließtext.

  $ a^2 + b^2 = c^2 $
]

Typst unterstützt auch mathematische Funktionen und Zeichen, etwa
Summen, Wurzeln und Brüche.

Das folgende Beispiel zeigt die Summe der ersten $n$ positiven
ganzen Zahlen und eine einfache Quadratwurzel:

```typst
$ sum_(i=1)^n i = (n(n+1)) / 2 $

$ sqrt(16) = 4 $
```

#guide-label[Direkte Ausgabe – Summen und Quadratwurzeln]
#live-example[
  $ sum_(i=1)^n i = (n(n+1)) / 2 $

  $ sqrt(16) = 4 $
]

Im Mathematikmodus erzeugt `_` einen tiefgestellten und `^` einen
hochgestellten Ausdruck. `sum` steht für das Summenzeichen,
`sqrt(...)` erzeugt eine Quadratwurzel. Brüche lassen sich mit `/`
schreiben; Klammern gruppieren zusammengehörige Ausdrücke.

Weitere Funktionen, Symbole und komplexere Formeln beschreibt die
#doc-link("https://typst.app/docs/reference/math/")[Typst-Dokumentation zur Mathematik].

== Typst-Standardfunktionen und Template-Funktionen
<markup-versus-template-functions>
#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Aufgabe], [Standard-Typst], [Dieses Template],
  [Überschrift schreiben],
  [`= Überschrift`],
  [Die Darstellung wird in `config.typ` festgelegt.],
  [Neuen Absatz beginnen],
  [Leerzeile],
  [Der Absatzabstand wird zentral eingestellt.],
  [Seitenumbruch einfügen],
  [`#pagebreak()`],
  [Wichtige Dokumentteile verwalten ihre Übergänge bereits automatisch.],
  [Aufzählung erstellen],
  [`- Eintrag`],
  [Keine zusätzliche Hilfsfunktion nötig.],
  [Quelle zitieren],
  [`@turing1950` oder `#cite(<turing1950>)`],
  [Erweiterte Hilfen sind unter anderem `#narrative-cite()` und
  `#multicite()`.],
  [Abbildung einfügen],
  [`#image(...)`],
  [`#insert-figure()` ergänzt Beschriftung, Quellenhinweis,
  Nummerierung und Eintrag im Abbildungsverzeichnis.],
  [Tabelle einfügen],
  [`#table(...)`],
  [`#insert-table()` übernimmt die Tabellenkonventionen des Templates.],
  ),
  [Typst-Standardfunktionen und Funktionen des Templates],
)

Weitere Informationen bieten die offizielle
#doc-link("https://typst.app/docs/reference/syntax/")[Typst-Syntaxübersicht]
und die #doc-link("https://typst.app/docs/reference/layout/")[Dokumentation der Layoutfunktionen].
In den folgenden Kapiteln geht es um die zusätzlichen Funktionen
des Templates.

= Deine Arbeit konfigurieren
<configure-your-paper>
Öffne `config.typ` in deinem Projekt. Diese Datei definiert das
`config`-Dictionary, das das Template verwendet. Ändere die benötigten
Werte, aber behalte die erforderlichen Abschnitte und Felder bei.
Das Template prüft diese beim Kompilieren.
#pagebreak(weak: true)
== Sprache und Formatierung
<language-and-formatting>
Der folgende Ausschnitt zeigt die wichtigsten Einstellungen für Sprache und Formatierung in der `config.typ`:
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
    // Seiten- und Anhangsnummerierung: siehe Abschnitte 5.3 und 5.6.
  ),
  // Weitere Konfigurationsbereiche, z. B. Deckblatt und Literaturverwaltung.
)
```

Das ist nur ein #strong[Ausschnitt], keine vollständige `config.typ`.
Lass die übrigen Einstellungen in deiner Konfiguration stehen,
insbesondere die verschachtelten Dictionaries für die Seiten- und
Anhangsnummerierung. Du kannst einzelne Werte ändern, ohne die
gesamte Konfiguration neu anzulegen.

#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Einstellung], [Bedeutung], [Wert in der Startervorlage],
  [`language`],
  [Sprache automatisch erzeugter Bezeichnungen und Formate
  \(`"de"` oder `"en"`).],
  [`"de"`],
  [`formatting.paper`],
  [Papierformat.],
  [`"a4"`],
  [`formatting.margin`],
  [Seitenränder.],
  [`2cm`],
  [`formatting.font`],
  [Bevorzugte Schrift und Ersatzschrift, wenn die erste nicht verfügbar ist.],
  [`("Arial", "Liberation Sans")`],
  [`formatting.font-size`],
  [Schriftgröße des Fließtexts.],
  [`11pt`],
  [`formatting.line-spacing`],
  [Faktor für den Zeilenabstand.],
  [`1.5`],
  [`formatting.paragraph-spacing`],
  [Abstand nach einem Absatz.],
  [`6pt`],
  [`formatting.justify`],
  [Blocksatz im Fließtext.],
  [`true`],
  [`formatting.hyphenate`],
  [Automatische Silbentrennung.],
  [`true`],
  [`formatting.heading-sizes`],
  [Schriftgrößen der Überschriftenebenen 1–3.],
  [`(16pt, 14pt, 11pt)`],
  [`formatting.heading-numbering`],
  [Muster für die Überschriftennummerierung.],
  [`"1.1"`],
  [`formatting.footnote-size`],
  [Schriftgröße der Fußnoten.],
  [`10pt`],
  ),
  [Wichtige Konfigurationseinstellungen],
)

== Angaben auf dem Deckblatt
<title-page-fields>
Im Abschnitt `title-page` stehen die Angaben zu deiner Arbeit.
Der folgende Ausschnitt zeigt die Felder, die du am häufigsten
ändern wirst:

```typst
title-page: (
  university: "IU Internationale Hochschule",
  faculty: none,
  degree-program: none,
  document-type: "Hausarbeit",
  course: none,
  course-number: none,
  semester: none,
  title: "Titel der Arbeit",
  subtitle: none,
  author: "Vorname Nachname",
  student-id: none,
  supervisor: none,
  location: none,
  submission-date: datetime.today(),
  logo: none,
),
```

Die Felder `university`, `document-type`, `title` und `author` sind
Pflichtangaben. Optionale Felder dürfen auf `none` stehen bleiben.
Du kannst `datetime.today()` auch durch ein festes Abgabedatum
vom Typ `datetime` ersetzen. Prüfe vor der Abgabe das Datum und alle
persönlichen Angaben.

Wenn du ein Logo verwenden darfst, lege die Bilddatei im Ordner
`assets/` deines Projekts ab und setze das Feld `logo` beispielsweise
so:

```typst
logo: image("assets/logo.svg", width: 6cm),
```

Die Startervorlage enthält kein offizielles IU-Logo.
#pagebreak(weak: true)
== Seitennummerierung
<page-numbering>
Die Seitennummerierung stellst du in `config.typ` unter
`formatting.page-numbering` ein:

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
  [Einstellung], [Zulässige Werte / Beispiel], [Auswirkung],
  [`front-matter`],
  [Zum Beispiel `"I"`, `"i"`, `"1"` oder `none`],
  [Nummerierungsart im Vorspann \(Inhaltsverzeichnis und weitere
  vorangestellte Verzeichnisse). Typst unterstützt auch eigene
  Nummerierungsmuster und Funktionen. `none` blendet die gedruckte
  Seitenzahl aus.],
  [`main-matter`],
  [Zum Beispiel `"1"`, `"I"`, `"i"` oder `none`],
  [Nummerierungsart im Haupttext, Literaturverzeichnis und auf den
  folgenden Seiten. Andere gültige Typst-Muster und -Funktionen
  sind ebenfalls möglich.],
  [`main-start`],
  [Positive ganze Zahl, z. B. `1`],
  [Setzt die logische Seitenzählung zu Beginn des Hauptteils zurück.],
  [`position`],
  [Typst-Ausrichtung, z. B. `center + bottom` oder `right + bottom`],
  [Position der sichtbaren Seitenzahl.],
  [`show-on-title-page`],
  [`true` oder `false`],
  [Der Wert wird geprüft, derzeit aber nicht angewendet. Die
  Seitenzahl auf dem Deckblatt bleibt unabhängig davon verborgen.
  Belasse die Einstellung für das aktuelle Verhalten bei `false`.],
  ),
  [Einstellungen zur Seitennummerierung],
)

#strong[Beispiel:] Mit `front-matter: "I"`, `main-matter: "1"` und
`main-start: 1` werden die Seiten vor dem Haupttext mit römischen
Zahlen \(I, II, III, …) nummeriert. Die erste Seite des Hauptteils
beginnt mit 1. Die tatsächliche Position einer Seite im Dokument und
ihre angezeigte Seitenzahl können sich unterscheiden. Mit
`position: right + bottom` steht die Seitenzahl unten rechts.

Das Deckblatt steht vor den Verzeichnissen und zählt selbst als Seite.
Daher muss die erste sichtbare römische Seitenzahl nicht
#strong[I] sein. Kontrolliere das fertige PDF, statt davon auszugehen,
dass das Inhaltsverzeichnis mit einer bestimmten Zahl beginnt.
#pagebreak(weak: true)
== Automatisch erzeugte Verzeichnisse
<preliminary-lists>
Die Einstellungen für automatisch erzeugte Verzeichnisse sind eigene
Dictionaries auf oberster Ebene in `config.typ`. Sie gehören
#strong[nicht] in `formatting.page-numbering`:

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
  [Verzeichnis], [Gültige Werte für `enabled`], [Genaues Verhalten],
  [`table-of-contents`],
  [`true`, `false`],
  [Blendet das Inhaltsverzeichnis ein oder aus. `depth` ist eine
  positive ganze Zahl und legt die tiefste angezeigte
  Überschriftenebene fest: `1` zeigt nur Kapitel,
  `2` zusätzlich Abschnitte und `3` auch Unterabschnitte.
  Mit `include-appendices: true` werden Hauptanhänge,
  aber keine Unteranhänge aufgenommen.
  Der Standardwert ist `false`.],
  [`list-of-figures`],
  [`true`, `false`, `"auto"`],
  [Mit `true` erscheint das Verzeichnis ab einer geeigneten
  nummerierten Abbildung. `false` blendet es aus. Mit `"auto"` erscheint
  es erst ab #strong[drei] geeigneten nummerierten Abbildungen.],
  [`list-of-tables`],
  [`true`, `false`, `"auto"`],
  [Für Tabellen gilt dieselbe Regel. `"auto"` setzt mindestens
  #strong[drei] geeignete nummerierte Tabellen voraus.],
  [`abbreviation-list`],
  [`true`, `false`],
  [Enthält nur Abkürzungen, die tatsächlich mit `#abbr()` verwendet
  werden. Ein leeres Verzeichnis entfällt auch bei `enabled: true`.],
  [`list-of-appendices`],
  [`true`, `false`, `"auto"`],
  [Mit `true` erscheint das Verzeichnis ab einem Hauptanhang.
  `"auto"` setzt #strong[mindestens zwei Hauptanhänge] voraus.
  `false` blendet es aus.],
  ),
  [Einstellungen für automatisch erzeugte Verzeichnisse],
)

#strong[Beispiel:] Eine Arbeit mit zwei nummerierten Abbildungen und
`list-of-figures: (enabled: "auto")` erhält kein Abbildungsverzeichnis.
Wenn du stattdessen `true` einstellst, wird es angezeigt. Eine
nicht nummerierte Abbildung im Anhang zählt nicht für den Schwellenwert.

Inhalts-, Abbildungs-, Tabellen- und Abkürzungsverzeichnis stehen
vor dem Hauptteil. Das #strong[Anhangsverzeichnis] wird dagegen
#strong[nach dem Literaturverzeichnis und unmittelbar vor den Anhängen]
ausgegeben.

Die Beispiele verwenden `"auto"` für Abbildungs-, Tabellen- und
Anhangsverzeichnis. Prüfe, welche Werte in der `config.typ`
#strong[deines Projekts] stehen, und passe sie bei Bedarf an.
Auch bei `enabled: true` wird ein leeres Verzeichnis nicht ausgegeben.
Die Schwellenwerte sind eine Funktion des Templates und gelten
nicht automatisch als allgemeine wissenschaftliche Vorgabe.
#pagebreak(weak: true)
== Quellenhinweise
<source-notes>
```typst
source-notes: (
  show-own-work: true,
),
```

Wenn du bei `insert-figure()` oder `insert-table()` kein `source:`
angibst, fügt das Template bei `show-own-work: true` automatisch
einen Hinweis auf die eigene Darstellung hinzu. Mit `false` schaltest
du diesen automatischen Hinweis ab. Ein ausdrücklich angegebener
Quellenhinweis bleibt unabhängig von dieser Einstellung sichtbar.

== Nummerierung im Anhang
<appendix-numbering>
Die Nummerierungsmodi für den Anhang legst du in `config.typ` unter
`formatting.appendices-numbering` fest:

```typst
appendices-numbering: (
  numbering: "A1",
  figures: "per-appendix",
  tables: "per-appendix",
),
```

Die Modi für Abbildungen und Tabellen lassen sich unabhängig
voneinander auswählen:

#(guide.insert-table)(
  table(
  columns: 2,
  align: (col, row) => (left,left,).at(col),
  inset: 6pt,
  [Modus], [Gewünschte Wirkung im Anhang],
  [`"none"`],
  [Keine Nummer bei Abbildungen oder Tabellen im Anhang.],
  [`"per-appendix"`],
  [Kennzeichnung mit dem Anhangsbuchstaben und einer eigenen Zählung
  innerhalb jedes Hauptanhangs.],
  [`"continuous"`],
  [Fortsetzung der jeweiligen Zählung aus dem Hauptdokument.],
  ),
  [Nummerierungsmodi für Abbildungen und Tabellen im Anhang],
)

Die Startervorlage verwendet für Abbildungen und Tabellen standardmäßig
#strong[`"per-appendix"`]. Beide werden innerhalb jedes Hauptanhangs
neu gezählt und mit dessen Anhangsbuchstaben gekennzeichnet. Das
Benutzerhandbuch verwendet für seine Beispiele dieselbe Einstellung.
Wenn du die Nummerierung aus dem Haupttext fortsetzen möchtest, wähle
stattdessen `"continuous"`. Maßgeblich sind die Vorgaben für deine
Prüfungsleistung. Anders als bei den Verzeichnissen ist `"auto"` hier
#strong[kein] gültiger Wert.

= Deine Arbeit schreiben und gliedern
<write-and-structure-your-paper>
Schreibe deine Arbeit in `content.typ`. Lass die Zeile
`#import "project.typ": *` am Dateianfang stehen, damit du die
Template-Funktionen verwenden kannst. Hauptkapitel beginnen mit `=`,
untergeordnete Abschnitte mit `==` oder `===`. Nummerierung und
Formatierung übernimmt das Template. Kapitelnummern musst du nicht
selbst schreiben.

Die Überschriften in `content.typ` sind nur Platzhalter. Ersetze sie
durch eine Gliederung, die zu deiner Prüfungsleistung passt.
Weitere Einzelheiten zur Überschriften-Syntax findest du im Kapitel
#strong[Typst-Grundlagen]. Für zusätzliche Möglichkeiten hilft dir
die offizielle #doc-link("https://typst.app/docs/")[Typst-Dokumentation].

#pagebreak(weak: true)
= Zitieren und Literaturverzeichnis
<citations-and-bibliography>
Empfohlen wird die Kombination #strong[Citrus + CSL-JSON + IU-Zitierstil]:

```typst
bibliography: (
  enabled: true,
  engine: "citrus",
  file: "references.json",
  style: "iu",
),
```

Wenn du stattdessen nach APA zitieren möchtest, ändere in
`config.typ` `style: "iu"` zu `style: "apa"`. Das funktioniert auch mit
der empfohlenen Kombination aus Citrus und CSL-JSON. Weitere
Kombinationen aus Zitationsengine und Dateiformat werden unterstützt.
Dabei solltest du allerdings die exportierten Literaturdaten und die
tatsächlich erzeugten Kurzbelege sorgfältig prüfen. Der
#doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf")[Literaturleitfaden]
erklärt die Formate und das Zitationsverhalten ausführlicher.

Unterstützte Literaturformate:

#(guide.insert-table)(
  table(
  columns: 2,
  align: (col, row) => (left,left,).at(col),
  inset: 6pt,
  [Engine], [Unterstützte Literaturdateien],
  [`"citrus"`],
  [CSL-JSON \(`.json`), BibLaTeX \(`.bib`)],
  [`"native"`],
  [Hayagriva \(`.yaml`, `.yml`), BibLaTeX \(`.bib`)],
  ),
  [Unterstützte Literaturformate],
)

Die Startervorlage enthält neben `references.json` auch
Beispieldateien im Format `.bib` und `.yaml`. Diese Dateien werden
#strong[nicht miteinander synchronisiert]. Bearbeite die in
`config.typ` ausgewählte Datei und verwende die darin enthaltenen
Zitationsschlüssel.
Der #doc-link(
  "https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf"
)[Literaturleitfaden] behandelt die Quellenarten, Datenformate und
Regeln für die Ausgabe.


== Deine erste Quelle hinzufügen (CSL-JSON)
<add-your-first-source-csl-json>
Standardmäßig enthält dein Projekt die Literaturdatei
`references.json` im CSL-JSON-Format. Öffne sie, um eine Quelle
hinzuzufügen. Jeder Eintrag benötigt eine eindeutige `id`, die du
später in `content.typ` als Zitationsschlüssel verwendest.

Das nächste Beispiel zeigt ein Buch. Welche Felder du für andere
Quellenarten brauchst und wie alternative Dateiformate aussehen,
erfährst du im #doc-link(
  "https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf"
)[Literaturleitfaden].

Es folgt ein #strong[vollständiges JSON-Beispiel], kein Typst-Code.
Falls deine `references.json` bereits Einträge enthält, füge das
neue Objekt innerhalb der vorhandenen äußeren Liste ein. Zwischen
zwei Objekten muss jeweils ein Komma stehen:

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

Der Eintrag enthält #strong[erfundene Beispieldaten]. Ersetze sie
durch die überprüften bibliografischen Angaben einer Quelle, die du
tatsächlich verwendet hast. Erfinde keine fehlenden Angaben.
#block(breakable: false)[
  Anschließend kannst du ihre `id` in `content.typ` zitieren:

  ```typst
  Diese Aussage wird durch eine Quelle gestützt @examplebook2020.
  ```
]
Der Zitationsschlüssel muss mit der `id` genau übereinstimmen,
einschließlich Groß- und Kleinschreibung. Speichere beide Dateien,
kompiliere `main.typ` und kontrolliere Kurzbeleg und
Literaturverzeichnis im erzeugten PDF. Wenn du einen Beispiel-Eintrag
löschst, entferne oder ersetze auch die dazugehörigen Zitate.

#strong[Wichtig:] JSON erlaubt weder Kommentare mit `//` noch
Zeichenketten mit einfachen Anführungszeichen oder ein überflüssiges
Komma nach dem letzten Objekt einer Liste. Füge keinen Typst-Code in
eine JSON-Datei ein. Für `.bib` und `.yaml` gelten andere
Syntaxregeln; wähle dazu die passende Engine in `config.typ`.
Weitere Angaben zu Quellenarten und Pflichtfeldern findest du im
#doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf")[Literaturleitfaden] und in der offiziellen
#doc-link("https://docs.citationstyles.org/en/stable/specification.html")[CSL-Spezifikation].

== Normale Kurzbelege
<ordinary-citations>
Verwende einen Schlüssel, der in deiner Literaturdatenbank vorhanden
ist:

```typst
Die Frage, ob Maschinen denken können, wurde bereits früh
diskutiert @turing1950.

// Ausgeschriebene Funktionsschreibweise:
Die Frage, ob Maschinen denken können, wurde bereits früh
diskutiert #cite(<turing1950>).
```

Die Beispieldatenbank enthält den Schlüssel `turing1950`. Die
Schreibweise mit `@` ist eine kurze Möglichkeit, eine Quelle im
Fließtext zu zitieren. Mit `#cite()` verwendest du die ausgeschriebene
Funktionsschreibweise. Beide gehören zur Standard-Syntax
von Typst und sind unabhängig von den erweiterten Template-Funktionen.

Bei der nativen Engine kannst du mit `supplement` eine Seitenangabe
ergänzen. Für einen deutschsprachigen Text verwendest du `S.`,
für einen englischen Text `p.`:

```typst
// Deutsch
#cite(<turing1950>, supplement: [S. 435])

// Englisch
#cite(<turing1950>, supplement: [p. 435])
```

Typst übersetzt den Inhalt eines solchen Supplements nicht
automatisch. Wie Seitenangaben bei Citrus verarbeitet werden, erklärt
der Abschnitt zu `narrative-cite()` sowie der #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf")[Literaturleitfaden].

== Voraussetzungen für erweiterte Zitationsfunktionen
<advanced-citation-helpers-requirements>
Die Template-Funktionen `narrative-cite()`, `secondary-cite()` und
`cite-same-author()` funktionieren ausschließlich mit
#strong[Citrus + CSL-JSON]. Auch die Citrus-Funktionen `multicite()`,
`nocite()` und `locator()` gehören zum Citrus-Arbeitsablauf.
Gehe nicht davon aus, dass sie mit der nativen Literaturverwaltung
funktionieren. Die Starterdatenbank enthält die Schlüssel
`turing1950`, `norman2013` und `typst-docs`.

Deine `content.typ` importiert bereits `project.typ`. Die folgenden
Codebeispiele zeigen deshalb nur die Aufrufe, die du im Dokumenttext
ergänzt. Typst verwendet für Zitations-Labels spitze Klammern;
bei den `multicite()`-Beispielen stehen die Schlüssel dagegen in
Zeichenketten. Weitere Details findest du im #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf")[Literaturleitfaden].
#pagebreak(weak: true)
== Narrative Kurzbelege und Seitenbereiche
<narrative-citations-and-page-ranges>

#guide-label[Direkte Ausgabe – narrativer Kurzbeleg (Deutsch)]
#live-example[
  Ohne Seitenangabe: #(guide.narrative-cite)(<demo-turing1950>).

  Einzelne Seite: #(guide.narrative-cite)(<demo-turing1950>, page: 435).

  Seitenbereich: #(guide.narrative-cite)(<demo-turing1950>, page: "435–436").
]

#strong[Zweck:] Den Namen der Autorin oder des Autors in den Satz
einbauen, statt den gesamten Quellenbeleg in Klammern zu setzen.

```typst
#narrative-cite(<turing1950>)
#narrative-cite(<turing1950>, page: 435)
#narrative-cite(<turing1950>, page: "435–436")
```

#strong[Beispielhafte Ausgabe (Deutsch):] `Turing (1950)`,
`Turing (1950, S. 435)`, `Turing (1950, S. 435–436)`.

#strong[Beispielhafte Ausgabe (Englisch):] `Turing (1950)`,
`Turing (1950, p. 435)`, `Turing (1950, pp. 435–436)`.

Das Argument `page:` funktioniert in beiden Sprachen. Anhand der
eingestellten Sprache wird `p.`, `pp.` oder `S.` ausgegeben. Für andere
Fundstellen kannst du `location: [Kapitel 3]` oder die entsprechende
englische Bezeichnung verwenden. Gib entweder `page:` oder
`location:` an, nicht beides. Auch der gewählte Zitierstil kann die
Zeichensetzung beeinflussen.

== Sekundärzitate \(`secondary-cite`)
<secondary-citations-secondary-cite>

#guide-label[Direkte Ausgabe – Sekundärzitat]
#live-example[
  #(guide.secondary-cite)(
    "Frühere Forschende", 1901, <demo-turing1950>, page: 435,
  )
]
#technical-note[
  Die Bezeichnung „Frühere Forschende“ und das Jahr 1901 sind
  frei erfunden. Das Beispiel veranschaulicht lediglich
  die Formatierung eines Sekundärzitats und stellt keine
  tatsächliche Quellenbeziehung dar.
]

#strong[Zweck:] Eine Originalquelle angeben, die du #strong[nur durch
eine tatsächlich gelesene Sekundärquelle] kennst. Verwende nach
Möglichkeit die Originalquelle. Sekundärzitate sind nur sinnvoll,
wenn sie fachlich gerechtfertigt sind. Im Literaturverzeichnis wird
lediglich die eingesehene Sekundärquelle erfasst.

```typst
// Fiktives Formatierungsbeispiel, keine reale Quellenbeziehung.
#secondary-cite(
  "Frühere Forschende",
  1901,
  <turing1950>,
  page: 435,
)

// Die ursprüngliche Autorenschaft im Satz nennen.
#secondary-cite(
  "Frühere Forschende",
  1901,
  <turing1950>,
  page: 435,
  narrative: true,
)
```

#strong[Beispielhafte Ausgabe (Deutsch):]
`(Frühere Forschende, 1901, zitiert nach Turing, 1950, S. 435)`.

#strong[Beispielhafte Ausgabe (Englisch):]
`(Earlier Researcher, 1901, as cited in Turing, 1950, p. 435)`.
Die narrative Form lautet
`Earlier Researcher (1901, as cited in Turing, 1950, p. 435)`.

Parameter: `original-author` \(Name als Text bzw. Inhalt),
`original-year` \(Jahr) und `secondary-key` \(Label aus der
CSL-JSON-Datenbank). Optional sind `page:`, `location:` und
`narrative: true`.


== Mehrere Werke derselben Autorenschaft \(`cite-same-author`)
<multiple-publications-by-the-same-author-cite-same-author>

#guide-label[Direkte Ausgabe – mehrere Werke derselben Autorenschaft]
#live-example[
  #(guide.cite-same-author)((
    <iuReed2019>, <iuReed2021A>, <iuReed2021B>,
  ))
]

#strong[Zweck:] Zwei oder mehr Werke mit #strong[identischen
Autorenlisten] aus der CSL-JSON-Datei in einem gemeinsamen
Kurzbeleg zusammenfassen. Die Funktion sortiert die Werke
nach Jahr, entfernt doppelte Schlüssel und registriert alle
zitierten Veröffentlichungen.

```typst
// Beispieleinträge aus dem Handbuch, nicht aus der Startervorlage.
#cite-same-author((
  <iuReed2019>,
  <iuReed2021A>,
  <iuReed2021B>,
))
```

#strong[Beispielhafte Ausgabe:] `(Reed, 2019, 2021a, 2021b)`.
Die tatsächliche Schreibweise, Jahreszusätze und Zeichensetzung
richten sich nach den Literaturdaten und dem Zitationszustand.

Du übergibst der Funktion mehrere Zitationsschlüssel als
#strong[Array]. Dafür werden zwei Klammerpaare benötigt:
Das äußere gehört zum Funktionsaufruf, das innere
umschließt die Zitationsschlüssel. Die drei Schlüssel stammen aus der
Beispieldatenbank dieses Benutzerhandbuchs und sind nicht in der
einfachen Starterdatenbank enthalten. Die Werke von „Emma Reed“ mit
dem Verlag „Example Press“ sind #strong[fiktive Testdaten] und keine
nachgewiesenen Publikationen. Ersetze sie durch Schlüssel für Werke
mit identischer Autorenschaft aus deiner eigenen `references.json`.
Die Funktion weist Werke mit unterschiedlichen Autorenlisten zurück.

== Mehrere verschiedene Quellen in einem Kurzbeleg \(`multicite`)
<several-different-sources-in-one-citation-multicite>

#guide-label[Direkte Ausgabe – gemeinsamer Quellenbeleg]
#live-example[
  #(guide.multicite)("demo-turing1950", "demo-norman2013")
]

#strong[Zweck:] Mehrere unterschiedliche Quellen an derselben Stelle
zitieren. Citrus erzeugt daraus einen gemeinsamen Kurzbeleg nach dem
gewählten CSL-Stil.

```typst
#multicite("turing1950", "norman2013")

// Fundstelle für eine der Quellen ergänzen.
#multicite(
  (key: "turing1950", supplement: [S. 435]),
  "norman2013",
)
```

#strong[Beispielhafte Ausgabe:] Ein gemeinsamer Beleg, etwa
`(Norman, 2013; Turing, 1950)`, der beide Werke enthält.
Reihenfolge, Trennzeichen und genaue Darstellung hängen vom
gewählten CSL-Stil ab. Anders als bei `cite-same-author()` müssen
die Werke #strong[nicht] dieselben Autorinnen und Autoren haben.

`multicite()` akzeptiert Schlüssel als Zeichenketten oder Dictionaries
mit `key` und `supplement`. Alternativ kannst du einen Inhaltsblock
mit Quellenverweisen übergeben, beispielsweise
`#multicite[@turing1950 @norman2013]`.
#pagebreak(weak: true)
== Quellen ohne sichtbaren Kurzbeleg aufnehmen \(`nocite`)
<register-sources-without-an-in-text-citation-nocite>
Verwende `nocite()` nur, wenn eine Quelle bewusst im
Literaturverzeichnis erscheinen soll, ohne im Text zitiert zu werden.
Ob das in deiner Arbeit zulässig ist, hängt von den geltenden
wissenschaftlichen Vorgaben ab.

```typst
#nocite("typst-docs")
// #nocite("*") // Alle Einträge aufnehmen (nur falls zulässig).
```

== Strukturierte Fundstellen \(`locator`)
<structured-locators-locator>
Für Quellenzusätze in Citrus kannst du mit `locator()` auch andere
Fundstellen als einfache Seitenzahlen angeben. Zum Beispiel:

```typst
#cite(<norman2013>, supplement: locator("chapter", "5"))
```

Welche Bezeichnungen unterstützt werden und wie sie im PDF erscheinen,
hängt von Citrus und dem gewählten CSL-Stil ab.

== Längere direkte Zitate \(`block-quote`)
<block-quotations-block-quote>
Die Funktion `block-quote()` rückt längere wörtliche Zitate um
1,27 cm ein. Anders als die erweiterten Zitationsfunktionen oben
kannst du sie auch mit der nativen Literaturverwaltung verwenden.
Sie #strong[fügt aber keinen Quellenbeleg hinzu]. Ergänze diesen
selbst, wenn er erforderlich ist.

```typst
#block-quote[
  Hier steht das wörtliche Zitat aus einer tatsächlich
  eingesehenen Quelle.
  // Ergänze hier einen Kurzbeleg mit genauer Fundstelle.
]
```

Der Text im Codeblock ist #strong[nur ein Platzhalter] und kein
Originalzitat. Ersetze ihn durch den überprüften Wortlaut und füge
einen passenden Kurzbeleg mit Fundstelle hinzu, bevor du das Beispiel
in einer wissenschaftlichen Arbeit verwendest.

Alle zuvor aufgeführten beispielhaften Ergebnisse dienen der
#strong[Veranschaulichung]. Es handelt sich nicht um pixelgenaue
Abbildungen einer kompilierten Ausgabe. Vergleiche die tatsächliche
PDF-Ausgabe mit den Zitierregeln für deine Prüfungsleistung.

#pagebreak(weak: true)
= Abkürzungen
<abbreviations>
Definiere Abkürzungen in `abbreviations.typ` und verwende sie
anschließend mit `abbr()` in deinem Text. Beim ersten Auftreten gibt
das Template die Langform und die Abkürzung aus, danach nur noch
die Kurzform.

#guide-label[Direkte Ausgabe – erste und spätere Verwendung]
#live-example[
  Die Bezeichnung #(guide.abbr)("api") steht für eine Schnittstelle
  zwischen Programmen. Die Abkürzung #(guide.abbr)("api") wird später
  erneut verwendet. Zur Kommunikation kann #(guide.abbr)("http")
  eingesetzt werden.
]

Ergänze die Einträge im Dictionary in `abbreviations.typ`:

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

Nutze die zugehörigen Schlüssel in `content.typ`:

```typst
Die Bezeichnung #abbr("api") steht für eine Schnittstelle
zwischen Programmen. Die Abkürzung #abbr("api") wird später
erneut verwendet. Zur Kommunikation kann #abbr("http")
eingesetzt werden.
```

Beim ersten Aufruf gibt `#abbr("api")` „Application Programming
Interface (API)“ aus, bei späteren Aufrufen nur „API“. Mit
`#abbr("api", full: true)` erzwingst du die Lang- und Kurzform,
mit `#abbr("api", full: false)` nur die Kurzform. In beiden Fällen
wird die Abkürzung als verwendet registriert.

Im Abkürzungsverzeichnis erscheinen nur Einträge, die du mit
`abbr()` tatsächlich verwendet hast. Jede Abkürzung erscheint darin
genau einmal; die Einträge sind alphabetisch nach den Kurzformen
sortiert. Ungenutzte Definitionen erscheinen nicht. Wenn keine
Abkürzung verwendet wird, entfällt das Verzeichnis. Du kannst es auch
über `abbreviation-list.enabled` in `config.typ` deaktivieren.
#pagebreak(weak: true)
= Abbildungen und Tabellen
<figures-and-tables>
Die Template-Funktionen ergänzen gewöhnliche Typst-Inhalte um
einheitliche Beschriftungen, Nummerierung, optionale Anmerkungen,
Quellenhinweise und die Aufnahme in die entsprechenden Verzeichnisse.
Da `content.typ` in der Startervorlage bereits `project.typ` importiert,
kannst du die Funktionen dort ohne weiteren Import verwenden.

== Eine Abbildung einfügen
<insert-a-figure>

#guide-label[Direkte Ausgabe – tatsächliche Abbildungsfunktion]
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
      *Eingabe* #h(8pt) → #h(8pt) *Verarbeitung* #h(8pt) → #h(8pt) *Ausgabe*
    ]
  ],
  title: [Beispielhafter Forschungsablauf],
  note: [Dieses Diagramm wurde direkt in Typst erstellt.],
  label: <guide-workflow>,
)

Die direkte Ausgabe zeigt ein Diagramm, das innerhalb von Typst
gezeichnet wurde. Das folgende Codebeispiel zeigt eine andere
Möglichkeit: Es fügt eine bereits vorhandene Bilddatei ein.

```typst
#insert-figure(
  image("assets/diagram.png", width: 8cm),
  title: [Systemarchitektur],
  note: [Vereinfachte konzeptionelle Darstellung.],
  label: <fig-architecture>,
)
```

Speichere die Bilddatei im Ordner `assets/` deines Projekts.
Liegt sie an einem anderen Ort, passe den Pfad im
`image(...)`-Aufruf entsprechend an.

Wenn du keine Quelle angibst, ergänzt das Template automatisch
einen Hinweis auf die eigene Darstellung. Voraussetzung dafür
ist, dass `source-notes.show-own-work` in `config.typ` auf
`true` steht.

Beruht die Abbildung auf einem fremden Werk, gib stattdessen
einen ausdrücklichen Quellenhinweis an:

```typst
source: [In Anlehnung an Smith (2024, S. 12).],
```

Das Argument `source:` steuert den Quellenhinweis unterhalb der
Abbildung. Es #strong[ersetzt keinen erforderlichen Kurzbeleg oder
Eintrag im Literaturverzeichnis]. Name und Jahr im Beispiel sind
Platzhalter. Nutze die überprüften Angaben und die für deine
Prüfungsleistung vorgeschriebene Zitierweise.

Auf eine mit einem Label versehene Abbildung kannst du beispielsweise
mit `@fig-architecture` verweisen.
#pagebreak(weak: true)
== Eine Tabelle einfügen
<insert-a-table>

#guide-label[Direkte Ausgabe – tatsächliche Tabellenfunktion]
#(guide.insert-table)(
  table(
    columns: (1fr, 1fr),
    inset: 7pt,
    [Bestandteil], [Beschreibung],
    [Konfiguration], [Projektspezifische Einstellungen],
    [Template], [Gemeinsames Dokumentlayout],
    [Literaturverwaltung], [Literaturdatenbank],
  ),
  [Bestandteile eines Typst-Projekts],
  note: [Eine kompakte Tabelle, erstellt mit insert-table().],
  label: <tab-evaluation>,
)

```typst
#insert-table(
  table(
    columns: (1fr, 1fr),
    inset: 7pt,
    [Bestandteil], [Beschreibung],
    [Konfiguration], [Projektspezifische Einstellungen],
    [Template], [Gemeinsames Dokumentlayout],
    [Literaturverwaltung], [Literaturdatenbank],
  ),
  [Bestandteile eines Typst-Projekts],
  note: [Eine kompakte Tabelle, erstellt mit insert-table().],
  label: <tab-evaluation>,
)
```

Standardmäßig bleibt mit `border-style: "all"` das Tabellenraster
erhalten. Mit `border-style: "horizontal"` erhältst du ausschließlich
Trennlinien #strong[zwischen den Zeilen], ohne Außenrahmen oder
vertikale Linien:

```typst
#insert-table(
  table(
    columns: (1fr, 1fr),
    align: left,
    [Kriterium], [Ergebnis],
    [Genauigkeit], [Hoch],
    [Kosten], [Niedrig],
  ),
  [Zusammenfassung der Bewertung],
  border-style: "horizontal",
)
```

#guide-label[Direkte Ausgabe – horizontale Tabellenlinien]
#(guide.insert-table)(
  table(
    columns: (1fr, 1fr),
    align: left,
    [Kriterium], [Ergebnis],
    [Genauigkeit], [Hoch],
    [Kosten], [Niedrig],
  ),
  [Zusammenfassung der Bewertung],
  border-style: "horizontal",
)

Mit `align:` richtest du den Inhalt von Tabellenzellen aus,
beispielsweise mit `align: (left, right)` für zwei Spalten.
Die Position der Tabelle bleibt davon unberührt.
`border-style:` steuert unabhängig davon die Tabellenlinien.
Falls deine Paketversion eine gezeigte Option nicht unterstützt,
findest du Hinweise in der README-Datei des Repositories.

Übergib die gewöhnliche Typst-Tabelle und ihre Beschriftung als
erstes und zweites Argument an `insert-table()`. Zusätzlich kannst du
`source:`, `note:` und `label:` verwenden. Der automatische Hinweis
auf die eigene Darstellung folgt wie bei Abbildungen der Einstellung
`source-notes.show-own-work` in `config.typ`.

Mit `@tab-evaluation` verweist du auf die Tabelle. Prüfe bei einer
tatsächlichen Abgabe, ob die Beschriftungen und ergänzenden Hinweise
den Anforderungen deines Kurses entsprechen.

= Anhänge
<appendices>
Ergänzende Materialien gehören in `appendices.typ`. Die Startervorlage
enthält ein auskommentiertes Beispiel, sodass eine neu angelegte
Arbeit zunächst keinen Anhang hat.

```typst
#import "project.typ": (
  insert-appendix,
  insert-appendix-section,
)

#insert-appendix(
  [Forschungsmaterialien],
  label: <app-research>,
  intro: [Kurze Einführung in die beigefügten Materialien.],
)[
  #insert-appendix-section(
    [Fragebogen],
    label: <app-questionnaire>,
  )[
    Hier steht der Inhalt des Fragebogens.
  ]
]
```
#block(breakable: false)[
Mit `insert-appendix()` erzeugst du einen Hauptanhang, mit
`insert-appendix-section()` einen Unterabschnitt darin. Jeder
Hauptanhang beginnt auf einer neuen Seite. Im Beispiel enthält
`intro:` eine kurze Einführung; deshalb beginnt der erste Unterabschnitt
auf einer neuen Seite. Ohne `intro:` kann der erste Unterabschnitt
direkt unter der Überschrift des Hauptanhangs auf derselben Seite
beginnen. Weitere Unterabschnitte beginnen jeweils auf einer neuen
Seite.
]
Die Einstellungen unter `formatting.appendices-numbering` in
`config.typ` steuern die Nummerierung von Anhängen sowie der dort
enthaltenen Abbildungen und Tabellen. Je nach gewähltem Schema können
die Überschriften beispielsweise „Anhang A: Forschungsmaterialien“
und „Anhang A1: Fragebogen“ lauten. Die tatsächlichen Präfixe
richten sich nach der Dokumentsprache.

Ob das Anhangsverzeichnis erscheint, legst du in `config.typ` fest.
Die entsprechende Einstellung heißt `list-of-appendices.enabled`.

Mit `"auto"` erscheint das Verzeichnis ab #strong[zwei Hauptanhängen].
Unterabschnitte zählen dabei nicht mit. Mit `true` wird es bereits
ab einem Hauptanhang angezeigt, mit `false` vollständig ausgeblendet.

Hauptanhänge können zusätzlich im Inhaltsverzeichnis erscheinen.
Aktiviere dazu `table-of-contents.include-appendices` mit `true`.
Unteranhänge werden nicht aufgenommen.

Diese Einstellung ist unabhängig von
`list-of-appendices.enabled`. Fehlt die Einstellung oder
ist sie auf `false` gesetzt, werden Hauptanhänge nicht
im Inhaltsverzeichnis aufgeführt.
#pagebreak(weak: true)
= Arbeiten speichern, aktualisieren und wiederverwenden
<save-update-and-reuse-your-work>
Jede Arbeit hat einen eigenen Ordner mit eigener Konfiguration,
eigenen Inhalten und Literaturquellen. Du kannst mehrere Arbeiten
unabhängig voneinander bearbeiten und dabei dasselbe installierte
Template verwenden. Öffne für eine weitere Arbeit ein Terminal im
gewünschten übergeordneten Ordner und führe den passenden Befehl aus:

```bash
typst init @preview/academic-iu:1.0.1 another-paper
```

Bei einem lokal installierten Paket lautet der Befehl:

```bash
typst init @local/academic-iu:1.0.1 another-paper
```

Beide Befehle erzeugen einen neuen Ordner `another-paper`. Für
`@preview` muss das Paket auf Typst Universe veröffentlicht sein.
Für `@local` muss es zuvor auf deinem Rechner installiert worden sein.

Erstelle Sicherungskopien des #strong[gesamten Projektordners],
einschließlich aller `.typ`-Dateien, der verwendeten Literaturdatei
sowie aller Bilder und sonstigen Materialien. Ein generiertes PDF
hilft bei der Durchsicht und Abgabe, ersetzt aber nicht die
bearbeitbaren Quellen. Wer dein Projekt auf einem anderen Rechner
kompilieren möchte, benötigt auch die entsprechende Template-Version.

Der Import in `project.typ` bestimmt, welches Paket und welche
Version die Arbeit verwendet. Ein Projekt mit `@preview` bleibt
bei der dort angegebenen veröffentlichten Version, solange du
den Import nicht bewusst änderst. Kompiliere die Arbeit nach
einem Versionswechsel erneut und prüfe das Ergebnis.

Um ein `@local`-Paket zu aktualisieren, kannst du dein geklontes
Quellrepository mit `git pull` auf den neuesten Stand bringen oder
das aktuelle ZIP-Archiv herunterladen und entpacken. Führe danach
`install.sh` beziehungsweise `install.ps1` aus dem aktualisierten
Repository-Ordner erneut aus. Dadurch wird das lokal installierte
Paket aktualisiert. Vorhandene Arbeiten, die denselben Namen und
dieselbe Version unter `@local` importieren, verwenden beim nächsten
Kompilieren den aktualisierten Bibliothekscode. Das
Installationsskript überschreibt #strong[keine] ihrer Projektdateien,
auch nicht `project.typ`. Arbeiten mit anderen Paketversionen
bleiben unverändert.

Bewahre vor einem Update einer abzugebenden Arbeit das bisherige PDF
zum Vergleich auf. Kontrolliere nach dem erneuten Kompilieren
Seitenumbrüche, Zitate, Überschriften, Abbildungs- und
Tabellenbeschriftungen sowie das Literaturverzeichnis. Ausführliche
Hinweise zur Installation und Aktualisierung findest du in der
README-Datei des Repositories.

= Spracheinstellungen und Dokumentausgabe
<localization-and-document-output>
Mit `language: "de"` verwendet das Template deutsche automatische
Bezeichnungen und Datumsformate. Mit `language: "en"` werden
US-englische Bezeichnungen und Formate verwendet. Das betrifft
beispielsweise Quellenhinweise, Anhangsüberschriften sowie die
Präfixe von Abbildungen und Tabellen. Deine Kapitelüberschriften,
Literaturdaten oder Deckblattangaben werden dadurch #strong[nicht]
übersetzt.

Eine englische Abbildungsbeschriftung verwendet beispielsweise
#strong[Figure], eine deutsche die Abkürzung #strong[Abb.]
Auch automatisch erzeugte Hinweise auf die eigene Darstellung
sind sprachabhängig.

Wenn du die Sprache wechselst, passe gegebenenfalls `document-type`,
die Kapitelüberschriften, die Zitierkonventionen und den eigentlichen
Text an. Kontrolliere anschließend erneut das PDF.

= Fehlerbehebung und Qualitätskontrolle
<troubleshooting-and-quality-checks>
#(guide.insert-table)(
  table(
  columns: 3,
  align: (col, row) => (left,left,left,).at(col),
  inset: 6pt,
  [Problem], [Wahrscheinliche Ursache], [Was du prüfen solltest],
  [Paket nicht gefunden],
  [Die angegebene `@preview`-Version ist nicht verfügbar oder das
  lokale `@local`-Paket fehlt beziehungsweise hat einen anderen
  Namen oder eine andere Version.],
  [Prüfe den Import in `project.typ`. Führe bei `@local` das
  Installationsskript erneut aus. Bei `@preview` kontrolliere,
  ob die Version veröffentlicht wurde. Falls die Kommandozeile
  funktioniert, starte Tinymist neu.],
  [Fehler beim Einlesen von JSON],
  [Die ausgewählte JSON-Literaturdatei ist leer oder fehlerhaft.],
  [Kontrolliere die in `config.typ` ausgewählte Datei und ihre
  JSON-Syntax. Kompiliere danach erneut.],
  [Unbekannter Zitationsschlüssel],
  [Der Schlüssel fehlt in der ausgewählten Literaturdatei.],
  [Prüfe die Schreibweise des Schlüssels und die Auswahl der
  Literaturdatei in `config.typ`.],
  [Fehler bei erweiterten Zitierfunktionen],
  [Eine andere Zitationsengine oder ein nicht unterstütztes
  Dateiformat ist ausgewählt.],
  [Verwende Citrus mit CSL-JSON für die erweiterten Funktionen oder
  nutze normale Kurzbelege.],
  [Schriftart nicht gefunden],
  [Die konfigurierte Schriftart ist nicht verfügbar.],
  [Installiere die benötigte Schrift oder wähle unter
  `formatting.font` eine verfügbare Alternative. Prüfe das Layout.],
  [Unerwünschtes Logo],
  [Für das Deckblatt wurde ein Logo konfiguriert.],
  [Setze `logo: none` unter `title-page` in `config.typ`.],
  [Kein Abkürzungsverzeichnis],
  [Es wurde noch keine Abkürzung mit `#abbr()` verwendet oder das
  Verzeichnis ist deaktiviert.],
  [Verwende `#abbr()` mit einem definierten Schlüssel und prüfe
  `abbreviation-list.enabled`.],
  [Kein Anhangsverzeichnis],
  [Das Verzeichnis ist deaktiviert oder der automatische
  Schwellenwert wurde nicht erreicht.],
  [Prüfe `list-of-appendices.enabled`. Im Modus `"auto"` sind
  mindestens zwei Hauptanhänge erforderlich.],
  [Unerwartete Nummern bei Abbildungen oder Tabellen im Anhang],
  [Ein anderer Anhangsnummerierungsmodus ist eingestellt.],
  [Prüfe `formatting.appendices-numbering` in `config.typ`.],
  [Unerwartetes Argument in einer Template-Funktion],
  [Die installierte Paketversion unterstützt die verwendete Option
  nicht.],
  [Kontrolliere die Paketversion in `project.typ` und aktualisiere
  gegebenenfalls die lokale Installation.],
  ),
  [Häufige Probleme und ihre Lösungen],
)

Wenn eine Fehlermeldung erscheint, lies zuerst die
#strong[erste relevante Meldung] im Terminal beziehungsweise im
*Problems*-Fenster deines Editors. Häufig nennt sie eine Datei und
Zeilennummer. Öffne die Stelle und prüfe den umgebenden Code.
Eine fehlende Klammer oder ein Komma kann auch in der vorherigen
Zeile stehen.

Speichere deine Änderungen und kompiliere `main.typ` aus dem
Projektordner. Falls Tinymist beim Bearbeiten von `content.typ`
Labels nicht auflösen kann, öffne `main.typ` oder lege sie mit
*Pin Main* als Hauptdokument fest. Vor dem PDF-Export über die
Befehlspalette von VS Code sollte `main.typ` die aktive Datei sein.

Änderungen im Quellrepository aktualisieren ein bereits lokal
installiertes `@local`-Paket nicht automatisch. Wenn eine
Template-Änderung in deiner Arbeit nicht ankommt, führe das
Installationsskript erneut aus und kompiliere die Arbeit neu.
Bei `@preview` solltest du stattdessen die in `project.typ`
angegebene Paketversion kontrollieren.

Prüfe vor der Abgabe Deckblatt, Datumsangaben, Seitenzahlen,
Abstände, Seitenumbrüche, Abbildungen, Tabellen, Quellenhinweise,
Kurzbelege, Literaturverzeichnis und Barrierefreiheit. Beachte
die Anforderungen deiner Prüfungsleistung. Eine erfolgreiche
Kompilierung bedeutet #strong[nicht automatisch], dass alle
wissenschaftlichen oder institutionellen Vorgaben erfüllt sind.

= Weiterführende Informationen
<further-reading>
- #doc-link("https://typst.app/docs/")[Offizielle Typst-Dokumentation] —
  Referenz für Sprache, Auszeichnungssyntax und Kommandozeile.
- README-Dateien des Repositories auf
  #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.de.md")[Deutsch]
  und #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/README.md")[Englisch]
  — Einrichtung, Installation und Aktualisierung. Neue Arbeiten
  enthalten ebenfalls kurze README-Dateien in beiden Sprachen.
- Literaturleitfaden auf
  #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.de.pdf")[Deutsch]
  und #doc-link("https://github.com/BeaverBytes/academic-template/blob/main/docs/bibliography-guide.pdf")[Englisch]
  — Literaturdaten, Zitierverfahren, Dateiformate und
  Literaturverzeichnis.
- #doc-link("https://github.com/BeaverBytes/academic-template/tree/main/demo")[Demoprojekt]
  — eine Beispielarbeit mit den Funktionen des Templates und dem
  fertig formatierten Dokument.
- Die aktuellen Richtlinien deiner Hochschule für wissenschaftliches
  Arbeiten und Zitieren — sie sind für die Abgabe verbindlich.

#line(length: 100%, stroke: 0.5pt)

#emph[Academic Template — Benutzerhandbuch · Paketversion 1.0.1.]

// The bibliography is generated by the actual template implementation.
#(guide.render-bibliography)()

// Appendix example: uses the same per-appendix numbering as the starter.
#(guide.render-appendices)[
  #(guide.insert-appendix)(
    [Dokumentationsbeispiele],
    label: <guide-appendix>,
  )[
    Dieser Anhang wird direkt vom Academic Template erzeugt.
    Wie in der Startervorlage werden Abbildungen und Tabellen in
    jedem Hauptanhang separat nummeriert.

    #(guide.insert-appendix-section)(
      [Weitere Beispieltabelle],
      label: <guide-appendix-table>,
    )[
      #(guide.insert-table)(
        table(
          columns: (1fr, 1fr),
          inset: 6pt,
          [Einstellung], [Wert],
          [Abbildungen], [`"per-appendix"`],
          [Tabellen], [`"per-appendix"`],
        ),
        [Konfiguration der Anhangsnummerierung],
      )
    ]
  ]
]
