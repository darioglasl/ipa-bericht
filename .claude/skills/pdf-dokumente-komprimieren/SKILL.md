---
name: pdf-dokumente-komprimieren
description: Komprimiert PDF-Informationsdokumente in docs/ (Kriterienkatalog, QV-Leitfaden, Bildungsplan, Infoblätter usw.) nach dem einheitlichen Standard des Repositorys. Verwenden, sobald ein PDF in docs/ neu hinzukommt oder ersetzt wird, oder wenn der Nutzer verlangt, Dokumente zu komprimieren oder zu verkleinern.
---

# PDF-Informationsdokumente komprimieren

Alle PDFs in `docs/` werden gleich komprimiert, damit das öffentliche Repository klein bleibt und die Dokumente einheitlich sind. Der Standard ist im Skript `komprimieren.sh` neben dieser Datei festgelegt:

- Ghostscript `pdfwrite` mit dem Profil `/ebook`, doppelte Bilder werden zusammengefasst.
- Farb- und Graustufenbilder werden auf 100 dpi heruntergerechnet, und zwar jedes Bild über 100 dpi (`DownsampleThreshold=1.0`). Schwarzweiss-Bilder bleiben bei 300 dpi.
- Die Ausgabe ist in Graustufen.
- Text und Vektorgrafiken bleiben unverändert und durchsuchbar.

Diese Werte nicht pro Dokument anpassen. Wenn ein Dokument mit dem Standard unbrauchbar wird, das dem Nutzer melden und nachfragen, statt eigene Einstellungen zu wählen.

## Ablauf

1. Voraussetzung prüfen: `command -v gs`. Fehlt Ghostscript, mit `brew install ghostscript` installieren.
2. Nur die neuen oder ersetzten PDFs komprimieren, nicht die bereits komprimierten. Ein zweiter Durchlauf rechnet Bilder erneut herunter und verliert weitere Qualität. Welche Dateien neu sind, zeigt `git status --short docs/`. Bereits komprimierte Dateien erkennt man am Producer „GPL Ghostscript“ in den PDF-Metadaten.
3. Skript ausführen, vom Repository-Root aus:
   ```sh
   .claude/skills/pdf-dokumente-komprimieren/komprimieren.sh docs/<datei>.pdf
   ```
   Das Skript sichert die Originale in ein temporäres Verzeichnis und ersetzt eine Datei nur, wenn
   - die Seitenzahl gleich bleibt,
   - der Text der ersten fünf Seiten noch mindestens zu 90 % extrahierbar ist (durchsuchbar, Kriterium Doc03.5) und
   - die Datei kleiner wird. Sonst bleibt das Original und das Skript meldet `BEHALTEN`.
4. Mindestens eine Seite mit Bildern oder farbigen Elementen rendern und ansehen, z. B.:
   ```sh
   gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=png16m -r70 -dFirstPage=1 -dLastPage=1 -sOutputFile=<scratchpad>/seite.png docs/<datei>.pdf
   ```
   Durch die Graustufen kann Farbkodierung verloren gehen, etwa bei farbigen Überschriften auf Fotos oder bei farbigen Tabellenmarkierungen. Ist dadurch Inhalt nicht mehr unterscheidbar, das dem Nutzer melden.
5. Dem Nutzer pro Datei die Grösse vorher und nachher, die Seitenzahl und den Pfad der Sicherung nennen. Die Sicherung liegt in einem temporären Verzeichnis und kann gelöscht werden. Sagen, welche Seiten angesehen wurden und welche nicht.

## Ersetzte Dokumente

Ersetzt ein neues PDF eine ältere Version (z. B. einen neuen Kriterienkatalog), die alte Version aus `docs/` entfernen, wenn der Nutzer nichts anderes sagt. Sie bleibt in der Git-Historie. Danach prüfen, ob die Vorlage unter `bericht/`, das README oder `bericht/quellen.yml` auf das alte Dokument oder seine Version verweisen, und den Nutzer darauf hinweisen.
