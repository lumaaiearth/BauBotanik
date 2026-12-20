#!/usr/bin/env python3
"""Erzeugt die statischen Schriftschnitte in /fonts aus den variablen Google-Fonts.

Typst nutzt bei variablen Schriften nur die Standard-Instanz, deshalb werden die
benötigten Schnitte hier fest instanziiert (erlaubt laut SIL Open Font License,
keine Reserved Font Names). Nur nötig, wenn Schnitte ergänzt werden sollen.

Benötigt: fonttools  (pip install fonttools)
Quellen:  https://github.com/google/fonts/tree/main/ofl/sourceserif4
          https://github.com/google/fonts/tree/main/ofl/fraunces
Aufruf:   python3 scripts/fonts-instanzieren.py <ordner-mit-variablen-ttf>
"""
import pathlib
import sys

from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

QUELLEN = {
    "ss": "SourceSerif4[opsz,wght].ttf",
    "ssi": "SourceSerif4-Italic[opsz,wght].ttf",
    "fr": "Fraunces[SOFT,WONK,opsz,wght].ttf",
    "fri": "Fraunces-Italic[SOFT,WONK,opsz,wght].ttf",
}
SCHNITTE = [
    ("ss", dict(opsz=12, wght=400), "SourceSerif4Text-Regular.ttf"),
    ("ss", dict(opsz=12, wght=600), "SourceSerif4Text-Semibold.ttf"),
    ("ss", dict(opsz=12, wght=700), "SourceSerif4Text-Bold.ttf"),
    ("ssi", dict(opsz=12, wght=400), "SourceSerif4Text-Italic.ttf"),
    ("ssi", dict(opsz=12, wght=600), "SourceSerif4Text-SemiboldItalic.ttf"),
    ("fr", dict(opsz=144, wght=300, SOFT=50, WONK=0), "FrauncesDisplay-Light.ttf"),
    ("fr", dict(opsz=144, wght=600, SOFT=50, WONK=0), "FrauncesDisplay-Semibold.ttf"),
    ("fri", dict(opsz=144, wght=300, SOFT=50, WONK=0), "FrauncesDisplay-LightItalic.ttf"),
]


def main(quelle: pathlib.Path):
    ziel = pathlib.Path(__file__).resolve().parent.parent / "fonts"
    for schluessel, achsen, name in SCHNITTE:
        font = TTFont(quelle / QUELLEN[schluessel])
        instantiateVariableFont(font, achsen, updateFontNames=True).save(ziel / name)
        print("  fonts/" + name)


if __name__ == "__main__":
    main(pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "."))
