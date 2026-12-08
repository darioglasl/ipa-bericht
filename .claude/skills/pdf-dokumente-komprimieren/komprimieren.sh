#!/usr/bin/env bash
# Komprimiert PDF-Informationsdokumente in docs/ nach dem einheitlichen
# Standard des Repositorys und ersetzt sie an Ort und Stelle.
#
# Standard (Ghostscript pdfwrite):
#   - /ebook-Profil, doppelte Bilder werden zusammengefasst
#   - Farb- und Graustufenbilder auf 100 dpi (jedes Bild über 100 dpi wird
#     heruntergerechnet, DownsampleThreshold=1.0)
#   - Schwarzweiss-Bilder bleiben bei 300 dpi
#   - Ausgabe in Graustufen
#   Text und Vektorgrafiken bleiben unverändert und durchsuchbar.
#
# Verwendung: komprimieren.sh <datei.pdf> [weitere.pdf ...]
# Die Originale werden in ein temporäres Verzeichnis gesichert, dessen Pfad
# am Ende ausgegeben wird.

set -euo pipefail

if [ "$#" -eq 0 ]; then
  echo "Verwendung: $0 <datei.pdf> [weitere.pdf ...]" >&2
  exit 2
fi
command -v gs >/dev/null || { echo "Ghostscript fehlt: brew install ghostscript" >&2; exit 1; }

backup=$(mktemp -d "${TMPDIR:-/tmp}/pdf-original.XXXXXX")
fehler=0

seiten() {
  gs -q -dNODISPLAY -dNOSAFER -c "($1) (r) file runpdfbegin pdfpagecount = quit" 2>/dev/null
}
textzeichen() {
  gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=txtwrite -dFirstPage=1 -dLastPage=5 \
    -sOutputFile=- "$1" 2>/dev/null | tr -d '[:space:]' | wc -c | tr -d ' '
}
groesse() { stat -f%z "$1" 2>/dev/null || stat -c%s "$1"; }

for datei in "$@"; do
  name=$(basename "$datei")
  if [ ! -f "$datei" ]; then echo "FEHLER  $datei: nicht gefunden" >&2; fehler=1; continue; fi
  cp "$datei" "$backup/$name"
  aus="$backup/komprimiert-$name"

  gs -q -dNOPAUSE -dBATCH -dSAFER -sDEVICE=pdfwrite \
    -dPDFSETTINGS=/ebook -dDetectDuplicateImages=true \
    -dColorImageResolution=100 -dGrayImageResolution=100 -dMonoImageResolution=300 \
    -dColorImageDownsampleThreshold=1.0 -dGrayImageDownsampleThreshold=1.0 \
    -sColorConversionStrategy=Gray -dProcessColorModel=/DeviceGray \
    -sOutputFile="$aus" "$datei" >/dev/null 2>&1

  s_alt=$(seiten "$datei"); s_neu=$(seiten "$aus")
  t_alt=$(textzeichen "$datei"); t_neu=$(textzeichen "$aus")
  g_alt=$(groesse "$datei"); g_neu=$(groesse "$aus")

  if [ "$s_alt" != "$s_neu" ]; then
    echo "FEHLER  $name: Seitenzahl $s_alt -> $s_neu, Original bleibt" >&2; fehler=1; continue
  fi
  if [ "$t_alt" -gt 0 ] && [ "$t_neu" -lt $((t_alt * 9 / 10)) ]; then
    echo "FEHLER  $name: Text nicht mehr vollständig durchsuchbar ($t_alt -> $t_neu Zeichen), Original bleibt" >&2; fehler=1; continue
  fi
  if [ "$g_neu" -ge "$g_alt" ]; then
    echo "BEHALTEN $name: komprimiert nicht kleiner ($g_alt -> $g_neu Bytes), Original bleibt"; continue
  fi
  cp "$aus" "$datei"
  echo "OK      $name: $g_alt -> $g_neu Bytes, $s_neu Seiten, Text durchsuchbar"
done

echo "Originale gesichert in: $backup"
exit $fehler
