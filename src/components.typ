// Bausteine für den IPA-Bericht.
//
// Die Kommentare verweisen auf die Kriterien im Katalog der
// Beurteilungskriterien IPA BiVo 2021 (V1.4, z. B. "Doc07") und auf den
// QV-Leitfaden der PK19 Kanton Zürich (Version 2027.4).

// Akzentfarbe, wird von `ipa-bericht` gesetzt.
#let _akzent = state("ipa-akzent", rgb("#1f4e79"))

#let _wochentage = ("Montag", "Dienstag", "Mittwoch", "Donnerstag", "Freitag", "Samstag", "Sonntag")
#let _wochentage-kurz = ("Mo", "Di", "Mi", "Do", "Fr", "Sa", "So")

/// Formatiert ein Datum als TT.MM.JJJJ.
#let datum(d) = d.display("[day].[month].[year]")

/// Markiert eine offene Stelle. Vor der Abgabe müssen alle TODOs entfernt sein.
#let todo(body) = box(
  fill: red.lighten(88%),
  stroke: 0.5pt + red,
  inset: (x: 3pt),
  outset: (y: 3pt),
  radius: 2pt,
  text(fill: red.darken(30%), size: 0.9em)[*TODO:* #body],
)

/// Platzhalter für eine Abbildung, die noch eingefügt werden muss.
#let bild-platzhalter(hoehe: 5cm, body) = rect(
  width: 100%,
  height: hoehe,
  fill: luma(245),
  stroke: (dash: "dashed", paint: luma(150)),
  align(center + horizon, text(fill: luma(110))[#body]),
)

// Tabelle mit hervorgehobener, auf Folgeseiten wiederholter Kopfzeile.
#let _tabelle(kopf: (), ..args) = context {
  let hell = _akzent.get().lighten(80%)
  table(
    align: left,
    fill: (_, y) => if y == 0 { hell },
    ..args.named(),
    table.header(..kopf.map(strong)),
    ..args.pos(),
  )
}

/// Einfache Tabelle mit hervorgehobener Kopfzeile, die über Seiten umbricht.
///
/// `kopf`: Array mit den Spaltenüberschriften. `zeilen`: Array von Arrays.
#let tabelle(kopf: (), spalten: auto, zeilen: (), caption: none) = {
  let spalten = if spalten == auto { kopf.len() } else { spalten }
  figure(
    caption: caption,
    kind: table,
    _tabelle(columns: spalten, kopf: kopf, ..zeilen.flatten()),
  )
}

// ---------------------------------------------------------------------------
// Teil 1: Projektaufbauorganisation (A11)
// ---------------------------------------------------------------------------

/// Tabelle der Rollen mit Aufgaben und Verantwortung (A11.1, A11.2).
///
/// `rollen`: Array von Dictionaries mit `rolle`, `person` und `aufgaben`.
#let rollen-tabelle(rollen, caption: [Rollen, Aufgaben und Verantwortung]) = figure(
  caption: caption,
  kind: table,
  _tabelle(
    columns: (auto, auto, 1fr),
    kopf: ([Rolle], [Person], [Aufgaben und Verantwortung]),
    ..rollen.map(r => (strong(r.rolle), r.person, r.aufgaben)).flatten(),
  ),
)

/// Organigramm mit Ebenen von oben nach unten. A11.3 verlangt eine grafische
/// Darstellung der Projektaufbauorganisation.
///
/// `ebenen`: Array von Ebenen, jede Ebene ist ein Array von Paaren
/// `(rolle, name)`. Zwischen den Ebenen wird eine Verbindungslinie gezeichnet.
#let organigramm(ebenen, caption: [Projektaufbauorganisation]) = figure(caption: caption, kind: image, context {
  let akzent = _akzent.get()
  let kasten((rolle, name)) = box(
    width: 4.2cm,
    inset: 6pt,
    radius: 3pt,
    stroke: 0.8pt + akzent,
    fill: akzent.lighten(90%),
    align(center)[#text(size: 0.85em, fill: akzent, strong(rolle)) \ #text(size: 0.9em, name)],
  )
  stack(
    dir: ttb,
    ..ebenen
      .map(ebene => align(center, stack(dir: ltr, spacing: 0.6cm, ..ebene.map(kasten))))
      .intersperse(align(center, line(length: 0.6cm, angle: 90deg, stroke: 0.8pt + akzent))),
  )
})

