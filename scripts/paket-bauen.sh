#!/usr/bin/env bash
# Kopiert die Dateien des Pakets in einen Klon von github.com/typst/packages,
# als Grundlage für den Pull Request auf Typst Universe.
#   scripts/paket-bauen.sh ~/src/typst-packages
# Ergebnis: <klon>/packages/preview/limmat-ipa/<version>/
#
# Ins Paket kommen nur die Dateien, die Typst Universe braucht. docs/ (Dokumente
# Dritter), beispiel/, scripts/ und .claude/ bleiben im Repository.
set -euo pipefail
source "$(dirname "$0")/paket-pfad.sh"

klon="${1:?Pfad zum Klon von typst/packages angeben}"
[[ -d "$klon/packages/preview" ]] || { echo "$klon ist kein Klon von typst/packages." >&2; exit 1; }
ziel="$klon/packages/preview/$paket_name/$paket_version"
if [[ -e "$ziel" ]]; then
  echo "$ziel existiert bereits. Veröffentlichte Versionen werden nicht überschrieben." >&2
  exit 1
fi

mkdir -p "$ziel"
cd "$repo_root"
cp typst.toml README.md LICENSE LICENSE-MIT-0 thumbnail.png "$ziel/"
rsync -a --exclude '.DS_Store' --exclude '*.pdf' src bericht "$ziel/"
echo "Paket erstellt: $ziel"
