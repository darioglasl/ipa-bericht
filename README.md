# IPA-Bericht – Typst-Vorlage (Kanton Zürich)

Vorlage für den IPA-Bericht im Qualifikationsverfahren Informatiker/in EFZ (BiVo 2021) im Kanton Zürich. Sie setzt die formalen Anforderungen aus dem Katalog der Beurteilungskriterien V1.3 (gültig ab 1.11.2025) und dem QV-Leitfaden der Prüfungskommission 19 um. Die Referenzdokumente liegen in `docs/`.

## Beispiel

[**Beispiel-PDF ansehen**](beispiel/ipa-bericht-beispiel.pdf) – so sieht der Bericht aus, wenn man die Vorlage unverändert kompiliert (IPERKA, Fachrichtung Applikationsentwicklung). Rote `TODO`-Markierungen zeigen die Stellen, die man selbst ausfüllt.

<table>
  <tr>
    <td><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-titelblatt.png" alt="Titelblatt"></a></td>
    <td><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-inhaltsverzeichnis.png" alt="Inhaltsverzeichnis mit Teil 1 und Teil 2"></a></td>
    <td><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-projektaufbauorganisation.png" alt="Projektaufbauorganisation mit Organigramm und Rollentabelle"></a></td>
  </tr>
  <tr>
    <td align="center">Titelblatt</td>
    <td align="center">Inhaltsverzeichnis</td>
    <td align="center">Projektaufbauorganisation</td>
  </tr>
  <tr>
    <td><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-arbeitsjournal.png" alt="Arbeitsjournal mit Tageseinträgen"></a></td>
    <td><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-bewertungsmatrix.png" alt="Bewertungsmatrix der Lösungsvarianten"></a></td>
    <td><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-realisieren.png" alt="Realisieren mit Code-Ausschnitt, Parametertabelle und KI-Passage"></a></td>
  </tr>
  <tr>
    <td align="center">Arbeitsjournal</td>
    <td align="center">Bewertungsmatrix</td>
    <td align="center">Realisieren</td>
  </tr>
  <tr>
    <td colspan="3"><a href="beispiel/ipa-bericht-beispiel.pdf"><img src="beispiel/vorschau-zeitplan.png" alt="Zeitplan im Querformat mit Soll/Ist-Vergleich"></a></td>
  </tr>
  <tr>
    <td colspan="3" align="center">Zeitplan mit Soll/Ist-Vergleich</td>
  </tr>
</table>

Nach Änderungen an der Vorlage werden PDF und Vorschaubilder mit `beispiel/erzeugen.sh` neu erzeugt.

## Verwendung

