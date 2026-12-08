#!/usr/bin/env bash
# Verknüpft dieses Repository als lokales Paket @preview/limmat-ipa:<version>,
# damit `typst compile`, `typst init` und Tinymist die Vorlage aus dem
# Arbeitsverzeichnis verwenden statt der veröffentlichten Version.
#   scripts/lokal-installieren.sh            # Verknüpfung anlegen
#   scripts/lokal-installieren.sh --entfernen
set -euo pipefail
source "$(dirname "$0")/paket-pfad.sh"

case "$(uname -s)" in
  Darwin) daten="$HOME/Library/Application Support" ;;
  Linux) daten="${XDG_DATA_HOME:-$HOME/.local/share}" ;;
  *) echo "Nicht unterstütztes System: $(uname -s). Unter Windows liegt das Verzeichnis in %APPDATA%\\typst\\packages." >&2; exit 1 ;;
esac
ziel="$daten/typst/packages/preview/$paket_name/$paket_version"

if [[ "${1:-}" == "--entfernen" ]]; then
  if [[ -L "$ziel" ]]; then rm "$ziel"; echo "Entfernt: $ziel"; else echo "Keine Verknüpfung unter $ziel"; fi
  exit 0
fi

if [[ -e "$ziel" && ! -L "$ziel" ]]; then
  echo "$ziel existiert bereits und ist keine Verknüpfung. Abbruch." >&2
  exit 1
fi
mkdir -p "$(dirname "$ziel")"
ln -sfn "$repo_root" "$ziel"
echo "Verknüpft: $ziel -> $repo_root"
