# Gemeinsame Hilfen für die Skripte in scripts/ und beispiel/. Wird mit
# `source` eingebunden, nicht direkt ausgeführt.

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
paket_name="$(sed -n 's/^name = "\(.*\)"$/\1/p' "$repo_root/typst.toml" | head -1)"
paket_version="$(sed -n 's/^version = "\(.*\)"$/\1/p' "$repo_root/typst.toml" | head -1)"

# Legt ein temporäres Paketverzeichnis an, in dem @preview/<name>:<version>
# auf dieses Repository zeigt, und gibt seinen Pfad aus. Damit kompiliert die
# Vorlage auch ohne lokale Installation und ohne Netzwerk:
#   typst compile --package-path "$(temporaerer_paket_pfad)" bericht/main.typ
temporaerer_paket_pfad() {
  local pfad
  pfad="$(mktemp -d)"
  mkdir -p "$pfad/preview/$paket_name"
  ln -s "$repo_root" "$pfad/preview/$paket_name/$paket_version"
  echo "$pfad"
}
