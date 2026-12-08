#import "../../../template/lib.typ": *

// Leitfaden 3.2: Testmethoden, Testdrehbuch, Testberichte.

= Kontrollieren

== Testfälle und Testprotokoll

#testfall(
  id: "T-01",
  titel: [Beispieltestfall],
  anforderung: [A-01],
  vorbedingung: [System ist installiert und erreichbar.],
  schritte: ([Schritt 1], [Schritt 2]),
  erwartet: [Erwartetes Resultat.],
  resultat: [Effektives Resultat.],
  status: "ok",
  datum: datetime(year: 2026, month: 3, day: 10),
  tester: [Vorname Nachname],
)

#testfall(
  id: "T-02",
  titel: [Weiterer Testfall],
  anforderung: [A-02],
  schritte: ([Schritt 1],),
  erwartet: [Erwartetes Resultat.],
  status: "offen",
)

== Testbericht

#tabelle(
  kopf: ([Testfall], [Status], [Bemerkung]),
  spalten: (auto, auto, 1fr),
  zeilen: (
    ([T-01], [bestanden], []),
    ([T-02], [offen], [Begründung, weshalb nicht durchgeführt.]),
  ),
  caption: [Zusammenfassung der Testergebnisse],
)

#todo[Testergebnisse bewerten. Wie wird mit fehlgeschlagenen oder offenen Tests umgegangen?]
