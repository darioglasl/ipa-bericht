// Layout des IPA-Berichts (Kanton Zürich, PK19).
//
// Grundlagen:
//   - Katalog der Beurteilungskriterien IPA Informatiker/in EFZ BiVo 2021,
//     V1.4, gültig ab 1.11.2026 (Doc01–Doc08, A01, A04, A05, A10–A12)
//   - QV-Leitfaden IPA der Prüfungskommission 19, Version 2027.4, Kapitel 3

#import "components.typ": *

// Nummerierung der Kapitel. Die Teil-Überschriften (Ebene 1) sind nicht
// nummeriert und zählen deshalb nicht mit: Kapitel werden über beide Teile
// fortlaufend nummeriert.
#let _kapitel-nummer(..n) = {
  let n = n.pos()
  if n.len() > 1 { numbering("1.1", ..n.slice(1)) }
}
#let _anhang-nummer(..n) = {
  let n = n.pos()
  if n.len() > 1 { numbering("A.1", ..n.slice(1)) }
}

// Personenangabe auf dem Titelblatt.
#let _person(p) = {
  if p == none { return [] }
  p.name
  if p.at("email", default: none) != none {
    linebreak()
    text(size: 0.85em, fill: luma(90), link("mailto:" + p.email, p.email))
  }
}

