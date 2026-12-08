#!/usr/bin/env bash
# Erzeugt das Beispiel-PDF, die Vorschaubilder für das README und das
# Thumbnail für Typst Universe aus der Vorlage in bericht/. Die Vorlage wird
# dabei gegen das Paket in diesem Repository kompiliert, nicht gegen die
# veröffentlichte Version.
#   beispiel/erzeugen.sh
set -euo pipefail
source "$(dirname "$0")/../scripts/paket-pfad.sh"
cd "$repo_root"

pakete="$(temporaerer_paket_pfad)"
trap 'rm -rf "$pakete"' EXIT
kompilieren() { typst compile --package-path "$pakete" "$@"; }

kompilieren bericht/main.typ beispiel/ipa-bericht-beispiel.pdf

# Thumbnail für Typst Universe: Titelseite, lange Kante mindestens 1080 px,
# höchstens 3 MiB.
kompilieren bericht/main.typ thumbnail.png --pages 1 --ppi 150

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
  kompilieren bericht/main.typ "beispiel/vorschau-$name.png" --pages "$((10#$seite))" --ppi 90
done
echo "Erzeugt: beispiel/ipa-bericht-beispiel.pdf, thumbnail.png und $(ls beispiel/vorschau-*.png | wc -l | tr -d ' ') Vorschaubilder"
