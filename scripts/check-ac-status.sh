#!/usr/bin/env bash
# Bloquea `git commit` si hay Acceptance Criteria sin validar en docs/features/.
# Salida con código 2 = bloqueo (el mensaje de stderr llega a Claude).
set -e

[ -d "docs/features" ] || exit 0

PENDING=$(grep -rn -- "- \[ \] \*\*AC-" docs/features/ || true)
if [ -n "$PENDING" ]; then
  {
    echo "Bloqueado: hay Acceptance Criteria sin validar en docs/features/:"
    echo "$PENDING"
    echo "Ejecuta /ac-suite:spec-validator antes de hacer commit."
  } >&2
  exit 2
fi
exit 0
