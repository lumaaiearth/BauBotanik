// Lädt Bild-Metadaten und Midjourney-Prompts und liefert den richtigen Dateipfad
// (Original, falls vorhanden – sonst Platzhalter).
#import "config.typ": *

#let bildquellen = yaml(bildquellen-datei)
#let prompts = yaml(prompts-datei)

#let bild-eintrag(id) = {
  if id in bildquellen { (art: "foto", ..bildquellen.at(id)) }
  else if id in prompts { (art: "ki", ..prompts.at(id)) }
  else { panic("Unbekannte Bild-ID: " + id + " – bitte in daten/bildquellen.yaml oder prompts/ki-visionen.yaml eintragen.") }
}

#let bild-pfad(eintrag) = {
  if eintrag.at("vorhanden", default: false) { eintrag.datei } else { eintrag.platzhalter }
}

// Hinterlegt die Bildnutzung unsichtbar im Dokument, damit der Bildnachweis
// am Buchende automatisch entsteht.
#let bild-registrieren(id, eintrag) = [#metadata((id: id, ..eintrag))<bildnutzung>]
