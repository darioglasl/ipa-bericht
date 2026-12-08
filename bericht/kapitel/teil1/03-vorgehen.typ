#import "@preview/limmat-ipa:0.1.0": *

// A01.3, A01.4: Passende Projektmethode, Wahl nachvollziehbar und
// schriftlich begründet. Die Auftragsanalyse (A01.1, A01.2) steht in Teil 2. Teil 2 folgt der hier gewählten Methode (Doc01.3).

= Vorgehen

== Projektmethode

#todo[Gewählte Projektmethode (z. B. @iperka, Scrum, HERMES) beschreiben und die Wahl im Bezug auf die Aufgabenstellung begründen. Alternativen kurz nennen und begründen, weshalb sie nicht gewählt wurden.]

== Hilfsmittel und Vorarbeiten

// Leitfaden 3.3: Vorarbeiten und übernommenen Code deklarieren. Nicht selbst
// erstellte Teile (Codepassagen, Konfigurationen) zusätzlich im Text
// kennzeichnen und Hilfestellungen im Arbeitsjournal vermerken.

#tabelle(
  kopf: ([Hilfsmittel], [Verwendung]),
  spalten: (auto, 1fr),
  zeilen: (
    ([Typst], [Erstellung dieses Berichts.]),
  ),
  caption: [Verwendete Hilfsmittel],
)

#todo[Vorarbeiten und aus früheren Projekten übernommenen Code deklarieren. Falls es keine gibt, dies explizit festhalten.]

=== KI-Nutzung

// Leitfaden 3.3, Verwendung von KI-Tools: pro Tool Zweck, betroffene Kapitel
// oder Dateien und Prüfung der Ergebnisse nennen. Rechtschreib- und
// Übersetzungshilfen sowie im Betrieb übliche Code-Vervollständigung genügen
// als Sammelhinweis. Wesentliche KI-generierte Teile (ganze Kapitel,
// Kernlogik, Architekturentscheide) pro Abschnitt oder Modul kennzeichnen:
// im Bericht mit `ki(...)`, im Code mit `code(quelle: ...)`. Die Nutzung
// zusätzlich im Arbeitsjournal vermerken (Doc07). Vertrauliche Firmen- und
// Kundendaten nur in vom Betrieb freigegebene Tools eingeben.

#tabelle(
  kopf: ([Werkzeug], [Zweck], [Betroffene Kapitel oder Dateien], [Prüfung der Ergebnisse]),
  spalten: (auto, 1fr, 1fr, 1fr),
  zeilen: (
    ([z. B. ChatGPT], [z. B. Fehler suchen, Text formulieren], [z. B. Kapitel „Realisieren“, `src/import.ts`], [z. B. Tests ausgeführt, Text überarbeitet und Aussagen mit Quellen abgeglichen]),
    ([z. B. GitHub Copilot], [Code-Vervollständigung in der Entwicklungsumgebung], [Sammelhinweis, nicht einzeln gekennzeichnet], [Code-Review, Tests]),
  ),
  caption: [Verwendete KI-Werkzeuge],
)

#todo[Alle verwendeten KI-Werkzeuge eintragen. Falls keine verwendet wurden, dies explizit festhalten.]