// ---------------------------------------------------------------------------
// Teil 1: Zeitplan (A04, A05)
// ---------------------------------------------------------------------------

/// Liefert die IPA-Arbeitstage ab `start`. Wochenenden und die Daten in
/// `ausser` (z. B. Schultage, Feiertage) werden übersprungen.
#let ipa-tage(start, anzahl: 10, ausser: ()) = {
  let tage = ()
  let d = start
  while tage.len() < anzahl {
    if d.weekday() < 6 and d not in ausser { tage.push(d) }
    d = d + duration(days: 1)
  }
  tage
}

// Wandelt eine Blockangabe in eine Liste von Blockindizes (0-basiert) um.
//   "3"        ganzer Tag 3
//   "3.2"      Tag 3, Block 2
//   "3.2-4.1"  von Tag 3, Block 2 bis Tag 4, Block 1
//   "3-5"      Tag 3 bis Tag 5
#let _bloecke(spec, bpt) = {
  let specs = if type(spec) == array { spec } else { (spec,) }
  let index(p, ende) = {
    if p.contains(".") {
      let (t, b) = p.split(".")
      (int(t) - 1) * bpt + int(b) - 1
    } else if ende {
      int(p) * bpt - 1
    } else {
      (int(p) - 1) * bpt
    }
  }
  let res = ()
  for s in specs {
    let teile = str(s).split("-").map(x => x.trim())
    res += range(index(teile.first(), false), index(teile.last(), true) + 1)
  }
  res
}

