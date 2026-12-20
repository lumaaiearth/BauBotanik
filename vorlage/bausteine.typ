// ─────────────────────────────────────────────────────────────
//  Bausteine: alles, was in Kapiteln benutzt wird
//  Import in jedem Kapitel:  #import "/vorlage/bausteine.typ": *
// ─────────────────────────────────────────────────────────────
#import "config.typ": *
#import "daten.typ": *
#import "layout.typ": textraender

#let b = format.beschnitt
#let sicher = 14mm // Abstand von Text zur Schnittkante auf Vollbildseiten

// ── Hilfsfunktionen ──────────────────────────────────────────

#let ki-marke = box(
  fill: farben.ki, inset: (x: 2mm, y: 1.2mm), radius: 1mm,
  text(font: schriften.sans, size: 6.5pt, weight: 600, tracking: 0.12em, fill: white)[KI-VISION · MIDJOURNEY],
)

#let platzhalter-marke(eintrag) = if not final and not eintrag.at("vorhanden", default: false) {
  box(fill: farben.weide, inset: (x: 2mm, y: 1.2mm), radius: 1mm,
    text(font: schriften.sans, size: 6.5pt, weight: 600, tracking: 0.1em, fill: farben.tinte)[PLATZHALTER])
}

// Bildunterschrift auf dunklem Bild (unten links im sicheren Bereich)
#let bild-overlay(eintrag, beschriftung, links: true) = {
  // Verlauf für Lesbarkeit
  place(bottom, block(width: 100%, height: 70mm,
    fill: gradient.linear(black.transparentize(100%), black.transparentize(45%), angle: 90deg)))
  place(bottom + if links { left } else { right },
    dx: if links { b + sicher } else { -(b + sicher) },
    dy: -(b + sicher),
    block(width: 95mm, {
      set text(font: schriften.sans, size: 7.5pt, fill: white)
      set par(justify: false, leading: 0.55em, first-line-indent: 0pt)
      if eintrag.art == "ki" { ki-marke; h(1.5mm) }
      platzhalter-marke(eintrag)
      v(1.5mm, weak: true)
      if beschriftung != none { beschriftung } else { eintrag.titel }
    }))
}

#let beschriftung-wahl(eintrag, beschriftung) = if beschriftung == auto { eintrag.titel } else { beschriftung }

/// Leere Seite ohne Kopf- und Fußzeile (Vakat).
#let vakat() = page(columns: 1, header: none, footer: none, [])

/// Sorgt dafür, dass das Folgende auf einer geraden (links) oder ungeraden
/// (rechts) Seite beginnt. Eingefügte Leerseiten bleiben ohne Kopf- und
/// Fußzeile (siehe `ist-leerseite` in layout.typ).
#let beginne-auf(seite) = {
  [#metadata(none)<umbruch-vor>]
  pagebreak(to: if seite == "links" { "even" } else { "odd" }, weak: true)
  [#metadata(none)<umbruch-nach>]
}

// ── Bildseiten ───────────────────────────────────────────────

/// Ganzseitiges Bild bis in den Beschnitt.
/// - id: Schlüssel aus daten/bildquellen.yaml oder prompts/ki-visionen.yaml
/// - beschriftung: auto (Titel aus den Daten), none (keine) oder eigener Inhalt
#let vollbild(id, beschriftung: auto, links: true, position: center + horizon) = {
  let e = bild-eintrag(id)
  page(margin: 0pt, columns: 1, header: none, footer: none, {
    bild-registrieren(id, e)
    place(image(bild-pfad(e), width: 100%, height: 100%, fit: "cover"))
    let t = beschriftung-wahl(e, beschriftung)
    if t != none or e.art == "ki" { bild-overlay(e, t, links: links) }
  })
}

/// Bild über eine Doppelseite (beginnt immer auf einer linken, geraden Seite).
#let doppelseite(id, beschriftung: auto) = {
  let e = bild-eintrag(id)
  let breite-gesamt = 2 * seite.breite - 2 * b
  beginne-auf("links")
  for (i, versatz) in ((0, 0pt), (1, -(seite.breite - 2 * b))) {
    page(margin: 0pt, columns: 1, header: none, footer: none, {
      if i == 0 { bild-registrieren(id, e) }
      box(width: 100%, height: 100%, clip: true,
        place(dx: versatz, image(bild-pfad(e), width: breite-gesamt, height: seite.hoehe, fit: "cover")))
      let t = beschriftung-wahl(e, beschriftung)
      if i == 1 and (t != none or e.art == "ki") { bild-overlay(e, t, links: false) }
    })
  }
}

