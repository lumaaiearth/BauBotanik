#!/usr/bin/env bash
# Baut das Buch als PDF.
#   ./scripts/build.sh          → build/baubotanik-entwurf.pdf (mit Notizen, ohne Beschnitt)
#   ./scripts/build.sh druck    → build/baubotanik-druck.pdf  (final, 3 mm Beschnitt)
#   ./scripts/build.sh watch    → Entwurf, baut bei jeder Änderung neu
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
FONTS=(--font-path fonts --ignore-system-fonts)
case "${1:-entwurf}" in
  druck) typst compile "${FONTS[@]}" --input druck=ja --input final=ja buch.typ build/baubotanik-druck.pdf ;;
  final) typst compile "${FONTS[@]}" --input final=ja buch.typ build/baubotanik-final.pdf ;;
  watch) typst watch "${FONTS[@]}" buch.typ build/baubotanik-entwurf.pdf ;;
  *)     typst compile "${FONTS[@]}" buch.typ build/baubotanik-entwurf.pdf ;;
esac
echo "Fertig: $(ls -1t build/*.pdf | head -1)"
