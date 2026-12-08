#import "@preview/limmat-ipa:0.1.0": *
#import "../../metadaten.typ": metadaten

// A04: Zeitplan in Teil 1, übersichtlich, nach Projektmethode strukturiert,
// Zeitachse mit Datum und vernünftiger Granularität, IPA-Zeitvorgabe korrekt.
// A05.2: Soll/Ist-Vergleich. Leitfaden 3.2.1: max. 2 Seiten, 2- oder 4-h-Raster.

// IPA-Tage ab Startdatum. Schultage und Feiertage in `ausser` eintragen,
// Wochenenden werden automatisch übersprungen.
#let tage = ipa-tage(metadaten.zeitraum.von, anzahl: 10, ausser: ())

// Der Zeitplan steht im Querformat, damit 10 Tage im 2- oder 4-h-Raster
// lesbar bleiben (Doc05.1).
#set page(flipped: true)
= Zeitplan

Der Zeitplan ist nach den Phasen der Projektmethode gegliedert. Pro Aktivität zeigt die Zeile S die Planung zu Beginn der IPA und die Zeile I den tatsächlichen Aufwand. Abweichungen sind im Arbeitsjournal begründet.

#zeitplan(
  tage: tage,
  raster: 4,
  stunden-pro-tag: 8,
  // Blockangaben: "3" = ganzer Tag 3, "3.2" = Tag 3 Block 2,
  // "3.2-4.1" = Bereich, mehrere Angaben als Array.
  aktivitaeten: (
    (phase: "Informieren"),
    (name: "Aufgabenstellung analysieren", soll: "1.1", ist: "1.1"),
    (phase: "Planen"),
    (name: "Zeitplan erstellen", soll: "1.2", ist: "1.2"),
    (name: "Lösungsvarianten ausarbeiten", soll: "2.1", ist: "2.1-2.2"),
    (name: "Testkonzept erstellen", soll: "3.1", ist: "3.1"),
    (phase: "Entscheiden"),
    (name: "Variante bewerten und wählen", soll: "3.2", ist: "3.2"),
    (phase: "Realisieren"),
    (name: "Umsetzung", soll: "4-6", ist: "4-7.1"),
    (phase: "Kontrollieren"),
    (name: "Tests durchführen", soll: "7", ist: "7.2-8.1"),
    (phase: "Auswerten"),
    (name: "Ergebnisse auswerten", soll: "8.1", ist: "8.2"),
    (phase: "Dokumentation"),
    (name: "IPA-Bericht schreiben", soll: ("2.2", "8.2-10.1"), ist: "9-10.1"),
    (name: "Korrekturlesen und Abgabe", soll: "10.2", ist: "10.2"),
    (meilenstein: "Abgabe IPA-Bericht", soll: "10.2", ist: "10.2"),
  ),
  // Alternative: extern erstellten Zeitplan einbinden.
  // bild: image("../../bilder/zeitplan.png", width: 100%),
  caption: [Zeitplan mit Soll/Ist-Vergleich],
) <fig-zeitplan>

#set page(flipped: false)

== Soll/Ist-Vergleich

// A05.2–A05.4: Abweichungen, Risiken, Korrekturmassnahmen, nicht erreichte Ziele.

#todo[Wesentliche Abweichungen zwischen Soll und Ist erläutern, aufgetretene Risiken und die Reaktion darauf beschreiben sowie nicht erreichte Ziele und Nacharbeiten nennen. Gibt es keine, dies begründen.]