Die Vorlage ist mit [Typst](https://typst.app/docs/) 0.15.1 und Tinymist 0.15.14 getestet. Sie verwendet nur Schriften, die mit Typst ausgeliefert werden.

Alle Dateien des Berichts liegen im Ordner `bericht/`. Der Bericht lässt sich über die Kommandozeile oder in Visual Studio Code erzeugen.

### Kommandozeile

Befehle vom Repository-Root aus:

```sh
typst watch bericht/main.typ      # Bericht laufend neu erzeugen
typst compile bericht/main.typ    # IPA-Bericht als PDF (bericht/main.pdf)
typst compile bericht/anhang.typ  # Separates Anhang-PDF (optional)
```

### Visual Studio Code mit Tinymist und vscode-pdf

Benötigt werden zwei Erweiterungen:

- [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) (`myriad-dreamin.tinymist`) für Syntaxhervorhebung, Autovervollständigung, Fehlermeldungen, Live-Vorschau und PDF-Export. Tinymist bringt einen eigenen Typst-Compiler mit, die Typst-CLI ist dafür nicht nötig.
- [vscode-pdf](https://marketplace.visualstudio.com/items?itemName=tomoki1207.pdf) (`tomoki1207.pdf`), um das erzeugte PDF direkt in VS Code anzuzeigen.

Einrichtung:

1. Repository-Ordner in VS Code öffnen.
2. `bericht/main.typ` öffnen und in der Befehlspalette (`Cmd`/`Ctrl` + `Shift` + `P`) „Typst: Pin the Main File to the Currently Open Document“ ausführen. Dann kompiliert Tinymist immer den ganzen Bericht, auch wenn gerade eine Kapiteldatei offen ist. Ohne diesen Schritt behandelt Tinymist jede geöffnete Datei als eigenes Dokument und meldet in Kapiteldateien Fehler, etwa zu Verweisen auf andere Kapitel.
3. PDF-Export beim Speichern einschalten, in den Einstellungen unter „Tinymist: Export PDF“ oder in `.vscode/settings.json`:
   ```json
   {
     "tinymist.exportPdf": "onSave"
   }
   ```
   Das PDF landet neben der Hauptdatei in `bericht/main.pdf` und wird von Git ignoriert.
4. `bericht/main.pdf` in VS Code öffnen. vscode-pdf zeigt es an und lädt es nach jedem Speichern neu. Die Ansicht lässt sich neben den Editor ziehen.

Für schnelles Arbeiten eignet sich zusätzlich die Live-Vorschau von Tinymist („Typst Preview: Preview Opened File“ oder das Vorschau-Symbol oben rechts im Editor). Sie aktualisiert sich beim Tippen, und ein Klick in die Vorschau springt an die passende Stelle im Quelltext. Für die Abgabe zählt das exportierte PDF.

### Vorgehen

1. Repository kopieren bzw. forken.
2. In `bericht/metadaten.typ` Titel, Personen, Lehrbetrieb, Zeitraum und optional Logo und Akzentfarbe eintragen.
3. In `bericht/main.typ` die Projektmethode wählen (`iperka`, `scrum` oder `hermes`) und die Ordner der anderen Methoden unter `bericht/kapitel/teil2/` löschen.
4. Kapitel unter `bericht/kapitel/` ausfüllen. Rote `TODO`-Markierungen zeigen offene Stellen, auch nicht ausgefüllte Pflichtfelder im Arbeitsjournal. Vor der Abgabe darf keine mehr übrig sein: `grep -rn "todo\[" bericht/kapitel`.

## Struktur

```
docs/                            Referenzdokumente (Kriterienkatalog, QV-Leitfaden, ...)
beispiel/                        Beispiel-PDF und Vorschaubilder, erzeugt mit erzeugen.sh
bericht/main.typ                 Einstieg des Berichts
bericht/anhang.typ               Separates Anhang-PDF, z. B. Benutzerhandbuch
bericht/metadaten.typ            Angaben zur IPA, von beiden Einstiegen genutzt
bericht/glossar.typ              Glossar-Einträge, werden automatisch sortiert
bericht/quellen.yml              Quellen im Hayagriva-Format
bericht/bilder/                  Abbildungen und Logo
bericht/kapitel/teil1/           Umfeld und Ablauf
bericht/kapitel/teil2/           Kurzfassung und Projekt je Methode
bericht/kapitel/anhang/          Anhang im Bericht, z. B. Quellcode
bericht/template/lib.typ         Layout, Titelblatt, Teile, Kurzfassung, Verzeichnisse
bericht/template/components.typ  Bausteine (Zeitplan, Journal, Tests, ...)
```

Alle Pfade in den `.typ`-Dateien sind relativ zur jeweiligen Datei (z. B. `"../../template/lib.typ"`). Absolute Pfade wie `"/template/lib.typ"` werden vermieden, weil sie vom Projekt-Root abhängen: Die CLI verwendet den Ordner der kompilierten Datei, Editoren wie Tinymist oder typst.app oft den Repository-Ordner.

Kapitel werden mit `=` geschrieben. Die Vorlage ordnet sie unter Teil 1 bzw. Teil 2 ein und nummeriert sie über beide Teile fortlaufend.

## Bausteine

| Baustein | Zweck |
|---|---|
| `zeitplan(tage:, raster:, aktivitaeten:)` | Gantt-Tabelle mit Soll/Ist im 2- oder 4-h-Raster und Stundensummen. Mit `bild:` wird stattdessen ein extern erstellter Zeitplan eingebunden. |
| `ipa-tage(start, ausser:)` | IPA-Tage ab Startdatum ohne Wochenenden und ohne die angegebenen Schul- oder Feiertage. |
| `journaltag(tag:, datum:, ...)` | Tageseintrag im Arbeitsjournal mit den Pflichtfeldern aus Leitfaden 3.2 und Doc07, optional `besprechungen` (A10) und `reflexion`. |
| `organigramm(...)`, `rollen-tabelle(...)` | Projektaufbauorganisation. |
| `kurzfassung((titel, inhalt), ...)` | Kurzfassung. Markiert mehr als eine Seite, weniger als 3 oder mehr als 4 Abschnitte sowie Grafiken. |
| `bewertungsmatrix(kriterien:, varianten:)` | Gewichtete Bewertung von Lösungsvarianten, die beste Variante wird hervorgehoben. |
| `testfall(...)` | Testfall mit Testschritten, Resultat und Status. |
| `dod-nachweis(kriterien:, eintraege:)` | Prüfung der User Stories gegen die Definition of Done bei agilem Vorgehen (A12). |
| `code(caption:, quelle:)[...]` | Code-Ausschnitt. Mit `quelle:` wird Fremdcode deklariert. |
| `parameter-tabelle(...)`, `tabelle(...)` | Tabellen mit hervorgehobener Kopfzeile, die über Seiten umbrechen. |
| `ki(werkzeug:, zweck:)[...]` | Markiert eine KI-generierte Passage. Alle Passagen erscheinen in einem eigenen Verzeichnis. |
| `todo[...]`, `bild-platzhalter[...]` | Markierungen für offene Stellen. |

Auf einen Glossar-Eintrag verweist man mit `@schluessel`, zitiert wird ebenfalls mit `@schluessel`.

## Abdeckung der Kriterien

| Kriterium | Umsetzung |
|---|---|
| Doc01 Gliederung | Teil 1 und Teil 2 mit einem gemeinsamen Inhaltsverzeichnis, Anhang im Bericht oder als separates PDF, Kapitelgerüst in Teil 2 je Projektmethode |
| Doc02 Gestaltung | Einheitliche Formatierung, Schutz vor Schusterjungen und Hurenkindern, Überschriften bleiben beim folgenden Text |
| Doc03 Formale Anforderungen | Kopf- und Fusszeile mit Seitenzahl, Druckdatum und Namen, Inhaltsverzeichnis, sortiertes Glossar, Quellenverzeichnis mit allen Einträgen aus `quellen.yml`. Das von Typst erzeugte PDF ist durchsuchbar (Doc03.5), solange Text nicht als Screenshot eingefügt wird. |
| Doc05 Abbildungen | Beschriftungen, Verzeichnisse, Zeitplan im Querformat |
| Doc06 Kurzfassung | `kurzfassung` mit Prüfung auf Länge, Anzahl Abschnitte und Grafiken |
| Doc07 Arbeitsjournal | `journaltag` mit Pflichtfeldern und Feld für Hilfestellungen inkl. KI |
| A01 Auftragsanalyse | Teil 2: Auftragsanalyse mit Zielstruktur, Kontextdiagramm und Anforderungstabelle; Teil 1: begründete Wahl der Projektmethode |
| Doc08 Persönliches Fazit | Kapitel mit den vier verlangten Komponenten |
| A04, A05 Zeitplan | `zeitplan` mit Datumsachse, Raster, Phasen der Methode und Soll/Ist-Vergleich |
| A10 Interaktion im Projektteam | Feld `besprechungen` im Arbeitsjournal |
| A11 Projektaufbauorganisation | `organigramm` (grafische Darstellung) und `rollen-tabelle` in Teil 1 |
| A12 Testdurchführung | Linear (IPERKA, HERMES): Testinfrastruktur, Testszenarien mit erwarteten Ergebnissen, Testfälle und Testbericht. Agil (Scrum): Definition of Done und `dod-nachweis` pro Sprint. Beide: Verbesserungspotential und Nacharbeiten |
| Leitfaden 3.3 Quellen, KI | `code(quelle:)`, `ki(...)`, Kapitel „Hilfsmittel und Vorarbeiten“ |

Den Inhalt kann die Vorlage nicht prüfen, zum Beispiel Doc04 (schriftliche Brillanz) oder ob Entscheide begründet sind. Die Kommentare in den Kapiteldateien nennen jeweils die Kriterien, die für den Abschnitt gelten.

## Referenzdokumente

Die PDFs in `docs/` werden einheitlich komprimiert (Graustufen, Bilder 100 dpi, Text bleibt durchsuchbar). Dafür gibt es den Claude-Code-Skill `pdf-dokumente-komprimieren` unter `.claude/skills/`. Das Skript lässt sich auch direkt ausführen:

```sh
.claude/skills/pdf-dokumente-komprimieren/komprimieren.sh docs/<datei>.pdf
```

Es ersetzt eine Datei nur, wenn Seitenzahl und Text erhalten bleiben und sie kleiner wird.

## Abgabe

Der Bericht wird als PDF auf PKOrg hochgeladen, ein allfälliger Anhang als einzelnes zusätzliches PDF oder ZIP. Abgabeschluss ist um 18:00 Uhr des letzten IPA-Tages, bei einem Halbtag um 13:00 Uhr (Leitfaden 3.5).
