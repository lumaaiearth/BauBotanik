# BauBotanik

Hier werden alle Informationen zu dem Buch über Baubotanik für Lukas gespeichert.

Das Buch wird mit [Typst](https://typst.app) gesetzt: Text in einfachen `.typ`-Dateien,
Layout in einer zentralen Vorlage, Ergebnis ist ein druckfertiges PDF.

## Schnellstart

```bash
# einmalig: Typst installieren (https://github.com/typst/typst/releases), z. B.
brew install typst            # macOS
# Platzhalterbilder erzeugen (braucht Python mit Pillow + PyYAML)
python3 scripts/platzhalter.py

./scripts/build.sh            # Entwurf mit Notizen   → build/baubotanik-entwurf.pdf
./scripts/build.sh watch      # baut bei jeder Änderung neu
./scripts/build.sh final      # ohne Notizen/Platzhalter-Hinweise
./scripts/build.sh druck      # final + 3 mm Beschnitt für die Druckerei
```

Gebaut wurde und wird mit **Typst 0.15.1**. Es werden nur die Schriften aus `fonts/`
benutzt (`--ignore-system-fonts`), damit das PDF überall gleich aussieht.

## Aufbau des Buchs

| Teil | Kapitel | Datei | Stand |
|---|---|---|---|
| I Wir | 01 Lukas und Malte | `kapitel/01-lukas-und-malte.typ` | Gerüst |
| II LUMA | 02 LUMA | `kapitel/02-luma.typ` | Gerüst |
| III Der Weidendom | 03 Der Weidendom | `kapitel/03-weidendom.typ` | Gerüst |
| IV Wissen | 04 Was ist Baubotanik? | `kapitel/04-was-ist-baubotanik.typ` | **Beispielkapitel, mit Quellen** |
| | 05 Techniken | `kapitel/05-techniken.typ` | Gerüst |
| | 06 Pionierprojekte | `kapitel/06-pionierprojekte.typ` | Gerüst |
| V Zukunft | 07 Zukunft | `kapitel/07-zukunft.typ` | Gerüst + KI-Bildseiten |
| Anhang | Quellen, Bildnachweis | automatisch | |

Reihenfolge und Teile stehen in `buch.typ`.

## Ordner

```
buch.typ                 Hauptdatei: Titelei, Teile, Kapitel, Anhang
vorlage/config.typ       Format, Ränder, Farben, Schriften  ← hier Druckformat ändern
vorlage/layout.typ       Seitenlayout, Kopf-/Fußzeilen, Typografie
vorlage/bausteine.typ    alle Bausteine für Kapitel (siehe unten)
kapitel/                 ein Kapitel pro Datei
bilder/fotos/            echte Fotos (Originale)
bilder/illustrationen/   Zeichnungen, Diagramme
bilder/ki/               ausgewählte Midjourney-Bilder
bilder/platzhalter/      automatisch erzeugt, bis das echte Bild da ist
daten/bildquellen.yaml   jedes Foto: Datei, Urheber, Lizenz, Quelle
daten/literatur.yaml     Literatur (Hayagriva-Format), zitieren mit @schluessel
prompts/ki-visionen.yaml Midjourney-Prompts mit Status (entwurf → generiert → ausgewaehlt)
fonts/                   Source Serif 4, Fraunces, Inter (alle SIL OFL)
scripts/                 Build, Platzhalter, Bilder laden, Schriften instanziieren
```

## Bausteine

In jedem Kapitel: `#import "/vorlage/bausteine.typ": *`

| Baustein | Wirkung |
|---|---|
| `#show: kapitel.with(nummer: "04", titel: [...], bild: "id", vorspann: [...])` | Kapitelauftakt; mit `bild` als Doppelseite (links Vollbild, rechts Titel) |
| `#teil("IV", [Wissen], motto: [...])` | dunkelgrüne Teilseite |
| `#vollbild("id")` | ganzseitiges Bild bis in den Beschnitt |
| `#doppelseite("id")` | Bild über zwei Seiten, beginnt immer links |
| `#foto("id", breite: "spalte" \| "seite", hoehe: 90mm)` | Bild im Text |
| `#bildtafel(("id1", "id2", "id3"), spalten: 3)` | Bildraster über beide Spalten |
| `#zitat(quelle: [...])[...]` | großes Zitat |
| `#steckbrief([Titel], (([Jahr], [2012]), ...))` | Kenndaten eines Projekts |
| `#begriff([Wort])[Erklärung]` | Begriffserklärung |
| `#einstieg[Erste Wörter][ Rest des Absatzes]` | Kapitälchen-Einstieg |
| `#notiz[...]` | Redaktionsnotiz, nur im Entwurf sichtbar |

Überschriften im Kapitel einfach mit `=` (Abschnitt) und `==` (Unterabschnitt).

## Bilder: so kommt ein Foto ins Buch

1. Datei nach `bilder/fotos/` (Druck: mind. 300 dpi in Endgröße, ganzseitig also ca. 2800 × 3600 px).
2. Eintrag in `daten/bildquellen.yaml` mit `vorhanden: true`, Urheber und Lizenz.
3. Im Kapitel `#foto("id")`, `#vollbild("id")` oder `#doppelseite("id")`.

Der Bildnachweis am Buchende entsteht automatisch. Solange `vorhanden: false`,
wird der Platzhalter gesetzt (im Entwurf gelb markiert).

## Midjourney-Workflow

1. Prompt in `prompts/ki-visionen.yaml` entwerfen (Seitenverhältnis: Einzelseite `--ar 23:30`, Doppelseite `--ar 46:30`).
2. In Midjourney generieren, bestes Bild hochskalieren, nach `bilder/ki/` legen.
3. `vorhanden: true`, `status: ausgewaehlt`.

KI-Bilder bekommen im Buch automatisch die Marke „KI-Vision · Midjourney".

## Annahmen (bitte prüfen)

- **Format 23 × 30 cm Hochformat, Hardcover-Bildband.** Änderbar in `vorlage/config.typ`.
- **Beschnitt 3 mm.** Gängiger Wert, endgültig nach Vorgabe der Druckerei.
- **Farbraum:** Typst gibt RGB aus. Ob die Druckerei RGB annimmt oder PDF/X mit CMYK verlangt, klären, sobald sie feststeht.
- **Autorenzeile** im PDF: vorerst „Malte".
- Die Fotos in Kapitel 04 stammen von Unsplash (Unsplash-Lizenz, frei nutzbar auch im Druck). Turm- und Kubus-Fotos fehlen noch, Rechte bei ludwig.schönle bzw. TUM anfragen.
