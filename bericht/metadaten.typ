// Angaben zur IPA. Werden von main.typ (Bericht) und anhang.typ (separates
// Anhang-PDF) gemeinsam verwendet.

#let metadaten = (
  // Titel gemäss Aufgabenstellung in PkOrg.
  titel: "Titel der IPA gemäss Aufgabenstellung",
  untertitel: "Optionaler Untertitel",
  kandidat: (name: "Vorname Nachname", email: "vorname.nachname@firma.ch"),
  // "Applikationsentwicklung" oder "Plattformentwicklung"
  fachrichtung: "Applikationsentwicklung",
  firma: (
    name: "Musterfirma AG",
    adresse: "Musterstrasse 1, 8000 Zürich",
    // Optional: Firmenlogo, z. B. image("bilder/logo.png", height: 1.5cm)
    logo: none,
  ),
  vf: (name: "Vorgesetzte Fachkraft", email: "vf@firma.ch"),
  hex: (name: "Hauptexpertin oder Hauptexperte", email: none),
  nex: (name: "Nebenexpertin oder Nebenexperte", email: none),
  // Optional, sonst none
  bb: (name: "Berufsbildnerin oder Berufsbildner", email: none),
  zeitraum: (
    von: datetime(year: 2026, month: 3, day: 2),
    bis: datetime(year: 2026, month: 3, day: 13),
  ),
  // Firmenfarbe (optional), wird für Überschriften und Tabellenköpfe verwendet.
  akzentfarbe: rgb("#1f4e79"),
)
