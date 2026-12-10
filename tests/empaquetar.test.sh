#!/usr/bin/env bash
# Prueba de empaquetar.ps1: el .skill debe usar '/' en todas sus entradas
# (formato ZIP estándar), contener la carpeta director-proyecto/ con su
# SKILL.md y dejar fuera los casos de prueba (evals/).
# Necesita pwsh; si no está instalado, la prueba se omite sin fallar.
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_PKG="$ROOT/dist/director-proyecto.skill"
fallos=0

check() {
  local nombre="$1" ok="$2"
  if [ "$ok" -eq 0 ]; then
    echo "OK: $nombre"
  else
    echo "FALLO: $nombre"
    fallos=$((fallos + 1))
  fi
}

if ! command -v pwsh >/dev/null 2>&1; then
  echo "OMITIDA: pwsh no está instalado"
  exit 0
fi

rc=0; pwsh -NoProfile -File "$ROOT/empaquetar.ps1" >/dev/null || rc=1
check "empaquetar.ps1 termina sin error" "$rc"

rc=0; [ -f "$SKILL_PKG" ] || rc=1
check "existe dist/director-proyecto.skill" "$rc"

entradas=$(python3 -c 'import sys, zipfile; print("\n".join(zipfile.ZipFile(sys.argv[1]).namelist()))' "$SKILL_PKG" 2>/dev/null)

rc=0; printf '%s\n' "$entradas" | grep -q '\\' && rc=1
check "ninguna entrada usa '\\' como separador" "$rc"

rc=0; printf '%s\n' "$entradas" | grep -vq '^director-proyecto/' && rc=1
check "todas las entradas están bajo director-proyecto/" "$rc"

rc=0; printf '%s\n' "$entradas" | grep -qx 'director-proyecto/SKILL.md' || rc=1
check "incluye director-proyecto/SKILL.md" "$rc"

rc=0; printf '%s\n' "$entradas" | grep -q '/evals/' && rc=1
check "excluye evals/" "$rc"

if [ "$fallos" -eq 0 ]; then
  echo "empaquetar.test.sh: todo OK"
else
  echo "empaquetar.test.sh: $fallos fallo(s)"
  exit 1
fi
