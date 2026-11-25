# Kompakte Typst-Demo (englischsprachig)

Diese Demo ist eine **eigenständige wissenschaftliche Musterarbeit**, die über `project.typ` das lokal installierte Paket `@local/iu-academic-template:1.0.0` verwendet.

Sie enthält **vier Hauptkapitel**, jeweils zwei Unterkapitel in Kapitel 2 und 3 sowie **zwei Hauptanhänge (A und B) und einen Unteranhang (A1)**.

Die Texte erläutern die verwendeten Funktionen und demonstrieren gleichzeitig deren praktische Anwendung. Dazu gehören Zitationen, Fußnoten, Abkürzungen, Abbildungen, Tabellen und Querverweise.

## Dateien

- `main.typ`: setzt das vollständige Dokument zusammen.
- `project.typ`: verbindet das Demo-Projekt mit dem installierten Template-Paket.
- `config.typ`: enthält die englische Dokumentkonfiguration und die ausgewählte Bibliografie-Engine.
- `content.typ`: enthält vier Kapitel, zwei Tabellen, zwei Abbildungen (Zitierverknüpfung und Workflow), zwei wörtliche Zitate (kurz und lang), zwei Fußnoten, Abkürzungen und Quellenverweise.
- `appendices.typ`: enthält die Anhänge A, A1 und B mit einer vollständig gerahmten Tabelle und einer schmalen Abbildung.
- `abbreviations.typ`: definiert die Abkürzungen DOI, CSL und FAIR.
- `references.json`, `references.yaml`, `references.bib`: enthalten jeweils dieselben **14 Publikationen** in unterschiedlichen Bibliografieformaten.

Im Literaturverzeichnis werden normalerweise nur tatsächlich zitierte Quellen ausgegeben. Die Existenz von 14 Datensätzen bedeutet daher nicht automatisch, dass alle 14 Einträge im Literaturverzeichnis erscheinen.

## Kompilieren

Installiere das gemeinsame Template aus dem Hauptverzeichnis des Repositories. Die Installation muss einmalig und nach jeder Änderung am Template-Kern erneut ausgeführt werden.

Kompiliere anschließend das **vollständige Dokument**:

```sh
./install.sh
typst compile demo/main.typ
```

`content.typ` darf nicht direkt kompiliert werden.

Die erweiterten narrativen Zitationen und `multicite()` erfordern **Citrus mit CSL-JSON**. Diese Kombination ist in `config.typ` ausgewählt.

Die drei alternativen Bibliografiedateiformate stehen zu Vergleichszwecken bereit, sind aber **nicht automatisch mit den erweiterten Zitierfunktionen dieser Inhaltsdatei austauschbar**.

Beim Wechsel der Zitations-Engine müssen die betroffenen Zitieraufrufe gegebenenfalls angepasst werden.

## Herkunft und Grenzen der Inhalte

- Die beiden wörtlichen Zitate (kurz und lang) stammen aus dem englischen Benutzerhandbuch **Version 0.5** (`user-guide.typ`) des ursprünglich bereitgestellten Projektarchivs. Das Handbuch wird als **technische Primärdokumentation** zitiert, nicht als unabhängiger Beleg für die Qualität des Templates.
- Das Workflow-Diagramm ist eine selbst erstellte **konzeptionelle Darstellung**. Zotero wird als mögliches Literaturverwaltungsprogramm genannt. Daraus lässt sich keine automatische Integration zwischen Zotero und dem Template ableiten.
- Der Vergleich der Bibliografie-Engines und Dateiformate beschreibt die unterstützten Konfigurationen. Er bedeutet nicht, dass sämtliche erweiterten Zitierfunktionen in allen Betriebsarten identisch verfügbar sind.
- Die Demo enthält keine erfundenen Forschungsergebnisse und behauptet keine Validierungsresultate aus nicht durchgeführten Prüfungen.
- Vor einer Veröffentlichung müssen sämtliche bibliografischen Angaben, die Darstellung der wörtlichen Zitate und die geltenden IU-Vorgaben anhand des aktuellen Template-Kerns und der erzeugten PDF überprüft werden.

## Prüfliste

1. **Dokumentsprache:** Deckblatt, Verzeichnisse und automatisch erzeugte Bezeichnungen verwenden englische Beschriftungen.
2. **Tabellen und Abbildungen:** Der Haupttext enthält zwei Tabellen mit unterschiedlichen Rahmenstilen sowie zwei Abbildungen.
3. **Wörtliche Zitate:** Das kurze Zitat steht im Fließtext. Das längere Zitat wird als eigenständiger Zitatblock dargestellt.
4. **Fußnoten:** Beide Fußnoten werden korrekt ausgegeben, einschließlich des mehrzeiligen Beispiels.
5. **Querverweise:** Die Verweise aus dem Haupttext auf Abbildungen, Tabellen, Abschnitte sowie die Anhänge A1 und B funktionieren.
6. **Anhänge:** Das Anhangsverzeichnis enthält **A, A1 und B**. Abbildungen und Tabellen innerhalb der Anhänge werden entsprechend dem konfigurierten Nummerierungsmodus dargestellt.
7. **Literaturverzeichnis:** Die erwarteten zitierten Quellen werden vollständig und korrekt ausgegeben.
8. **Layout:** Lange Beschriftungen, Anmerkungen und Quellenangaben werden korrekt umgebrochen und an der Breite des jeweiligen Tabellen- oder Abbildungsobjekts ausgerichtet.