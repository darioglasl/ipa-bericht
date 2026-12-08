#import "../../../template/lib.typ": *

// A1: Auftragsanalyse. A2: Informations-Recherche (fehlende Informationen
// systematisch recherchieren, keine allgemein bekannten Sachverhalte
// wiedergeben, Quellen und KI deklarieren). A3: Aufbereitung mit Grafiken,
// Diagrammen und Tabellen.

= Informieren

== Umfeld

#todo[Systemumgebung, beteiligte Systeme und Schnittstellen beschreiben, soweit sie für die Arbeit relevant sind.]

#figure(
  bild-platzhalter[Übersicht der Systemumgebung],
  caption: [Systemumgebung],
)

== Präzisierung der Aufgabenstellung

#todo[Unklare Punkte der Aufgabenstellung präzisieren. Welche Annahmen wurden getroffen und mit wem abgesprochen?]

== Anforderungen

// AE: fachliche und technische Anforderungen (G1). PE: Anforderungen an
// Infrastruktur und Dienste.

#tabelle(
  kopf: ([ID], [Anforderung], [Priorität], [Quelle]),
  spalten: (auto, 1fr, auto, auto),
  zeilen: (
    ([A-01], [Beschreibung der Anforderung], [Muss], [Aufgabenstellung]),
    ([A-02], [Beschreibung der Anforderung], [Kann], [Abklärung mit VF]),
  ),
  caption: [Anforderungen],
)

== Abklärungen

#todo[Durchgeführte Abklärungen und Recherchen mit Ergebnis und Quelle beschreiben, z. B. @qv-leitfaden.]
