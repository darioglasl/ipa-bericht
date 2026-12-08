#import "@preview/limmat-ipa:0.1.0": *
#import "../../metadaten.typ": metadaten

// Leitfaden 3.2.1: tägliche Notizen mit Datum, 3 bis max. 10 Seiten, keine
// Minutenabrechnung. Doc07: individuelle Tagesberichte, alle Aktivitäten,
// Überzeit, Erfolge und Misserfolge (kritisch hinterfragt) und sämtliche
// Unterstützung inkl. KI-Nutzung vollständig aufgelistet und begründet.
// A10: Rückmeldungen und Vorgaben von Beteiligten dokumentieren (Feld
// `besprechungen`).

#let tage = ipa-tage(metadaten.zeitraum.von, anzahl: 10)

= Arbeitsjournal

#journaltag(
  tag: 1,
  datum: tage.at(0),
  arbeiten: [
    - Aufgabenstellung analysiert und offene Fragen notiert
    - Zeitplan erstellt
  ],
  ziele: [Zeitplan erstellt und mit der VF besprochen.],
  probleme: [Keine.],
  tests: [Keine.],
  hilfestellungen: [Keine.],
  ueberzeit: [Keine.],
  zeitplan: [Im Zeitplan.],
  besprechungen: [Kick-off mit der VF: offene Fragen zur Aufgabenstellung geklärt, Ergebnis in Kapitel "Präzisierung der Aufgabenstellung" festgehalten.],
  reflexion: [Was ist gut gelaufen, was nicht, und weshalb?],
)

#journaltag(tag: 2, datum: tage.at(1))
#journaltag(tag: 3, datum: tage.at(2))
#journaltag(tag: 4, datum: tage.at(3))
#journaltag(tag: 5, datum: tage.at(4))
#journaltag(tag: 6, datum: tage.at(5))
#journaltag(tag: 7, datum: tage.at(6))
#journaltag(tag: 8, datum: tage.at(7))
#journaltag(tag: 9, datum: tage.at(8))
#journaltag(tag: 10, datum: tage.at(9))
