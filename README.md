# ac-suite

Plugin de Claude Code para construir y validar Acceptance Criteria por feature.

- `spec-builder`: crea/actualiza `docs/features/<feature>.md` (Gherkin, IDs `AC-XX`).
- `spec-validator` (`/ac-suite:spec-validator [feature]`): audita código y tests y marca `[x]` solo lo verificado.
- Hook `PreToolUse` sobre `git commit`: bloquea el commit si quedan `- [ ] **AC-` en `docs/features/`.

## Instalación (usuario)

```bash
claude plugin marketplace add /ruta/a/ac-suite-plugin   # o  tu-usuario/ac-suite-plugin
claude plugin install ac-suite@ac-suite-marketplace --scope user
```

## Activación automática

Añade a `~/.claude/CLAUDE.md`:

```markdown
Siempre que implementes o modifiques una funcionalidad, invoca el skill `ac-suite:spec-builder` para mantener actualizado `docs/features/<feature>.md`.
```

## Desactivar el bloqueo

Si quieres solo un aviso, cambia `exit 2` por `exit 0` en `scripts/check-ac-status.sh`.