/// Zeitplan mit Soll/Ist-Vergleich als Gantt-Tabelle (A04, A05.2).
///
/// - `tage`: Array der IPA-Tage (siehe `ipa-tage`).
/// - `raster`: Blocklänge in Stunden (2 oder 4, Leitfaden 3.2.1).
/// - `stunden-pro-tag`: Arbeitsstunden pro Tag.
/// - `aktivitaeten`: Array von Dictionaries:
///     `(phase: "Informieren")` erzeugt eine Phasenzeile,
///     `(name: "...", soll: ("1.1-1.2",), ist: ("1.1-2.1",))` eine Aktivität,
///     `(meilenstein: "...", soll: "5.2", ist: "6.1")` einen Meilenstein.
/// - `bild`: Statt der generierten Tabelle ein extern erstelltes Bild,
///   z. B. `image("bilder/zeitplan.png")`.
#let zeitplan(
  tage: (),
  raster: 4,
  stunden-pro-tag: 8,
  aktivitaeten: (),
  bild: none,
  caption: [Zeitplan mit Soll/Ist-Vergleich],
) = {
  if bild != none { return figure(bild, caption: caption) }
  figure(caption: caption, kind: table, context {
  let akzent = _akzent.get()
  let farbe-soll = akzent.lighten(65%)
  let farbe-ist = akzent
  let farbe-phase = akzent.lighten(85%)
  let bpt = calc.ceil(stunden-pro-tag / raster)
  let n = tage.len() * bpt
  let block-label = if bpt == 2 { ("VM", "NM") } else { range(1, bpt + 1).map(str) }
  let fmt-h(x) = if x == 0 { [] } else { [#x] }
  let stunden(bl) = bl.filter(i => i < n).len() * raster

  let zeilen = ()
  let total-soll = 0
  let total-ist = 0
  for a in aktivitaeten {
    if "phase" in a {
      zeilen.push(table.cell(colspan: n + 3, fill: farbe-phase, strong(a.phase)))
    } else if "meilenstein" in a {
      let soll = _bloecke(a.at("soll", default: ()), bpt)
      let ist = _bloecke(a.at("ist", default: ()), bpt)
      zeilen.push(table.cell(rowspan: 2, [◆ #a.meilenstein]))
      zeilen.push([S])
      zeilen += range(n).map(i => if i in soll { align(center, text(fill: akzent)[◆]) } else { [] })
      zeilen.push([])
      zeilen.push([I])
      zeilen += range(n).map(i => if i in ist { align(center, text(fill: akzent.darken(30%))[◆]) } else { [] })
      zeilen.push([])
    } else {
      let soll = _bloecke(a.at("soll", default: ()), bpt)
      let ist = _bloecke(a.at("ist", default: ()), bpt)
      total-soll += stunden(soll)
      total-ist += stunden(ist)
      zeilen.push(table.cell(rowspan: 2, a.name))
      zeilen.push([S])
      zeilen += range(n).map(i => table.cell(fill: if i in soll { farbe-soll }, []))
      zeilen.push(align(right, fmt-h(stunden(soll))))
      zeilen.push([I])
      zeilen += range(n).map(i => table.cell(fill: if i in ist { farbe-ist }, []))
      zeilen.push(align(right, fmt-h(stunden(ist))))
    }
  }

  let linie-tag = 0.8pt + luma(110)
  let linie = 0.3pt + luma(190)
  let legende-feld(farbe) = box(width: 1.2em, height: 0.7em, fill: farbe, baseline: 0.1em)

    {
      block(below: 0.6em, sticky: true, {
        set text(size: 8pt)
        align(left)[
          #legende-feld(farbe-soll) Soll (geplant)
          #h(1.5em) #legende-feld(farbe-ist) Ist (tatsächlich)
          #h(1.5em) ◆ Meilenstein
          #h(1.5em) S = Soll, I = Ist, h = Stunden, Raster #raster h
          #if bpt == 2 [(VM = Vormittag, NM = Nachmittag)]
        ]
      })
      set text(size: 7pt)
      table(
        columns: (auto, auto) + (1fr,) * n + (auto,),
        inset: (x: 2pt, y: 2.2pt),
        align: (x, y) => if x < 2 { left + horizon } else { center + horizon },
        stroke: (x, y) => (
          left: if x >= 2 and x < n + 2 and calc.rem(x - 2, bpt) == 0 { linie-tag } else if x == n + 2 { linie-tag } else { linie },
          top: linie,
          bottom: linie,
          right: linie,
        ),
        table.header(
          table.cell(rowspan: 2, align: left + bottom, strong[Aktivität]),
          table.cell(rowspan: 2, []),
          ..tage
            .enumerate()
            .map(((i, d)) => table.cell(
              colspan: bpt,
              [*Tag #(i + 1)* \ #_wochentage-kurz.at(d.weekday() - 1) #d.display("[day].[month].")],
            )),
          table.cell(rowspan: 2, align: center + bottom, strong[h]),
          ..range(tage.len()).map(_ => block-label).flatten(),
        ),
        ..zeilen,
        table.cell(rowspan: 2, strong[Total]),
        [S],
        table.cell(colspan: n, rowspan: 2, []),
        align(right, strong[#total-soll]),
        [I],
        align(right, strong[#total-ist]),
      )
    }
  })
}

// ---------------------------------------------------------------------------
// Teil 1: Arbeitsjournal (Leitfaden 3.2.1, Doc07)
// ---------------------------------------------------------------------------

/// Ein Tageseintrag im Arbeitsjournal.
///
/// Pflichtfelder gemäss Leitfaden 3.2.1 und Doc07 sind als benannte Argumente
/// vorgegeben. Hilfestellungen und KI-Nutzung sind vollständig aufzulisten
/// und zu begründen (Doc07.6). Optional: `besprechungen` (A10) und
/// `reflexion` (Doc07.5, Misserfolge kritisch hinterfragen). Ein nicht ausgefülltes Pflichtfeld wird als TODO markiert;
/// trifft ein Punkt nicht zu, schreibt man das explizit (z. B. `[Keine.]`).
#let journaltag(
  tag: none,
  datum: none,
  arbeiten: none,
  ziele: none,
  probleme: none,
  tests: none,
  hilfestellungen: none,
  ueberzeit: none,
  zeitplan: none,
  besprechungen: none,
  reflexion: none,
) = {
  let titel = {
    if tag != none [Tag #tag]
    if tag != none and datum != none [ -- ]
    if datum != none [#_wochentage.at(datum.weekday() - 1), #datum.display("[day].[month].[year]")]
  }
  heading(depth: 2, titel)
  let feld(wert) = if wert == none { todo[ausfüllen] } else { wert }
  let felder = (
    ([Ausgeführte Arbeiten], feld(arbeiten)),
    ([Erreichte Ziele], feld(ziele)),
    ([Aufgetretene Probleme], feld(probleme)),
    ([Tests], feld(tests)),
    ([Hilfestellungen (inkl. KI)], feld(hilfestellungen)),
    ([Nacht-, Wochenend- und Überzeitarbeit], feld(ueberzeit)),
    ([Vergleich mit Zeitplan], feld(zeitplan)),
  )
  // A10: Informationen und Rückmeldungen von VF, Experten und weiteren
  // Beteiligten dokumentieren und ihre Umsetzung nachweisen.
  if besprechungen != none { felder.push(([Besprechungen und Rückmeldungen], besprechungen)) }
  if reflexion != none { felder.push(([Reflexion], reflexion)) }
  // Ein Tageseintrag wird nicht über Seiten getrennt. Bei 3–10 Seiten für
  // 10 Tage (Leitfaden 3.2.1) passt ein Eintrag immer auf eine Seite.
  context {
    let hell = _akzent.get().lighten(90%)
    block(breakable: false, table(
      columns: (4.2cm, 1fr),
      align: left,
      stroke: 0.5pt + luma(190),
      fill: (x, _) => if x == 0 { hell },
      ..felder.map(((k, v)) => (strong(k), v)).flatten(),
    ))
  }
}

// ---------------------------------------------------------------------------
// Teil 2: Entscheiden, Realisieren, Kontrollieren
// ---------------------------------------------------------------------------

/// Gewichtete Bewertungsmatrix für Lösungsvarianten.
///
/// - `kriterien`: Array von Paaren `(kriterium, gewicht)`.
/// - `varianten`: Array von Paaren `(name, (punkte pro kriterium, ...))`.
/// - `skala`: Höchste Punktzahl pro Kriterium.
#let bewertungsmatrix(kriterien: (), varianten: (), skala: 5, caption: [Bewertungsmatrix]) = figure(caption: caption, kind: table, context {
  let akzent = _akzent.get()
  let summen = varianten.map(((_, punkte)) => punkte.zip(kriterien).map(((p, (_, g))) => p * g).sum())
  let max-summe = calc.max(..summen)
  let max-moeglich = kriterien.map(((_, g)) => g * skala).sum()
  let hell = akzent.lighten(80%)
  table(
    columns: (1fr, auto) + (auto,) * varianten.len(),
    align: (x, _) => if x == 0 { left } else { center },
    fill: (_, y) => if y == 0 { hell },
    table.header(
      strong[Kriterium],
      strong[Gewicht],
      ..varianten.map(((name, _)) => strong(name)),
    ),
    ..kriterien
      .enumerate()
      .map(((i, (k, g))) => (k, [#g], ..varianten.map(((_, p)) => [#p.at(i) (#(p.at(i) * g))])))
      .flatten(),
    strong[Total (max. #max-moeglich)],
    [],
    ..summen.map(s => table.cell(
      fill: if s == max-summe { akzent.lighten(60%) },
      strong[#s],
    )),
  )
})

/// Tabelle für gewählte Parameter oder Konfigurationen (z. B. Plattformentwicklung).
#let parameter-tabelle(zeilen, kopf: ([Parameter], [Wert], [Begründung]), caption: [Gewählte Parameter]) = tabelle(
  kopf: kopf,
  spalten: (auto, auto, 1fr),
  zeilen: zeilen,
  caption: caption,
)

/// Code-Ausschnitt mit Beschriftung. Code, der nicht selbst geschrieben
/// wurde, wird mit `quelle` deklariert (Leitfaden 3.3).
#let code(caption: none, quelle: none, body) = figure(
  kind: "code",
  supplement: [Code],
  caption: if quelle != none [#caption (Quelle: #quelle)] else { caption },
  body,
)

/// Status eines Testfalls: `"ok"`, `"nok"` oder `"offen"`.
#let _status(s) = {
  let (farbe, label) = if s == "ok" { (green.darken(20%), [bestanden]) } else if s == "nok" {
    (red.darken(10%), [nicht bestanden])
  } else { (luma(120), [offen]) }
  box(fill: farbe.lighten(85%), stroke: 0.5pt + farbe, inset: (x: 4pt), outset: (y: 2pt), radius: 2pt, text(
    fill: farbe,
    weight: "bold",
    label,
  ))
}

/// Testfall mit Ergebnis (Testdrehbuch und Testprotokoll in einem).
#let testfall(
  id: none,
  titel: none,
  anforderung: none,
  vorbedingung: none,
  schritte: (),
  erwartet: none,
  resultat: none,
  status: "offen",
  datum: none,
  tester: none,
) = {
  let zeilen = (
    ([Anforderung], anforderung),
    ([Vorbedingung], vorbedingung),
    ([Testschritte], if schritte.len() > 0 { enum(..schritte) }),
    ([Erwartetes Resultat], erwartet),
    ([Effektives Resultat], resultat),
    ([Status], _status(status)),
    ([Durchgeführt], if datum != none or tester != none {
      (if datum != none { datum.display("[day].[month].[year]") }, tester).filter(x => x != none).join[, ]
    }),
  ).filter(((_, v)) => v != none)
  figure(
    caption: [Testfall #id: #titel],
    kind: table,
    context {
      let hell = _akzent.get().lighten(90%)
      table(
        columns: (4cm, 1fr),
        align: left,
        fill: (x, _) => if x == 0 { hell },
        ..zeilen.map(((k, v)) => (strong(k), v)).flatten(),
      )
    },
  )
}

/// Nachweis der Tests gegen die Definition of Done bei agilem Vorgehen
/// (A12.3, A12.4 agil).
///
/// - `kriterien`: Array der DoD-Kriterien (Kurztext).
/// - `eintraege`: Array von Dictionaries mit `id`, `titel`, `erfuellt`
///   (Array von bool, eines pro Kriterium) und optional `bemerkung`.
#let dod-nachweis(kriterien: (), eintraege: (), caption: [Nachweis gegen die Definition of Done]) = figure(
  caption: caption,
  kind: table,
  context {
    let hell = _akzent.get().lighten(80%)
    let marke(ok) = if ok { text(fill: green.darken(20%), weight: "bold")[✓] } else {
      text(fill: red.darken(10%), weight: "bold")[✗]
    }
    table(
      columns: (auto, 1fr) + (auto,) * kriterien.len() + (1fr,),
      align: (x, _) => if x < 2 or x == kriterien.len() + 2 { left } else { center },
      fill: (_, y) => if y == 0 { hell },
      table.header(strong[ID], strong[User Story], ..kriterien.map(strong), strong[Bemerkung]),
      ..eintraege
        .map(e => (e.id, e.titel, ..e.erfuellt.map(marke), e.at("bemerkung", default: [])))
        .flatten(),
    )
  },
)

// ---------------------------------------------------------------------------
// Deklaration von KI-Nutzung (Leitfaden 3.3, A02.3, Doc07.6)
// ---------------------------------------------------------------------------

/// Markiert eine wesentliche KI-generierte Passage, pro Abschnitt
/// (Leitfaden 3.3). Alle Passagen erscheinen im KI-Verzeichnis. Die
/// Übersicht pro Werkzeug steht im Abschnitt „KI-Nutzung“ in Teil 1.
#let ki(werkzeug: none, zweck: none, body) = figure(
  kind: "ki",
  supplement: [KI-Passage],
  caption: [#werkzeug: #zweck],
  block(
    width: 100%,
    inset: (left: 8pt, y: 4pt),
    stroke: (left: 2pt + orange),
    align(left, body),
  ),
)

// ---------------------------------------------------------------------------
// Glossar (Doc03.3)
// ---------------------------------------------------------------------------

// Sortierschlüssel mit Umlauten, damit "Ä" bei "A" eingeordnet wird.
#let _sortierschluessel(s) = lower(s)
  .replace("ä", "a")
  .replace("ö", "o")
  .replace("ü", "u")
  .replace("é", "e")
  .replace("è", "e")
  .replace("à", "a")

/// Rendert das Glossar alphabetisch sortiert.
///
/// `eintraege`: Dictionary `schluessel: (begriff: ..., lang: ..., beschreibung: [...])`.
/// Im Text verweist man mit `@schluessel` auf einen Eintrag.
#let glossar(eintraege) = {
  let sortiert = eintraege.pairs().sorted(key: ((_, e)) => _sortierschluessel(e.begriff))
  for (schluessel, e) in sortiert {
    [#figure(
        kind: "glossar",
        supplement: none,
        numbering: "1",
        outlined: false,
        caption: e.begriff,
        grid(
          columns: (3.5cm, 1fr),
          column-gutter: 1em,
          strong(e.begriff),
          {
            if e.at("lang", default: none) != none {
              emph(e.lang)
              linebreak()
            }
            e.beschreibung
          },
        ),
      ) #label(schluessel)]
  }
}
