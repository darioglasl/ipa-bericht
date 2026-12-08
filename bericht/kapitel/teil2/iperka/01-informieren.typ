#import "../../../template/lib.typ": *

// A01.1, A01.2: Projektauftrag analysieren und die Erkenntnisse mit
// geeigneten Darstellungsmethoden dokumentieren (z. B. Zielstruktur,
// Use-Case- oder Kontextdiagramm, Anforderungstabelle); sie sind die
// Grundlage, um die Projektziele zu verfolgen. A02: Informations-Recherche (fehlende Informationen
// systematisch recherchieren, keine allgemein bekannten Sachverhalte
// wiedergeben, Quellen und KI deklarieren). A03: Aufbereitung mit Grafiken,
// Diagrammen und Tabellen.

= Informieren

== Umfeld

#todo[Systemumgebung, beteiligte Systeme und Schnittstellen beschreiben, soweit sie für die Arbeit relevant sind.]

#figure(
  bild-platzhalter[Übersicht der Systemumgebung],
  caption: [Systemumgebung],
)

== Auftragsanalyse

=== Präzisierung der Aufgabenstellung

#todo[Unklare Punkte der Aufgabenstellung präzisieren. Welche Annahmen wurden getroffen und mit wem abgesprochen?]

=== Zielstruktur

#tabelle(
  kopf: ([ID], [Ziel], [Messgrösse bzw. Abnahmekriterium], [Bezug zur Aufgabenstellung]),
  spalten: (auto, 1fr, 1fr, auto),
  zeilen: (
    ([Z-01], [Ziel aus der Aufgabenstellung], [Woran die Zielerreichung gemessen wird], [Detaillierte Aufgabenstellung]),
    ([Z-02], [Weiteres Ziel], [Messgrösse], [Präzisierung mit VF]),
  ),
  caption: [Zielstruktur],
)

=== Kontext

#figure(
  bild-platzhalter[Kontext- oder Use-Case-Diagramm],
  caption: [Kontextdiagramm der Lösung],
)

#todo[Systemgrenze, Akteure und Schnittstellen im Diagramm erklären.]

=== Anforderungen

// AE: fachliche und technische Anforderungen (G01). PE: Anforderungen an
// Infrastruktur und Dienste. Jede Anforderung einem Ziel zuordnen.

#tabelle(
  kopf: ([ID], [Anforderung], [Ziel], [Priorität], [Quelle]),
  spalten: (auto, 1fr, auto, auto, auto),
  zeilen: (
    ([AF-01], [Beschreibung der Anforderung], [Z-01], [Muss], [Aufgabenstellung]),
    ([AF-02], [Beschreibung der Anforderung], [Z-02], [Kann], [Abklärung mit VF]),
  ),
  caption: [Anforderungen],
)

== Abklärungen

#todo[Durchgeführte Abklärungen und Recherchen mit Ergebnis und Quelle beschreiben, z. B. @qv-leitfaden.]
