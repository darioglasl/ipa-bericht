# IPA-Bericht – Typst-Vorlage (Kanton Zürich)

> [!IMPORTANT]
> Diese Vorlage ist ein privates Projekt und keine offizielle Vorlage der Prüfungskommission 19, des Kantons Zürich oder von ICT-Berufsbildung Schweiz. Ich übernehme keine Verantwortung für die Richtigkeit, Vollständigkeit oder Aktualität der Vorlage und der Angaben in diesem README. Wer die Vorlage verwendet, ist selbst dafür verantwortlich, dass der Bericht die geltenden Vorgaben erfüllt. Massgebend sind immer die offiziellen Dokumente in der jeweils gültigen Fassung und die Anweisungen der Expertinnen und Experten.

Vorlage für den IPA-Bericht im Qualifikationsverfahren Informatiker/in EFZ (BiVo 2021) im Kanton Zürich. Die offiziellen Informationen und die aktuellen Dokumente stellt die Prüfungskommission 19 auf ihrer Seite [Informatiker/in EFZ](https://www.pk19.ch/informatiker-in-efz-api/) bereit.

Die Vorlage baut auf folgenden Dokumenten auf, die in [`docs/`](https://github.com/darioglasl/ipa-bericht/tree/main/docs) liegen:

- [Katalog der Beurteilungskriterien für die IPA, Version 1.4 (gültig ab 1.11.2026)](https://github.com/darioglasl/ipa-bericht/blob/main/docs/Kriterienkatalog_QV_BiVO2021_DE_v14.pdf)
- [QV-Leitfaden für Informatikerinnen und Informatiker, Version 2027.4, Prüfungskommission 19](https://github.com/darioglasl/ipa-bericht/blob/main/docs/QV_Leitfaden_INF_2027v4.pdf)
- [Informationsveranstaltung QV 2026 IPA, Version 4.12.2025](https://github.com/darioglasl/ipa-bericht/blob/main/docs/Info_QV2026_20251204.pdf)
- [Ausführungsbestimmungen zum Qualifikationsverfahren mit Abschlussprüfung](https://github.com/darioglasl/ipa-bericht/blob/main/docs/Informatiker-EFZ_Ausfuehrungsbestimmungen_QV.pdf)
- [Verordnung des SBFI über die berufliche Grundbildung Informatiker/in EFZ (BiVo 2021)](https://github.com/darioglasl/ipa-bericht/blob/main/docs/Informatiker-EFZ_BiVo21.pdf)
- [Bildungsplan Informatiker/in EFZ](https://github.com/darioglasl/ipa-bericht/blob/main/docs/Bildungsplan_Informatikerin21.pdf)

## Beispiel

[**Beispiel-PDF ansehen**](https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf) – so sieht der Bericht aus, wenn man die Vorlage unverändert kompiliert (IPERKA, Fachrichtung Applikationsentwicklung). Rote `TODO`-Markierungen zeigen die Stellen, die man selbst ausfüllt.

<table>
  <tr>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-titelblatt.png" alt="Titelblatt"></a></td>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-inhaltsverzeichnis.png" alt="Inhaltsverzeichnis mit Teil 1 und Teil 2"></a></td>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-projektaufbauorganisation.png" alt="Projektaufbauorganisation mit Organigramm und Rollentabelle"></a></td>
  </tr>
  <tr>
    <td align="center">Titelblatt</td>
    <td align="center">Inhaltsverzeichnis</td>
    <td align="center">Projektaufbauorganisation</td>
  </tr>
  <tr>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-ki-nutzung.png" alt="Vorgehen mit Hilfsmitteln und Tabelle zur KI-Nutzung"></a></td>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-arbeitsjournal.png" alt="Arbeitsjournal mit Tageseinträgen"></a></td>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-bewertungsmatrix.png" alt="Bewertungsmatrix der Lösungsvarianten"></a></td>
  </tr>
  <tr>
    <td align="center">Hilfsmittel und KI-Nutzung</td>
    <td align="center">Arbeitsjournal</td>
    <td align="center">Bewertungsmatrix</td>
  </tr>
  <tr>
    <td><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-realisieren.png" alt="Realisieren mit Code-Ausschnitt, Parametertabelle und KI-Passage"></a></td>
    <td colspan="2"><a href="https://github.com/darioglasl/ipa-bericht/blob/main/beispiel/ipa-bericht-beispiel.pdf"><img src="https://raw.githubusercontent.com/darioglasl/ipa-bericht/main/beispiel/vorschau-zeitplan.png" alt="Zeitplan im Querformat mit Soll/Ist-Vergleich"></a></td>
  </tr>
  <tr>
    <td align="center">Realisieren</td>
    <td colspan="2" align="center">Zeitplan mit Soll/Ist-Vergleich</td>
  </tr>
</table>

Nach Änderungen an der Vorlage werden PDF, Vorschaubilder und Thumbnail mit `beispiel/erzeugen.sh` neu erzeugt.

## Verwendung

Die Vorlage ist mit [Typst](https://typst.app/docs/) 0.15.1 und Tinymist 0.15.14 getestet. Sie verwendet nur Schriften, die mit Typst ausgeliefert werden.

Die Vorlage besteht aus dem Paket `@preview/limmat-ipa` (Layout und Bausteine in `src/`) und dem Gerüst des Berichts in `bericht/`, das jede Datei des Berichts mit `#import "@preview/limmat-ipa:0.1.0": *` einbindet.

### Neues Projekt mit `typst init`

```sh
typst init @preview/limmat-ipa:0.1.0 meine-ipa
cd meine-ipa
typst watch main.typ
```

Das legt den Inhalt von `bericht/` im Ordner `meine-ipa/` an und lädt das Paket beim ersten Kompilieren herunter. In der Web-App von [typst.app](https://typst.app) wählt man die Vorlage unter „Start from template“. Die Pfade in diesem README beziehen sich auf das Repository: `bericht/metadaten.typ` ist in einem mit `typst init` angelegten Projekt `metadaten.typ`.

### Aus dem Repository

Wer am Repository arbeitet oder das Layout selbst anpassen will, verknüpft das Repository einmal als lokales Paket. Danach verwenden Typst und Tinymist für `@preview/limmat-ipa:0.1.0` die Dateien in `src/` statt der veröffentlichten Version:

```sh
scripts/lokal-installieren.sh             # macOS und Linux
scripts/lokal-installieren.sh --entfernen
```

Der Bericht lässt sich dann über die Kommandozeile oder in Visual Studio Code erzeugen.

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

1. Projekt mit `typst init` anlegen oder das Repository kopieren bzw. forken.
2. In `bericht/metadaten.typ` Titel, Personen, Lehrbetrieb, Zeitraum und optional Logo und Akzentfarbe eintragen.
3. In `bericht/main.typ` die Projektmethode wählen (`iperka`, `scrum` oder `hermes`) und die Ordner der anderen Methoden unter `bericht/kapitel/teil2/` löschen.
4. Kapitel unter `bericht/kapitel/` ausfüllen. Rote `TODO`-Markierungen zeigen offene Stellen, auch nicht ausgefüllte Pflichtfelder im Arbeitsjournal. Vor der Abgabe darf keine mehr übrig sein: `grep -rn "todo\[" bericht/kapitel`.

## Struktur

```
ipa-bericht/
├── bericht/
│   ├── main.typ                         # Einstieg des Berichts
│   ├── anhang.typ                       # Separates Anhang-PDF, z. B. Benutzerhandbuch
│   ├── metadaten.typ                    # Angaben zur IPA, von beiden Einstiegen genutzt
│   ├── glossar.typ                      # Glossar-Einträge, werden automatisch sortiert
│   ├── quellen.yml                      # Quellen im Hayagriva-Format
│   ├── bilder/                          # Abbildungen und Logo
│   └── kapitel/
│       ├── teil1/                       # Umfeld und Ablauf
│       │   ├── 01-aufgabenstellung.typ
│       │   ├── 02-projektaufbauorganisation.typ
│       │   ├── 03-vorgehen.typ
│       │   ├── 04-zeitplan.typ
│       │   ├── 05-arbeitsjournal.typ
│       │   └── 06-persoenliches-fazit.typ
│       ├── teil2/                       # Kurzfassung und Projekt je Methode
│       │   ├── kurzfassung.typ
│       │   ├── iperka/                  # Informieren bis Auswerten
│       │   ├── scrum/                   # Vorbereitung, Sprints, Abschluss
│       │   └── hermes/                  # Initialisierung bis Einführung
│       └── anhang/                      # Anhang im Bericht, z. B. Quellcode
│           └── quellcode.typ
├── src/                                 # Paket @preview/limmat-ipa
│   ├── lib.typ                          # Layout, Titelblatt, Teile, Kurzfassung, Verzeichnisse
│   └── components.typ                   # Bausteine (Zeitplan, Journal, Tests, ...)
├── scripts/
│   ├── lokal-installieren.sh            # Repository als lokales Paket verknüpfen
│   ├── paket-bauen.sh                   # Paket in einen Klon von typst/packages kopieren
│   └── version-setzen.sh                # Paketversion in Manifest, Imports und README ändern
├── beispiel/                            # Beispiel-PDF und Vorschaubilder
│   └── erzeugen.sh                      # Erzeugt PDF, Vorschaubilder und Thumbnail neu
├── docs/                                # Referenzdokumente (Kriterienkatalog, QV-Leitfaden, ...)
├── .claude/skills/                      # Claude-Code-Skill zum Komprimieren der PDFs in docs/
├── typst.toml                           # Paketmanifest für Typst Universe
├── thumbnail.png                        # Vorschau der Vorlage auf Typst Universe
├── LICENSE                              # MIT
├── LICENSE-MIT-0                        # MIT-0, für bericht/
└── README.md
```

Die Dateien in `bericht/` importieren das Paket über `@preview/limmat-ipa:0.1.0` und nicht über einen relativen Pfad, weil `typst init` nur den Inhalt von `bericht/` in das neue Projekt kopiert. Untereinander verweisen sie relativ zur jeweiligen Datei (z. B. `"../../metadaten.typ"`). Absolute Pfade wie `"/metadaten.typ"` werden vermieden, weil sie vom Projekt-Root abhängen: Die CLI verwendet den Ordner der kompilierten Datei, Editoren wie Tinymist oder typst.app oft den Repository-Ordner.

Kapitel werden mit `=` geschrieben. Die Vorlage ordnet sie unter Teil 1 bzw. Teil 2 ein und nummeriert sie über beide Teile fortlaufend.

## Bausteine

| Baustein | Zweck |
|---|---|
| `zeitplan(tage:, raster:, aktivitaeten:)` | Gantt-Tabelle mit Soll/Ist im 2- oder 4-h-Raster und Stundensummen. Mit `bild:` wird stattdessen ein extern erstellter Zeitplan eingebunden. |
| `ipa-tage(start, ausser:)` | IPA-Tage ab Startdatum ohne Wochenenden und ohne die angegebenen Schul- oder Feiertage. |
| `journaltag(tag:, datum:, ...)` | Tageseintrag im Arbeitsjournal mit den Pflichtfeldern aus Leitfaden 3.2.1 und Doc07, optional `besprechungen` (A10) und `reflexion`. |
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
| Leitfaden 3.3 Quellen, KI | `code(quelle:)`, `ki(...)`, Kapitel „Hilfsmittel und Vorarbeiten“ mit Abschnitt „KI-Nutzung“ (Werkzeug, Zweck, betroffene Kapitel oder Dateien, Prüfung der Ergebnisse) |

Den Inhalt kann die Vorlage nicht prüfen, zum Beispiel Doc04 (schriftliche Brillanz) oder ob Entscheide begründet sind. Die Kommentare in den Kapiteldateien nennen jeweils die Kriterien, die für den Abschnitt gelten.

## Referenzdokumente

Die PDFs in `docs/` werden einheitlich komprimiert (Graustufen, Bilder 100 dpi, Text bleibt durchsuchbar). Dafür gibt es den Claude-Code-Skill `pdf-dokumente-komprimieren` unter `.claude/skills/`. Das Skript lässt sich auch direkt ausführen:

```sh
.claude/skills/pdf-dokumente-komprimieren/komprimieren.sh docs/<datei>.pdf
```

Es ersetzt eine Datei nur, wenn Seitenzahl und Text erhalten bleiben und sie kleiner wird.

## Abgabe

Der Bericht wird als PDF auf PkOrg hochgeladen. Welche Dateiformate für den Anhang möglich sind, gibt PkOrg beim Upload vor. Bericht und Anhang werden mit „Zwischenspeichern“ gespeichert, danach bestätigt man die selbstständige Ausführung und signiert die Abgabe. Massgebend ist der Zeitpunkt der Signatur: spätestens 18:00 Uhr des letzten IPA-Tages, bei einem Halbtag 13:00 Uhr. Nur zwischengespeicherte Dateien gelten nicht als abgegeben (Leitfaden 3.5).

## Checkliste

Die Liste ist ein Vorschlag und ersetzt nicht den Abgleich mit dem Kriterienkatalog und dem QV-Leitfaden. Der Schwerpunkt liegt auf der Abgabe des Berichts, die Punkte vorher und nachher betreffen den Ablauf auf PkOrg.

Vor und während der IPA:

- [ ] Die Arbeit beginnt erst am deklarierten Starttermin und nach der Freigabe auf PkOrg. Fehlt die Freigabe am ersten IPA-Tag, verschiebt sich der Start, und ich melde das sofort in der PkOrg-History (Leitfaden 2.4).
- [ ] Verzögerungen, z. B. durch Materialprobleme oder Krankheit (mit Arztzeugnis ab dem ersten Tag), melde ich sofort in der PkOrg-History (Leitfaden 2.2).
- [ ] Zeitplan und Arbeitsjournal sind ab dem ersten Tag nachgeführt. Die Hauptexpertin oder der Hauptexperte prüft sie beim Erstbesuch, spätestens am vierten IPA-Tag (Leitfaden 2.2).

Vorlage und Formales:

- [ ] `bericht/metadaten.typ` ist vollständig: Titel, Personen, Lehrbetrieb, Zeitraum.
- [ ] Nur die gewählte Projektmethode ist in `bericht/main.typ` eingebunden, die Ordner der anderen Methoden sind gelöscht.
- [ ] `grep -rn "todo\[" bericht/kapitel` findet nichts mehr, und es ist kein `bild-platzhalter` übrig.
- [ ] Der Bericht kompiliert ohne Warnungen.
- [ ] Alle Abbildungen und Tabellen haben eine Beschriftung, Text ist nicht als Screenshot eingefügt (Doc03.5, Doc05).
- [ ] Das Glossar erklärt die IPA-spezifischen Begriffe, keine allgemein bekannten Informatikbegriffe. Alle Quellen, auch interne Betriebsdokumente und Richtlinien, stehen in `bericht/quellen.yml` (Leitfaden 3.2).

Inhalt:

- [ ] Die Kurzfassung hat höchstens eine Seite, 3 bis 4 Abschnitte und keine Grafiken (Doc06).
- [ ] Das Arbeitsjournal hat für jeden IPA-Tag einen Eintrag mit allen Pflichtfeldern, inklusive Hilfestellungen und KI-Nutzung (Doc07).
- [ ] Der Zeitplan zeigt Soll und Ist bis zum letzten Tag (A04, A05).
- [ ] Fremdcode ist mit `code(quelle:)` deklariert, Vorarbeiten sind im Kapitel „Hilfsmittel und Vorarbeiten“ beschrieben (Leitfaden 3.3).
- [ ] Der Abschnitt „KI-Nutzung“ nennt pro Werkzeug Zweck, betroffene Kapitel oder Dateien und die Prüfung der Ergebnisse. Wesentliche KI-generierte Teile sind pro Abschnitt mit `ki(...)` oder pro Modul mit `code(quelle:)` gekennzeichnet (Leitfaden 3.3).
- [ ] Ich kann jeden Teil des Berichts und der Arbeitsergebnisse erklären und begründen, auch KI-generierte. Auch im Fachgespräch können Fragen dazu kommen (Leitfaden 3.3 und 5).
- [ ] Die Testdurchführung folgt dem Vorgehen, das die Aufgabenstellung festhält: Testbericht bei linearem, DoD-Nachweis pro Sprint bei agilem Vorgehen (A12, Leitfaden 2.4).
- [ ] Das persönliche Fazit enthält die vier verlangten Komponenten (Doc08).
- [ ] Rechtschreibung und Grammatik sind geprüft, idealerweise von einer zweiten Person (Doc04).
- [ ] Der Bericht ist gegen die eigenen Kriterien der Aufgabenstellung und den Kriterienkatalog durchgegangen.

Abgabe auf PkOrg:

- [ ] Das finale PDF ist exportiert und durchgesehen: Kopf- und Fusszeile, Seitenzahlen, Verzeichnisse, Querformatseiten.
- [ ] Der Anhang liegt in einem Format vor, das PkOrg beim Upload zulässt.
- [ ] Die Telefonnummer der Hauptexpertin oder des Hauptexperten ist aus PkOrg („Beteiligte Personen“) notiert.
- [ ] Der Upload ist frühzeitig getestet, auch aus dem Firmennetz. Probleme sind spätestens 2 Stunden vor Abgabeschluss schriftlich in der PkOrg-History gemeldet, die vorgesetzte Fachkraft ist informiert.
- [ ] Bericht und Anhang sind hochgeladen und mit „Zwischenspeichern“ gespeichert, die gespeicherten Dateien sind geöffnet und lesbar.
- [ ] Die selbstständige Ausführung ist bestätigt und die Abgabe vor 18:00 Uhr (Halbtag 13:00 Uhr) signiert, der Status ist „Eingereicht“ (Leitfaden 3.5).

Präsentation und Fachgespräch:

- [ ] Die Präsentation dauert 10 bis 15 Minuten, die Demonstration 5 bis 10 Minuten (Leitfaden 4, F&P01).
- [ ] Die Demonstration zeigt das Resultat im Zustand des Abgabetermins, in der Version, die im Bericht dokumentiert ist (Leitfaden 4).
- [ ] Sollen die vorgesetzte Fachkraft, die Berufsbildnerin oder der Berufsbildner oder eine weitere beteiligte Person dabei sein, ist mein Einverständnis vor der Präsentation in der PkOrg-History festgehalten (Leitfaden 4).
- [ ] Ton-, Bild- und Videoaufzeichnungen sowie automatische Transkription sind ausgeschaltet. Sie sind auch mit Einverständnis aller nicht erlaubt (Leitfaden 4).

## Andere Vorlagen

- [swissictedu/ipa-template](https://github.com/swissictedu/ipa-template): LaTeX-Vorlage für die IPA Applikationsentwicklung im Kanton Zürich, ausgerichtet auf den Kriterienkatalog und QV-Leitfaden 2022 der PK19.
- [microspiase/ipa-vorlage](https://gitlab.com/microspiase/ipa-vorlage): Typst-Vorlage für die IPA im Kanton Bern (BiVo 2021).

## Veröffentlichung auf Typst Universe

Eine neue Version entsteht so:

1. `scripts/version-setzen.sh <version>` setzt die Version in `typst.toml`, in den Imports unter `bericht/` und in diesem README.
2. `beispiel/erzeugen.sh` erzeugt Beispiel-PDF, Vorschaubilder und `thumbnail.png` neu.
3. `scripts/paket-bauen.sh <klon>` kopiert `typst.toml`, `src/`, `bericht/`, `thumbnail.png`, README und Lizenzen nach `<klon>/packages/preview/limmat-ipa/<version>/`, wobei `<klon>` ein Klon von [typst/packages](https://github.com/typst/packages) ist. `docs/`, `beispiel/`, `scripts/` und `.claude/` gehören nicht zum Paket.
4. Im Klon den Pull Request auf typst/packages öffnen. Veröffentlichte Versionen bleiben unverändert, Korrekturen erscheinen als neue Version.

## Lizenz

Das Paket ist unter `MIT AND MIT-0` lizenziert. `src/`, `scripts/` und die übrigen Dateien stehen unter der [MIT-Lizenz](LICENSE). Das Gerüst des Berichts in `bericht/` steht unter der [MIT-0-Lizenz](LICENSE-MIT-0), damit ein damit geschriebener Bericht keinen Lizenzhinweis enthalten muss. Davon ausgenommen sind die Dokumente in [`docs/`](https://github.com/darioglasl/ipa-bericht/tree/main/docs): Sie stammen von ihren jeweiligen Herausgebern (Prüfungskommission 19 bzw. Bildungsdirektion des Kantons Zürich, SBFI, ICT-Berufsbildung Schweiz) und liegen nur zum Nachschlagen im Repository. Für ihre Nutzung gelten die Bedingungen der Herausgeber.
