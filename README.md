# IPA-Bericht – Typst-Vorlage (Kanton Zürich)

Vorlage für den IPA-Bericht im Qualifikationsverfahren Informatiker/in EFZ (BiVo 2021) im Kanton Zürich. Sie setzt die formalen Anforderungen aus dem Kriterienkatalog V1.2 und dem QV-Leitfaden der Prüfungskommission 19 um. Die Referenzdokumente liegen in `docs/`.

## Verwendung

Voraussetzung ist [Typst](https://typst.app/docs/), getestet mit Version 0.15.1. Die Vorlage verwendet nur Schriften, die mit Typst ausgeliefert werden.

Alle Dateien des Berichts liegen im Ordner `bericht/`. Befehle vom Repository-Root aus:

```sh
typst watch bericht/main.typ      # Bericht laufend neu erzeugen
typst compile bericht/main.typ    # IPA-Bericht als PDF (bericht/main.pdf)
typst compile bericht/anhang.typ  # Separates Anhang-PDF (optional)
```

1. Repository kopieren bzw. forken.
2. In `bericht/metadaten.typ` Titel, Personen, Lehrbetrieb, Zeitraum und optional Logo und Akzentfarbe eintragen.
3. In `bericht/main.typ` die Projektmethode wählen (`iperka`, `scrum` oder `hermes`) und die Ordner der anderen Methoden unter `bericht/kapitel/teil2/` löschen.
4. Kapitel unter `bericht/kapitel/` ausfüllen. Rote `TODO`-Markierungen zeigen offene Stellen, auch nicht ausgefüllte Pflichtfelder im Arbeitsjournal. Vor der Abgabe darf keine mehr übrig sein: `grep -rn "todo\[" bericht/kapitel`.

## Struktur

```
docs/                            Referenzdokumente (Kriterienkatalog, QV-Leitfaden, ...)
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
| `journaltag(tag:, datum:, ...)` | Tageseintrag im Arbeitsjournal mit den Pflichtfeldern aus Leitfaden 3.2 und Doc7. |
| `organigramm(...)`, `rollen-tabelle(...)` | Projektaufbauorganisation. |
| `kurzfassung((titel, inhalt), ...)` | Kurzfassung. Markiert mehr als eine Seite, weniger als 3 oder mehr als 4 Abschnitte sowie Grafiken. |
| `bewertungsmatrix(kriterien:, varianten:)` | Gewichtete Bewertung von Lösungsvarianten, die beste Variante wird hervorgehoben. |
| `testfall(...)` | Testfall mit Testschritten, Resultat und Status. |
| `code(caption:, quelle:)[...]` | Code-Ausschnitt. Mit `quelle:` wird Fremdcode deklariert. |
| `parameter-tabelle(...)`, `tabelle(...)` | Tabellen mit hervorgehobener Kopfzeile, die über Seiten umbrechen. |
| `ki(werkzeug:, zweck:)[...]` | Markiert eine KI-generierte Passage. Alle Passagen erscheinen in einem eigenen Verzeichnis. |
| `todo[...]`, `bild-platzhalter[...]` | Markierungen für offene Stellen. |

Auf einen Glossar-Eintrag verweist man mit `@schluessel`, zitiert wird ebenfalls mit `@schluessel`.

## Abdeckung der Kriterien

| Kriterium | Umsetzung |
|---|---|
| Doc1 Gliederung | Teil 1 und Teil 2 mit einem gemeinsamen Inhaltsverzeichnis, Anhang im Bericht oder als separates PDF, Kapitelgerüst in Teil 2 je Projektmethode |
| Doc2 Gestaltung | Einheitliche Formatierung, Schutz vor Schusterjungen und Hurenkindern, Überschriften bleiben beim folgenden Text |
| Doc3 Formale Vollständigkeit | Kopf- und Fusszeile mit Seitenzahl, Druckdatum und Namen, Inhaltsverzeichnis, sortiertes Glossar, Quellenverzeichnis mit allen Einträgen aus `quellen.yml` |
| Doc5 Abbildungen | Beschriftungen, Verzeichnisse, Zeitplan im Querformat |
| Doc6 Kurzfassung | `kurzfassung` mit Prüfung auf Länge, Anzahl Abschnitte und Grafiken |
| Doc7 Arbeitsjournal | `journaltag` mit Pflichtfeldern und Feld für Hilfestellungen inkl. KI |
| Doc8 Persönliches Fazit | Kapitel mit den vier verlangten Komponenten |
| A4, A5 Zeitplan | `zeitplan` mit Datumsachse, Raster, Phasen der Methode und Soll/Ist-Vergleich |
| A11 Projektaufbauorganisation | `organigramm` und `rollen-tabelle` |
| Leitfaden 3.3 Quellen, KI | `code(quelle:)`, `ki(...)`, Kapitel „Hilfsmittel und Vorarbeiten“ |

Den Inhalt kann die Vorlage nicht prüfen, zum Beispiel Doc4 (schriftliche Brillanz) oder ob Entscheide begründet sind. Die Kommentare in den Kapiteldateien nennen jeweils die Kriterien, die für den Abschnitt gelten.

## Abgabe

Der Bericht wird als PDF auf PKOrg hochgeladen, ein allfälliger Anhang als einzelnes zusätzliches PDF oder ZIP. Abgabeschluss ist um 18:00 Uhr des letzten IPA-Tages, bei einem Halbtag um 13:00 Uhr (Leitfaden 3.5).
