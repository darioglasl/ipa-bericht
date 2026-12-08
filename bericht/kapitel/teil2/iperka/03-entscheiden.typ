#import "../../../template/lib.typ": *

// Leitfaden 3.2.2: Varianten aufzeigen und Entscheide begründen.

= Entscheiden

== Auswahlkriterien

#todo[Kriterien und deren Gewichtung herleiten und begründen.]

== Bewertung

#bewertungsmatrix(
  kriterien: (
    ("Erfüllung der Anforderungen", 3),
    ("Wartbarkeit", 2),
    ("Aufwand", 2),
    ("Integration in bestehende Umgebung", 1),
  ),
  varianten: (
    ("Variante A", (4, 3, 4, 5)),
    ("Variante B", (5, 4, 2, 3)),
  ),
  skala: 5,
  caption: [Bewertung der Lösungsvarianten (Punkte 1–5, in Klammern gewichtet)],
)

== Entscheid

#todo[Gewählte Variante nennen und den Entscheid begründen.]
