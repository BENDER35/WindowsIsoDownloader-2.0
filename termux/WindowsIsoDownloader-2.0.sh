#!/data/data/com.termux/files/usr/bin/bash
# Versión Termux de WindowsIsoDownloader-2.0. No requiere root.
set -euo pipefail
echo "WindowsIsoDownloader-2.0 — versión Termux"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ -f "$ROOT/README.md" ]; then head -20 "$ROOT/README.md"; fi
if [ $# -gt 0 ]; then
  echo "Ejecutando: $*"
  "$@"
else
  echo "Uso: ./WindowsIsoDownloader-2.0.sh <comando> [args...]"
  echo "Ejemplo: ./WindowsIsoDownloader-2.0.sh bash $ROOT/scripts/build.sh"
fi
