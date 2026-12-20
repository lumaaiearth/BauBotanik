// ─────────────────────────────────────────────────────────────
//  Zentrale Einstellungen für das Baubotanik-Buch
//  Alles, was sich mit Druckerei oder Format ändert, steht hier.
// ─────────────────────────────────────────────────────────────

// Build-Schalter (per Kommandozeile, siehe README):
//   --input druck=ja   → Seiten mit 3 mm Beschnitt für die Druckerei
//   --input final=ja   → Redaktionsnotizen und Platzhalter-Hinweise ausblenden
#let druck = sys.inputs.at("druck", default: "nein") == "ja"
#let final = sys.inputs.at("final", default: "nein") == "ja"

// ANNAHME: Endformat 23 × 30 cm Hochformat (großer Bildband, Hardcover).
// Bei Wahl der Druckerei hier anpassen. Beschnitt nach Druckerei-Vorgabe.
#let format = (
  breite: 230mm,
  hoehe: 300mm,
  beschnitt: if druck { 3mm } else { 0mm },
)

// Tatsächliche PDF-Seitengröße (Endformat + Beschnitt rundum)
#let seite = (
  breite: format.breite + 2 * format.beschnitt,
  hoehe: format.hoehe + 2 * format.beschnitt,
)

// Satzspiegel (gemessen ab Endformat, Beschnitt wird automatisch addiert)
#let rand = (innen: 24mm, aussen: 22mm, oben: 28mm, unten: 30mm)
#let spaltenabstand = 9mm

// Farbwelt: Wald, Rinde, Weide, Papier
#let farben = (
  wald: rgb("#1E3A2F"),      // tiefes Waldgrün – Teilseiten, Titel
  moos: rgb("#5F7F45"),      // Akzent, Linien
  weide: rgb("#C2A64E"),     // Weidengold – Hervorhebungen
  rinde: rgb("#4E3D2D"),     // Rinde – Bildunterschriften
  papier: rgb("#F7F3EA"),    // warmes Papierweiß – Kästen
  tinte: rgb("#1B1B19"),     // Fließtext
  nebel: rgb("#8A8A80"),     // Sekundärtext
  ki: rgb("#6B5BA8"),        // Markierung für KI-Bilder
)

// Schriften (liegen in /fonts, OFL-lizenziert)
#let schriften = (
  text: "Source Serif 4 12pt",
  display: "Fraunces 144pt Soft Light NonWonky",
  display-stark: "Fraunces 144pt Soft SemiBold NonWonky",
  sans: "Inter",
)

// Pfade zu den Datendateien (absolut = relativ zum Repo-Wurzelordner)
#let bildquellen-datei = "/daten/bildquellen.yaml"
#let prompts-datei = "/prompts/ki-visionen.yaml"