// Gemeinsame Seiten- und Textformatierung für Bericht und Anhang (Doc02, Doc03).
#let _basis(
  titel: "",
  kandidat: (:),
  firma: (:),
  datum: datetime.today(),
  akzentfarbe: rgb("#1f4e79"),
  body,
) = {
  // Doc03.5: Der Bericht muss digital durchsuchbar sein. Typst erzeugt Text,
  // nicht Bilder; Text deshalb nie als Screenshot einfügen.
  set document(title: titel, author: kandidat.name, date: auto)
  set text(font: "Libertinus Serif", size: 11pt, lang: "de", region: "ch")
  set par(justify: true, leading: 0.65em, spacing: 1.1em)

  // Doc02.5: Keine Schusterjungen und Hurenkinder.
  set text(costs: (widow: 1000%, orphan: 1000%))

  show raw: set text(font: "DejaVu Sans Mono", size: 8.5pt)
  show raw.where(block: true): block.with(
    width: 100%,
    fill: luma(246),
    inset: 8pt,
    radius: 2pt,
    stroke: 0.5pt + luma(220),
  )
  show link: set text(fill: akzentfarbe.darken(10%))

  // Doc05: Beschriftungen stehen bei allen Abbildungen, Tabellen, Code und
  // KI-Passagen unter dem Inhalt. Tabellen umbrechen über Seiten.
  set table(stroke: 0.5pt + luma(170), inset: 5pt)
  show table: set par(justify: false)
  show figure: set block(breakable: true)
  set figure.caption(position: bottom)
  show figure.caption: set text(size: 0.9em)
  show figure.where(kind: "ki"): set align(left)
  show figure.where(kind: "ki"): it => {
    set text(size: 0.95em)
    block(width: 100%, {
      it.body
      v(0.3em)
      text(size: 0.85em, fill: orange.darken(30%))[*#it.supplement #context it.counter.display()* -- #it.caption.body]
    })
  }

  // Glossar-Einträge: ohne Beschriftung, Verweise zeigen den Begriff.
  show figure.where(kind: "glossar"): it => block(above: 0.9em, below: 0.9em, align(left, it.body))
  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure and el.kind == "glossar" {
      link(el.location(), el.caption.body)
    } else {
      it
    }
  }

  // Überschriften (Doc02.3, Doc02.4).
  set heading(numbering: _kapitel-nummer, supplement: [Kapitel])
  show heading: set text(fill: akzentfarbe)
  show heading: set block(above: 1.6em, below: 0.9em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(30%)
    block(width: 100%, {
      set text(size: 26pt, weight: "bold")
      it.body
      v(-0.4em)
      line(length: 100%, stroke: 1.5pt + akzentfarbe)
    })
  }
  show heading.where(level: 2): it => {
    pagebreak(weak: true)
    set text(size: 18pt)
    block(below: 1.2em, {
      if it.numbering != none {
        counter(heading).display(it.numbering)
        h(0.6em)
      }
      it.body
    })
  }
  show heading.where(level: 3): set text(size: 14pt)
  show heading.where(level: 4): set text(size: 12pt)
  show heading.where(level: 5): set text(size: 11pt)

  // Doc03.1: Kopf- und Fusszeile mit Seitennummer, Druckdatum und Name.
  set page(
    paper: "a4",
    margin: (x: 2.5cm, top: 2.8cm, bottom: 2.6cm),
    header: {
      set text(size: 9pt, fill: luma(80))
      grid(
        columns: (1fr, auto),
        align: (left, right),
        titel, [IPA #datum.year()#if firma.at("name", default: none) != none [ · #firma.name]],
      )
      v(-0.5em)
      line(length: 100%, stroke: 0.5pt + luma(170))
    },
    footer: {
      set text(size: 9pt, fill: luma(80))
      line(length: 100%, stroke: 0.5pt + luma(170))
      v(-0.5em)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        kandidat.name,
        context [Seite #counter(page).display("1 von 1", both: true)],
        [Druckdatum: #datum.display("[day].[month].[year]")],
      )
    },
  )

  _akzent.update(akzentfarbe)
  body
}

/// Vorlage für den IPA-Bericht.
///
/// - `titel`, `untertitel`: Titel der Arbeit gemäss Aufgabenstellung in PkOrg.
/// - `kandidat`, `vf`, `hex`, `nex`, `bb`: Dictionaries mit `name` und optional `email`.
/// - `fachrichtung`: "Applikationsentwicklung" oder "Plattformentwicklung".
/// - `firma`: Dictionary mit `name`, optional `adresse` und `logo` (z. B. `image("bilder/logo.png")`).
/// - `zeitraum`: Dictionary mit `von` und `bis` (datetime).
/// - `datum`: Druckdatum (Doc03.1), standardmässig heute.
/// - `akzentfarbe`: Farbe für Überschriften und Tabellenköpfe.
#let ipa-bericht(
  titel: "",
  untertitel: none,
  kandidat: (name: ""),
  fachrichtung: "Applikationsentwicklung",
  firma: (:),
  vf: none,
  hex: none,
  nex: none,
  bb: none,
  zeitraum: none,
  datum: datetime.today(),
  akzentfarbe: rgb("#1f4e79"),
  body,
) = {
  show: _basis.with(titel: titel, kandidat: kandidat, firma: firma, datum: datum, akzentfarbe: akzentfarbe)

  // --- Titelblatt -----------------------------------------------------------
  page(header: none, footer: none, {
    set par(justify: false)
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 10pt, fill: luma(80))[
        Qualifikationsverfahren Informatiker/in EFZ \
        Prüfungskommission 19 · Kanton Zürich
      ],
      firma.at("logo", default: none),
    )
    v(1fr)
    text(size: 12pt, fill: akzentfarbe, weight: "bold", tracking: 0.05em, upper[Individuelle praktische Arbeit])
    v(0.4em)
    text(size: 26pt, weight: "bold", titel)
    if untertitel != none {
      v(0.2em)
      text(size: 15pt, untertitel)
    }
    v(0.6em)
    line(length: 100%, stroke: 1.5pt + akzentfarbe)
    text(size: 11pt)[Informatiker/in EFZ, Fachrichtung #fachrichtung]
    v(1.2fr)
    let zeilen = (
      ([Kandidat/in], _person(kandidat)),
      ([Lehrbetrieb], if firma.at("name", default: none) != none {
        firma.name
        if firma.at("adresse", default: none) != none [ \ #firma.adresse]
      }),
      ([Vorgesetzte Fachkraft], if vf != none { _person(vf) }),
      ([Hauptexpert/in], if hex != none { _person(hex) }),
      ([Nebenexpert/in], if nex != none { _person(nex) }),
      ([Berufsbildner/in], if bb != none { _person(bb) }),
      ([Durchführung], if zeitraum != none [#zeitraum.von.display("[day].[month].[year]") -- #zeitraum.bis.display("[day].[month].[year]")]),
      ([Druckdatum], datum.display("[day].[month].[year]")),
    ).filter(((_, v)) => v != none)
    grid(
      columns: (4.2cm, 1fr),
      row-gutter: 0.9em,
      ..zeilen.map(((k, v)) => (text(fill: akzentfarbe, weight: "bold", k), v)).flatten(),
    )
    v(0.5fr)
  })

  // --- Inhaltsverzeichnis (Doc03.2) ------------------------------------------
  {
    show outline.entry.where(level: 1): it => {
      v(1.2em, weak: true)
      strong(it)
    }
    heading(level: 2, numbering: none, outlined: false)[Inhaltsverzeichnis]
    outline(title: none, depth: 4, indent: auto)
  }

  // Kapitel werden mit `=` geschrieben und landen auf Ebene 2, unterhalb der
  // Teile (siehe `teil`).
  set heading(offset: 1)
  body
}

/// Beginnt Teil 1 oder Teil 2 des Berichts (Leitfaden 3.2, Doc01.1).
#let teil(nr, titel, beschreibung: none) = {
  heading(level: 1, numbering: none)[Teil #nr: #titel]
  if beschreibung != none {
    set text(size: 12pt, fill: luma(70))
    beschreibung
  }
}

/// Kurzfassung am Anfang von Teil 2 (Doc06).
///
/// `abschnitte`: 3 bis 4 Paare `(titel, inhalt)`. Die Kurzfassung ist auf eine
/// A4-Seite begrenzt und enthält keine Grafiken; Verstösse werden markiert.
#let kurzfassung(..abschnitte) = {
  let abschnitte = abschnitte.pos()
  heading(depth: 1, numbering: none)[Kurzfassung]
  if abschnitte.len() < 3 or abschnitte.len() > 4 {
    todo[Die Kurzfassung soll 3 bis 4 Abschnitte haben (Doc06.4), aktuell #abschnitte.len().]
  }
  let inhalt = {
    show image: _ => todo[Keine Grafiken in der Kurzfassung (Doc06.3).]
    show figure: _ => todo[Keine Grafiken in der Kurzfassung (Doc06.3).]
    for (titel, text-inhalt) in abschnitte {
      block(below: 0.5em, sticky: true, context text(fill: _akzent.get(), weight: "bold", titel))
      text-inhalt
      parbreak()
    }
  }
  layout(groesse => {
    // Platz für die Überschrift der Kurzfassung abziehen.
    let verfuegbar = groesse.height - 3.2cm
    if measure(block(width: groesse.width, inhalt)).height > verfuegbar {
      todo[Die Kurzfassung ist länger als eine A4-Seite (Doc06.3).]
    }
  })
  inhalt
}

/// Verzeichnisse am Ende von Teil 2: Quellen, Glossar, Abbildungen, Tabellen,
/// Code und KI-Passagen (Doc03.3, Doc03.4, Leitfaden 3.3). Leere Verzeichnisse
/// (ausser Quellen und Glossar) werden weggelassen.
#let verzeichnisse(quellen: none, glossar-eintraege: none) = {
  let titel(t) = heading(level: 2, numbering: none, t)

  titel[Quellenverzeichnis]
  if quellen != none { quellen } else { todo[Quellenverzeichnis fehlt (Doc03.4).] }

  titel[Glossar]
  if glossar-eintraege != none { glossar(glossar-eintraege) } else { todo[Glossar fehlt (Doc03.3).] }

  let ziele = (
    ([Abbildungen], figure.where(kind: image)),
    ([Tabellen], figure.where(kind: table)),
    ([Code], figure.where(kind: "code")),
    ([KI-generierte Passagen], figure.where(kind: "ki")),
  )
  context {
    let vorhanden = ziele.filter(((_, ziel)) => query(ziel).len() > 0)
    if vorhanden.len() > 0 {
      titel[Verzeichnisse]
      for (t, ziel) in vorhanden {
        heading(level: 3, numbering: none, t)
        outline(title: none, target: ziel)
      }
    }
  }
}

/// Beginnt den Anhang im Bericht. Kapitel werden mit A, B, ... nummeriert.
/// Verwendung: `#show: anhang`
#let anhang(body) = {
  heading(level: 1, numbering: none)[Anhang]
  counter(heading).update(0)
  set heading(numbering: _anhang-nummer)
  body
}

/// Vorlage für ein separates Anhang-PDF (Leitfaden 3.2.2: Dokumente, die im
/// Projekt separat abgegeben würden, z. B. Benutzerhandbuch).
#let ipa-anhang(
  titel: "",
  dokument: "Anhang",
  kandidat: (name: ""),
  firma: (:),
  datum: datetime.today(),
  akzentfarbe: rgb("#1f4e79"),
  ..rest,
  body,
) = {
  show: _basis.with(titel: titel, kandidat: kandidat, firma: firma, datum: datum, akzentfarbe: akzentfarbe)
  page(header: none, footer: none, {
    v(1fr)
    text(size: 12pt, fill: akzentfarbe, weight: "bold", tracking: 0.05em, upper[Anhang zum IPA-Bericht])
    v(0.4em)
    text(size: 26pt, weight: "bold", dokument)
    v(0.2em)
    text(size: 15pt, titel)
    v(0.6em)
    line(length: 100%, stroke: 1.5pt + akzentfarbe)
    [#kandidat.name · Druckdatum #datum.display("[day].[month].[year]")]
    v(1.5fr)
  })
  heading(level: 2, numbering: none, outlined: false)[Inhaltsverzeichnis]
  outline(title: none, depth: 3, indent: auto)
  set heading(offset: 1, numbering: _anhang-nummer)
  body
}
