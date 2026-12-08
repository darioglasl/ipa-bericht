// IPA-Bericht – Einstiegsdokument.
// Kompilieren: typst compile main.typ  (oder: typst watch main.typ)

#import "@preview/limmat-ipa:0.1.0": *
#import "metadaten.typ": metadaten
#import "glossar.typ": glossar-eintraege

#show: ipa-bericht.with(..metadaten)

// Projektmethode für Teil 2: "iperka", "scrum" oder "hermes".
// Die Struktur von Teil 2 muss der gewählten Methode folgen (Doc01.3).
// Die Ordner der nicht gewählten Methoden können gelöscht werden.
#let methode = "iperka"

// --- Teil 1: Umfeld und Ablauf (Leitfaden 3.2.1) ----------------------------
#teil(1, [Umfeld und Ablauf])

#include "kapitel/teil1/01-aufgabenstellung.typ"
#include "kapitel/teil1/02-projektaufbauorganisation.typ"
#include "kapitel/teil1/03-vorgehen.typ"
#include "kapitel/teil1/04-zeitplan.typ"
#include "kapitel/teil1/05-arbeitsjournal.typ"
#include "kapitel/teil1/06-persoenliches-fazit.typ"

// --- Teil 2: Projekt (Leitfaden 3.2.2) --------------------------------------
#teil(2, [Projekt])

#include "kapitel/teil2/kurzfassung.typ"
#include ("kapitel/teil2/" + methode + "/index.typ")

#verzeichnisse(
  quellen: bibliography("quellen.yml", title: none, style: "ieee", full: true),
  glossar-eintraege: glossar-eintraege,
)

// --- Anhang (optional, Doc01.1) ----------------------------------------------
// Quellcode und Ergänzungen wie Richtlinien gehören in den Anhang. Dokumente,
// die im Projekt separat abgegeben würden (z. B. Benutzerhandbuch), kommen
// in ein separates PDF, siehe anhang.typ.
#show: anhang
#include "kapitel/anhang/quellcode.typ"
