#!/usr/bin/env bash
# Setzt eine neue Paketversion in typst.toml, in allen Imports der Vorlage und
# im README.
#   scripts/version-setzen.sh 0.2.0
set -euo pipefail
source "$(dirname "$0")/paket-pfad.sh"

neu="${1:?Neue Version angeben, z. B. 0.2.0}"
[[ "$neu" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Version muss die Form MAJOR.MINOR.PATCH haben." >&2; exit 1; }

cd "$repo_root"
sed -i.bak "s/^version = \"$paket_version\"$/version = \"$neu\"/" typst.toml && rm typst.toml.bak
grep -rl "@preview/$paket_name:$paket_version" bericht README.md | while read -r datei; do
  sed -i.bak "s|@preview/$paket_name:$paket_version|@preview/$paket_name:$neu|g" "$datei" && rm "$datei.bak"
done
echo "Version $paket_version -> $neu"
grep -rn "$paket_version" typst.toml bericht README.md || true
