#import "../../../template/lib.typ": *

// Leitfaden 3.2.2: System-Beschreibung, gewählte Parameter, Schlüsselstellen von
// Scripts und Programmen mit Erklärungen, aussagekräftige Screenshots
// (sparsam). Systemeinstellungen so detailliert, dass eine Fachperson das
// gleiche System aufbauen könnte.

= Realisieren

== Systembeschreibung

#figure(
  bild-platzhalter[Architektur- oder Netzwerkdiagramm],
  caption: [Architektur der Lösung],
)

#todo[Aufbau der Lösung und Zusammenspiel der Komponenten beschreiben.]

== Umsetzung

// Applikationsentwicklung: Schlüsselstellen im Code erklären. Code, der nicht
// selbst geschrieben wurde, mit `quelle:` deklarieren.

#code(caption: [Beispiel einer Schlüsselstelle])[
```python
def berechne_total(positionen: list[Position]) -> Decimal:
    # Rabatte werden pro Position vor der Summierung angewendet.
    return sum((p.preis * p.menge * (1 - p.rabatt) for p in positionen), Decimal(0))
```
]

#todo[Erklären, weshalb die Schlüsselstelle so umgesetzt wurde.]

// Plattformentwicklung: gewählte Parameter und Konfiguration begründen.

#parameter-tabelle(
  (
    ([Hostname], [`srv-app-01`], [Gemäss Namenskonvention des Betriebs.]),
    ([IP-Adresse], [`10.0.10.21/24`], [Statische Adresse im Server-VLAN.]),
  ),
  caption: [Gewählte Parameter des Servers],
)

// Explizit KI-generierte Passagen markieren (Leitfaden 3.3):
#ki(werkzeug: [ChatGPT], zweck: [Entwurf der Erklärung zur Konfiguration])[
  Text, der von einem KI-Werkzeug generiert und übernommen wurde.
]

== Installation und Inbetriebnahme

#todo[Installationsanweisung oder Verweis auf das separate Anhang-PDF.]