/// Bild im Text: in einer Spalte (breite: "spalte") oder über beide Spalten (breite: "seite").
#let foto(id, beschriftung: auto, breite: "spalte", hoehe: auto, platzierung: auto) = {
  let e = bild-eintrag(id)
  let t = beschriftung-wahl(e, beschriftung)
  let quelle = if e.art == "ki" { [KI-Vision (Midjourney)] } else { e.at("urheber", default: none) }
  let fig = figure(
    {
      bild-registrieren(id, e)
      box(image(bild-pfad(e), width: 100%, height: hoehe, fit: "cover"))
      if not final and not e.at("vorhanden", default: false) {
        place(top + left, dx: 2mm, dy: 2mm, platzhalter-marke(e))
      }
      if e.art == "ki" { place(top + right, dx: -2mm, dy: 2mm, ki-marke) }
    },
    caption: if t != none { t },
    supplement: none,
    numbering: none,
  )
  if breite == "seite" {
    place(platzierung, scope: "parent", float: true, clearance: 8mm, fig)
  } else {
    block(above: 5mm, below: 5mm, fig)
  }
}

/// Raster aus mehreren Bildern über beide Spalten.
#let bildtafel(ids, spalten: 2, hoehe: 60mm, beschriftung: none, platzierung: auto) = {
  let zellen = ids.map(id => {
    let e = bild-eintrag(id)
    bild-registrieren(id, e)
    box(width: 100%, image(bild-pfad(e), width: 100%, height: hoehe, fit: "cover"))
  })
  place(platzierung, scope: "parent", float: true, clearance: 8mm,
    figure(grid(columns: (1fr,) * spalten, gutter: 3mm, ..zellen),
      caption: beschriftung, supplement: none, numbering: none))
}

// ── Struktur ─────────────────────────────────────────────────

/// Teilseite (dunkelgrün, rechte Seite). Danach beginnt das nächste Kapitel links.
#let teil(nummer, titel, motto: none) = {
  beginne-auf("rechts")
  page(columns: 1, fill: farben.wald, header: none, footer: none, margin: textraender, {
    set align(left + bottom)
    text(font: schriften.sans, size: 8pt, weight: 600, tracking: 0.3em, fill: farben.weide)[TEIL #nummer]
    v(4mm)
    heading(level: 1, titel)
    if motto != none {
      v(8mm)
      block(width: 110mm, text(font: schriften.display, style: "italic", size: 14pt, fill: farben.papier.transparentize(20%), motto))
    }
    v(25mm)
  })
}

