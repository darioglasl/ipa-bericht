#import "@preview/limmat-ipa:0.1.0": *

= Vorbereitung

// A01.1, A01.2: Auftragsanalyse mit Darstellungsmethoden (z. B. Zielstruktur,
// Use-Case- oder Kontextdiagramm, Anforderungstabelle).

== Auftragsanalyse

#todo[Umfeld beschreiben, Aufgabenstellung präzisieren und Ziele festhalten.]

#figure(
  bild-platzhalter[Kontext- oder Use-Case-Diagramm],
  caption: [Kontextdiagramm der Lösung],
)

== Product Backlog

#tabelle(
  kopf: ([ID], [User Story], [Akzeptanzkriterien], [Priorität], [Schätzung]),
  spalten: (auto, 1fr, 1fr, auto, auto),
  zeilen: (
    ([US-01], [Als ... möchte ich ..., damit ...], [Kriterium], [Hoch], [3 SP]),
    ([US-02], [Als ... möchte ich ..., damit ...], [Kriterium], [Mittel], [5 SP]),
  ),
  caption: [Product Backlog zu Beginn der IPA],
)

== Definition of Done

// A12.3 (agil): Die DoD legt fest, wann eine User Story als abgeschlossen
// gilt. Die Tests in den Sprints werden gegen diese Kriterien geprüft.

#tabelle(
  kopf: ([Kürzel], [Kriterium]),
  spalten: (auto, 1fr),
  zeilen: (
    ([AK], [Akzeptanzkriterien der User Story sind erfüllt.]),
    ([Test], [Automatisierte Tests sind geschrieben und bestehen.]),
    ([Review], [Code-Review bzw. Kontrolle durch die VF ist erfolgt.]),
    ([Doku], [Dokumentation ist nachgeführt.]),
  ),
  caption: [Definition of Done],
)

== Lösungsvarianten und Entscheid

#todo[Varianten aufzeigen, bewerten (z. B. mit `bewertungsmatrix`) und Entscheid begründen.]

== Testkonzept

// A12.1: Testinfrastruktur reproduzierbar beschreiben.

#todo[Testmethoden beschreiben.]

#parameter-tabelle(
  (
    ([Testsystem], [Version bzw. Konfiguration], []),
    ([Testdaten], [Herkunft und Umfang], []),
    ([Werkzeuge], [Name und Version], []),
  ),
  kopf: ([Komponente], [Version bzw. Konfiguration], [Bemerkung]),
  caption: [Testinfrastruktur],
)
