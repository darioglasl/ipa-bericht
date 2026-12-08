#import "@preview/limmat-ipa:0.1.0": *

// A11: Rollen passend zur Projektmethode identifizieren (A11.1), korrekt und
// verständlich beschreiben (A11.2) und grafisch darstellen, z. B. als
// Organigramm, vollständig und mit korrekten Abhängigkeiten (A11.3). Der
// Nachweis gehört in Teil 1 (A11.4).

= Projektaufbauorganisation

Die Rollen ergeben sich aus dem Qualifikationsverfahren und der gewählten Projektmethode. @fig-organigramm zeigt die Beziehungen zwischen den Rollen, @tab-rollen beschreibt Aufgaben und Verantwortung.

#organigramm(
  (
    (([Hauptexpert/in], [Name]), ([Nebenexpert/in], [Name])),
    (([Vorgesetzte Fachkraft], [Name]),),
    (([Kandidat/in], [Name]),),
  ),
  caption: [Projektaufbauorganisation der IPA],
) <fig-organigramm>

#rollen-tabelle(
  (
    (
      rolle: [Kandidat/in],
      person: [Name],
      aufgaben: [Plant und führt die IPA selbstständig durch, dokumentiert sie im IPA-Bericht und präsentiert das Resultat.],
    ),
    (
      rolle: [Vorgesetzte Fachkraft (VF)],
      person: [Name],
      aufgaben: [Formuliert die Aufgabenstellung, begleitet die IPA fachlich, führt Beobachtungsprotokolle und bewertet Produkt und Bericht.],
    ),
    (
      rolle: [Hauptexpert/in (HEX)],
      person: [Name],
      aufgaben: [Prüft die Aufgabenstellung, ist verantwortlich für die korrekte Durchführung, legt die Termine fest und erfasst sie auf PkOrg, leitet das Fachgespräch und erarbeitet den Notenvorschlag.],
    ),
    (
      rolle: [Nebenexpert/in (NEX)],
      person: [Name],
      aufgaben: [Nimmt an Präsentation, Demonstration und Fachgespräch teil, protokolliert detailliert und wirkt beim Notenvorschlag mit.],
    ),
  ),
  caption: [Rollen, Aufgaben und Verantwortung],
) <tab-rollen>

#todo[Rollen aus der gewählten Projektmethode ergänzen, z. B. Product Owner bei Scrum oder Auftraggeber/in bei HERMES, sowie weitere beteiligte Personen (Ansprechpersonen, Kundschaft).]
