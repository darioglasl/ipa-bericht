#!/usr/bin/env bash
# Erzeugt das Beispiel-PDF und die Vorschaubilder für das README aus der
# Vorlage in bericht/. Vom Repository-Root aus ausführen:
#   beispiel/erzeugen.sh
set -euo pipefail
cd "$(dirname "$0")/.."

typst compile bericht/main.typ beispiel/ipa-bericht-beispiel.pdf

# Seiten für die Vorschau im README. Bei Änderungen an der Vorlage prüfen,
# ob die Seitennummern noch passen.
seiten=(
  "01:titelblatt"
  "02:inhaltsverzeichnis"
  "06:projektaufbauorganisation"
  "07:ki-nutzung"
  "08:zeitplan"
  "10:arbeitsjournal"
  "20:bewertungsmatrix"
  "21:realisieren"
)
rm -f beispiel/vorschau-*.png
for eintrag in "${seiten[@]}"; do
  seite=${eintrag%%:*}
  name=${eintrag#*:}
  typst compile bericht/main.typ "beispiel/vorschau-$name.png" --pages "$((10#$seite))" --ppi 90
done
echo "Erzeugt: beispiel/ipa-bericht-beispiel.pdf und $(ls beispiel/vorschau-*.png | wc -l | tr -d ' ') Vorschaubilder"
