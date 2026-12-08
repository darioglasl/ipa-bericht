// Separates Anhang-PDF (Leitfaden 3.2.2): Dokumente, die vom Projekt her separat
// abgegeben würden, z. B. ein Benutzerhandbuch. Wird zusammen mit dem Bericht
// auf PkOrg hochgeladen.
// Kompilieren: typst compile anhang.typ

#import "@preview/limmat-ipa:0.1.0": *
#import "metadaten.typ": metadaten

#show: ipa-anhang.with(..metadaten, dokument: "Benutzerhandbuch")

= Einleitung

Dieses Dokument richtet sich an ... und beschreibt ...

= Installation

#todo[Installationsschritte so beschreiben, dass eine Fachperson das System nachbauen kann.]

= Bedienung

#todo[Funktionen mit aussagekräftigen Screenshots beschreiben.]
