#import "../../../template/lib.typ": *

= Planen

== Lösungsvarianten

#todo[Mindestens zwei Lösungsvarianten beschreiben, mit Vor- und Nachteilen.]

=== Variante A

=== Variante B

== Testkonzept

// A12 (lineares Vorgehen): Testinfrastruktur so beschreiben, dass eine externe
// Fachperson die Tests mit gleichen Ergebnissen reproduzieren kann (A12.1),
// und relevante Testszenarien inkl. erwarteter Ergebnisse festlegen (A12.3).
// Die Durchführung folgt im Kapitel Kontrollieren (A12.4).

#todo[Testziele und Testmethoden (z. B. Unit-, Integrations-, Systemtests oder Funktionstests der Infrastruktur) beschreiben.]

=== Testinfrastruktur und Testumgebung

#parameter-tabelle(
  (
    ([Testsystem], [z. B. `srv-test-01`, Ubuntu 24.04], [Getrennt von der Produktion.]),
    ([Testdaten], [z. B. anonymisierter Datenexport vom 01.03.2026], [Realistische Datenmenge.]),
    ([Werkzeuge], [z. B. pytest 8.3, Browser, Messwerkzeuge], []),
  ),
  kopf: ([Komponente], [Version bzw. Konfiguration], [Bemerkung]),
  caption: [Testinfrastruktur],
)

=== Testszenarien

#tabelle(
  kopf: ([ID], [Szenario], [Testkomponente], [Erwartetes Ergebnis], [Anforderung]),
  spalten: (auto, 1fr, auto, 1fr, auto),
  zeilen: (
    ([T-01], [Beschreibung des Szenarios], [Funktion], [Erwartetes Ergebnis], [AF-01]),
    ([T-02], [Beschreibung des Szenarios], [Schnittstelle], [Erwartetes Ergebnis], [AF-02]),
  ),
  caption: [Testszenarien],
)
