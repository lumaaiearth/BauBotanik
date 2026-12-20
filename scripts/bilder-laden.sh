#!/usr/bin/env bash
# Lädt die bereits ausgewählten Unsplash-Fotos in Druckauflösung nach bilder/fotos/.
# Danach in daten/bildquellen.yaml beim jeweiligen Eintrag `vorhanden: true` setzen.
# (Unsplash-Lizenz: kostenlose Nutzung, auch im Druck; Nennung erfolgt im Bildnachweis.)
set -euo pipefail
cd "$(dirname "$0")/.."
laden() { curl -fsSL -o "bilder/fotos/$1" "https://images.unsplash.com/$2?fm=jpg&q=90&w=$3" && echo "  bilder/fotos/$1"; }
laden wurzelbruecke-meghalaya-panorama.jpg photo-1779042786612-8bc02f796e3e 6000
laden wurzelbruecke-doppeldecker.jpg       photo-1698429357860-1322a462bead 3648
laden weidenblaetter.jpg                   photo-1559887503-e742baddae17   3840
