#!/usr/bin/env python3
"""Erzeugt Platzhalter-Bilder für alle Einträge mit `vorhanden: false`.

Liest daten/bildquellen.yaml und prompts/ki-visionen.yaml und schreibt für jeden
Eintrag ein PNG nach `platzhalter`. Format (hoch/quer/doppelseite) bestimmt das
Seitenverhältnis. Benötigt: Pillow, PyYAML.

Aufruf (aus dem Repo-Wurzelordner):  python3 scripts/platzhalter.py
"""
import pathlib
import textwrap

import yaml
from PIL import Image, ImageDraw, ImageFont

WURZEL = pathlib.Path(__file__).resolve().parent.parent
GROESSEN = {"hoch": (1150, 1500), "quer": (1500, 1000), "doppelseite": (2300, 1500)}
FARBEN = {"foto": ((30, 58, 47), (95, 127, 69)), "ki": ((40, 34, 70), (107, 91, 168))}
SCHRIFT = WURZEL / "fonts" / "Inter-SemiBold.ttf"
SCHRIFT_TITEL = WURZEL / "fonts" / "FrauncesDisplay-Light.ttf"


def verlauf(groesse, oben, unten):
    b, h = groesse
    spalte = Image.new("RGB", (1, h))
    for y in range(h):
        t = y / (h - 1)
        spalte.putpixel((0, y), tuple(int(o + (u - o) * t) for o, u in zip(oben, unten)))
    return spalte.resize((b, h))


def erzeuge(bild_id, eintrag, art):
    ziel = WURZEL / eintrag["platzhalter"].lstrip("/")
    groesse = GROESSEN.get(eintrag.get("format", "hoch"), GROESSEN["hoch"])
    img = verlauf(groesse, *FARBEN[art])
    d = ImageDraw.Draw(img)
    b, h = groesse
    # dezentes Raster, damit Beschnitt und Mitte erkennbar sind
    for x in range(0, b, 100):
        d.line([(x, 0), (x, h)], fill=(255, 255, 255, 20), width=1)
    if eintrag.get("format") == "doppelseite":
        d.line([(b // 2, 0), (b // 2, h)], fill=(194, 166, 78), width=3)
    klein = ImageFont.truetype(str(SCHRIFT), 34)
    gross = ImageFont.truetype(str(SCHRIFT_TITEL), 64)
    marke = "KI-VISION  ·  PLATZHALTER" if art == "ki" else "FOTO  ·  PLATZHALTER"
    d.text((80, 80), marke, font=klein, fill=(194, 166, 78))
    d.text((80, 130), bild_id, font=klein, fill=(230, 230, 220))
    y = h // 3
    for zeile in textwrap.wrap(eintrag.get("titel", ""), width=34 if b < 2000 else 60)[:6]:
        d.text((80, y), zeile, font=gross, fill=(247, 243, 234))
        y += 82
    ziel.parent.mkdir(parents=True, exist_ok=True)
    img.save(ziel)
    print(f"  {ziel.relative_to(WURZEL)}")


def main():
    quellen = [("foto", WURZEL / "daten" / "bildquellen.yaml"), ("ki", WURZEL / "prompts" / "ki-visionen.yaml")]
    for art, datei in quellen:
        daten = yaml.safe_load(datei.read_text(encoding="utf-8")) or {}
        for bild_id, eintrag in daten.items():
            if not eintrag.get("vorhanden", False):
                erzeuge(bild_id, eintrag, art)


if __name__ == "__main__":
    main()