/// Kapitel. Verwendung am Anfang jeder Kapiteldatei:
///   #show: kapitel.with(nummer: "04", titel: [...], bild: "id", vorspann: [...])
/// Mit `bild` entsteht eine Auftakt-Doppelseite (links Vollbild, rechts Titel).
#let kapitel(nummer: none, titel: [], untertitel: none, bild: none, vorspann: none, body) = {
  if bild != none {
    beginne-auf("links")
    vollbild(bild, beschriftung: none)
  } else {
    beginne-auf("rechts")
  }
  place(top, scope: "parent", float: true, clearance: 10mm, {
    let titel-text = if type(titel) == str { titel } else { titel }
    [#metadata((nummer: nummer, titel: titel-text))<kapitelauftakt>]
    v(18mm)
    if nummer != none {
      block(below: 4mm, text(font: schriften.display, size: 96pt, weight: 300, fill: farben.weide,
        top-edge: "cap-height", bottom-edge: "baseline", nummer))
    }
    heading(level: 2, supplement: if nummer != none { [#nummer] } else { none }, titel)
    if untertitel != none {
      text(font: schriften.display, style: "italic", size: 16pt, fill: farben.moos, untertitel)
      v(6mm)
    }
    if vorspann != none {
      line(length: 30mm, stroke: 1.2pt + farben.weide)
      v(3mm)
      block(width: 82%, {
        set text(size: 13pt, fill: farben.rinde)
        set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
        vorspann
      })
    }
  })
  set heading(offset: 2)
  body
}

// ── Textbausteine ────────────────────────────────────────────

/// Großes Zitat über beide Spalten.
#let zitat(body, quelle: none, platzierung: auto) = place(platzierung, scope: "parent", float: true, clearance: 9mm,
  block(width: 100%, inset: (x: 12mm, y: 4mm), {
    set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    set text(font: schriften.display, style: "italic", size: 22pt, fill: farben.wald)
    text(fill: farben.weide)[„]
    body
    text(fill: farben.weide)[“]
    if quelle != none {
      v(3mm)
      align(right, text(font: schriften.sans, size: 7.5pt, tracking: 0.1em, fill: farben.nebel, upper(quelle)))
    }
  }))

/// Steckbrief für Projekte: Titel + Tabelle mit Kenndaten.
#let steckbrief(titel, daten, quellen: none) = block(
  width: 100%, fill: farben.papier, inset: 4mm, radius: 0.8mm, above: 5mm, below: 5mm, breakable: false, {
    set par(first-line-indent: 0pt, justify: false)
    text(font: schriften.sans, size: 6.5pt, weight: 600, tracking: 0.2em, fill: farben.moos)[STECKBRIEF]
    v(1mm)
    text(font: schriften.display-stark, size: 12pt, fill: farben.wald, titel)
    v(2mm)
    set text(font: schriften.sans, size: 7.5pt, number-type: "lining")
    grid(columns: (28mm, 1fr), row-gutter: 2mm, column-gutter: 3mm,
      ..daten.map(((k, v)) => (text(fill: farben.nebel, k), v)).flatten())
    if quellen != none { v(2mm); text(size: 6.5pt, fill: farben.nebel)[Quelle: #quellen] }
  })

/// Hervorgehobener Merkkasten (z. B. Begriffserklärung).
#let begriff(wort, body) = block(width: 100%, inset: (left: 4mm, y: 1mm), above: 5mm, below: 5mm,
  stroke: (left: 1.5pt + farben.weide), {
    set par(first-line-indent: 0pt)
    text(font: schriften.display-stark, size: 11pt, fill: farben.wald, wort)
    linebreak()
    text(size: 9pt, body)
  })

/// Redaktionsnotiz – erscheint nur im Entwurf, nicht mit --input final=ja.
#let notiz(body) = if not final {
  block(width: 100%, inset: 3mm, above: 4mm, below: 4mm, radius: 0.8mm,
    stroke: (paint: farben.weide, thickness: 0.8pt, dash: "dashed"), fill: farben.weide.transparentize(88%), {
      set par(first-line-indent: 0pt, justify: false)
      set text(font: schriften.sans, size: 7.5pt, fill: farben.rinde)
      [*Notiz:* ]
      body
    })
}

/// Einstieg in ein Kapitel: die ersten Wörter in gesperrten Kapitälchen.
///   #einstieg[Baubotanik verbindet][ die Wörter …]
#let einstieg(anfang, rest) = {
  set par(first-line-indent: 0pt)
  text(fill: farben.wald, tracking: 0.06em, smallcaps(all: true, anfang))
  rest
}

// ── Anhang ───────────────────────────────────────────────────

/// Automatischer Bildnachweis aus allen im Buch verwendeten Bildern.
#let bildnachweis() = context {
  let nutzungen = query(<bildnutzung>)
  let nach-id = (:)
  for n in nutzungen {
    let id = n.value.id
    let p = str(n.location().page())
    if id in nach-id {
      if p not in nach-id.at(id).seiten { nach-id.at(id).seiten.push(p) }
    } else {
      nach-id.insert(id, (eintrag: n.value, seiten: (p,)))
    }
  }
  set par(first-line-indent: 0pt, justify: false, spacing: 2.5mm)
  set text(font: schriften.sans, size: 7pt, number-type: "lining")
  for (id, d) in nach-id {
    let e = d.eintrag
    block(breakable: false, {
      text(weight: 600)[S. #d.seiten.join(", ")] + h(2mm)
      e.titel
      linebreak()
      text(fill: farben.nebel, if e.art == "ki" {
        [KI-generiert mit Midjourney (Prompt-ID: #raw(id)), Gestaltung: LUMA]
      } else {
        [Foto: #e.at("urheber", default: "unbekannt") · #e.at("lizenz", default: "Lizenz ungeklärt")]
        if "quelle" in e { [ · #link(e.quelle)] }
      })
      if not e.at("vorhanden", default: false) and not final {
        text(fill: farben.weide)[ · noch Platzhalter]
      }
    })
  }
}
