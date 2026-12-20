// ─────────────────────────────────────────────────────────────
//  BAUBOTANIK – Ein Buch für Lukas
//  Hauptdatei. Bauen:  ./scripts/build.sh   (siehe README)
// ─────────────────────────────────────────────────────────────
#import "/vorlage/config.typ": *
#import "/vorlage/layout.typ": buch, textraender
#import "/vorlage/bausteine.typ": *

#show: buch.with(
  titel: "Baubotanik",
  untertitel: "Wenn Bäume zu Bauwerken werden",
  autoren: ("Malte",), // ANNAHME: Autorenzeile klären
)

// ── Titelei ──────────────────────────────────────────────────

// Schmutztitel
#page(columns: 1, header: none, footer: none, margin: textraender,
  align(center + horizon, text(font: schriften.display, size: 28pt, weight: 300, fill: farben.wald)[Baubotanik]))

// Widmung (Rückseite des Schmutztitels bleibt leer, Widmung rechts)
#vakat()
#page(columns: 1, header: none, footer: none, margin: textraender,
  align(center + horizon, text(font: schriften.display, style: "italic", size: 18pt, weight: 300, fill: farben.rinde)[Für Lukas.]))

// Haupttitel
#page(columns: 1, header: none, footer: none, fill: farben.wald, margin: textraender, {
  set align(left + bottom)
  text(font: schriften.sans, size: 8pt, weight: 600, tracking: 0.3em, fill: farben.weide)[LUMA]
  v(4mm)
  text(font: schriften.display, size: 92pt, weight: 300, fill: farben.papier)[Bau\ botanik]
  v(6mm)
  text(font: schriften.display, style: "italic", size: 20pt, fill: farben.papier.transparentize(15%))[Wenn Bäume zu Bauwerken werden]
  v(30mm)
})

// Inhaltsverzeichnis
#page(columns: 1, header: none, footer: none, margin: textraender, {
  v(20mm)
  text(font: schriften.display, size: 40pt, weight: 300, fill: farben.wald)[Inhalt]
  v(12mm)
  show outline.entry.where(level: 1): it => block(above: 9mm, below: 3mm,
    text(font: schriften.sans, size: 8pt, weight: 600, tracking: 0.2em, fill: farben.moos, upper(it.element.body)))
  show outline.entry.where(level: 2): it => block(above: 2.5mm, below: 2.5mm, link(it.element.location(), {
    set text(font: schriften.display, size: 15pt, fill: farben.wald)
    box(width: 14mm, text(fill: farben.weide, it.element.supplement))
    it.element.body
    box(width: 1fr, repeat(text(fill: farben.nebel)[#h(2pt).#h(2pt)]))
    text(font: schriften.sans, size: 9pt, fill: farben.nebel, number-type: "lining", str(it.element.location().page()))
  }))
  outline(title: none, depth: 2)
})

// ── Teile und Kapitel ────────────────────────────────────────

#teil("I", [Wir], motto: [Zwei Freunde, ein gemeinsamer Boden.])
#include "kapitel/01-lukas-und-malte.typ"

#teil("II", [LUMA], motto: [Urbane Wiederbewaldung und lebendige Böden.])
#include "kapitel/02-luma.typ"

#teil("III", [Der Weidendom], motto: [Ein Bauwerk, das wächst.])
#include "kapitel/03-weidendom.typ"

#teil("IV", [Wissen], motto: [Was wir über das Bauen mit Bäumen wissen.])
#include "kapitel/04-was-ist-baubotanik.typ"
#include "kapitel/05-techniken.typ"
#include "kapitel/06-pionierprojekte.typ"

#teil("V", [Zukunft], motto: [Wie wir mit vielen Arten zusammen wohnen könnten.])
#include "kapitel/07-zukunft.typ"

// ── Anhang ───────────────────────────────────────────────────

#beginne-auf("rechts")
#metadata((nummer: none, titel: "Anhang"))<kapitelauftakt>
#[
  #place(top, scope: "parent", float: true, clearance: 10mm,
    text(font: schriften.display, size: 32pt, weight: 300, fill: farben.wald)[Quellen])
  #set text(size: 8pt)
  #bibliography("/daten/literatur.yaml", title: none, style: "chicago-author-date")
]

#pagebreak()
#[
  #place(top, scope: "parent", float: true, clearance: 10mm,
    text(font: schriften.display, size: 32pt, weight: 300, fill: farben.wald)[Bildnachweis])
  #set text(size: 8pt)
  #bildnachweis()
]
