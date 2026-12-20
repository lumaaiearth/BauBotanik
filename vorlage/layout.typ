// ─────────────────────────────────────────────────────────────
//  Seitenlayout und Typografie
// ─────────────────────────────────────────────────────────────
#import "config.typ": *

#let b = format.beschnitt

// Leerseiten, die durch `beginne-auf` entstehen, erkennen. Eine Seite ist leer, wenn
//  a) sie zwischen einer Marke "vor" und der folgenden Marke "nach" liegt, oder
//  b) die Marke "vor" ganz oben auf ihr steht (Seite enthält sonst nichts).
#let ist-leerseite(p) = {
  let oben = rand.oben + format.beschnitt + 1mm
  let vor = query(<umbruch-vor>).filter(m => m.location().page() <= p)
  if vor.len() == 0 { return false }
  let letzte = vor.last().location()
  if letzte.page() == p { return letzte.position().y <= oben }
  let nach = query(selector(<umbruch-nach>).after(letzte))
  nach.len() > 0 and nach.first().location().page() > p
}

// Kopfzeile: Kapiteltitel außen, nicht auf Kapitelauftakt-Seiten
#let kopfzeile = context {
  let p = here().page()
  let auftakt = query(<kapitelauftakt>).any(m => m.location().page() == p)
  let vorher = query(selector(<kapitelauftakt>).before(here()))
  if not auftakt and vorher.len() > 0 and not ist-leerseite(p) {
    let k = vorher.last().value
    set text(font: schriften.sans, size: 7pt, tracking: 0.12em, fill: farben.nebel)
    let inhalt = [#k.nummer #h(0.6em) #upper(k.titel)]
    align(if calc.even(p) { left } else { right }, inhalt)
  }
}

// Fußzeile: Seitenzahl außen
#let fusszeile = context {
  let p = here().page()
  let auftakt = query(<kapitelauftakt>).any(m => m.location().page() == p)
  if not auftakt and not ist-leerseite(p) {
    set text(font: schriften.sans, size: 7.5pt, fill: farben.nebel, number-type: "lining")
    align(if calc.even(p) { left } else { right }, str(p))
  }
}

// Ränder für normale Textseiten (Beschnitt wird addiert)
#let textraender = (
  inside: rand.innen + b,
  outside: rand.aussen + b,
  top: rand.oben + b,
  bottom: rand.unten + b,
)

#let buch(titel: "", untertitel: "", autoren: (), body) = {
  set document(title: titel, author: autoren)

  set page(
    width: seite.breite,
    height: seite.hoehe,
    margin: textraender,
    columns: 2,
    header: kopfzeile,
    footer: fusszeile,
    header-ascent: 40%,
    footer-descent: 40%,
  )
  set columns(gutter: spaltenabstand)

  set text(
    font: schriften.text,
    size: 9.6pt,
    lang: "de",
    region: "DE",
    fill: farben.tinte,
    hyphenate: true,
    number-type: "old-style",
  )
  set par(
    justify: true,
    leading: 0.7em,
    spacing: 0.7em,
    first-line-indent: 1.1em,
  )

  // Teil = Ebene 1, Kapitel = Ebene 2 (beide über Bausteine gesetzt),
  // im Kapiteltext beginnt "=" bei Ebene 3 (heading offset).
  set heading(numbering: none)
  show heading.where(level: 1): it => block(text(
    font: schriften.display, size: 54pt, fill: farben.papier, weight: 300, it.body,
  ))
  show heading.where(level: 2): it => block(
    below: 6mm,
    text(font: schriften.display, size: 46pt, fill: farben.wald, weight: 300,
      hyphenate: false, it.body),
  )
  show heading.where(level: 3): it => block(above: 7mm, below: 3.5mm, sticky: true,
    text(font: schriften.display-stark, size: 14pt, fill: farben.wald, weight: 600, it.body))
  show heading.where(level: 4): it => block(above: 5mm, below: 2.5mm, sticky: true,
    text(font: schriften.sans, size: 8pt, weight: 600, tracking: 0.1em, fill: farben.moos, upper(it.body)))

  // Abbildungen
  show figure.caption: it => {
    set text(font: schriften.sans, size: 7pt, fill: farben.rinde)
    set par(justify: false, leading: 0.55em, first-line-indent: 0pt)
    align(left, it.body)
  }
  set figure(gap: 2.5mm)

  // Fußnoten, Zitate, Links
  set footnote.entry(separator: line(length: 20%, stroke: 0.4pt + farben.nebel))
  show footnote.entry: set text(size: 7.5pt)
  show link: set text(fill: farben.moos)

  body
}
