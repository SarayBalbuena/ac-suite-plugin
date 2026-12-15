# ac-suite

Plugin de Claude Code para construir y validar Acceptance Criteria por feature.

- **`spec-builder`** (automático): crea/actualiza `docs/features/<feature>.md`: Gherkin, IDs `AC-XX`, `layer` (`ac`/`regression`/`manual`), `critical`, alcance (ruta, variantes, dispositivos). Si hay ticket, copia los criterios al pie de la letra.
- **`spec-validator`** (`/ac-suite:spec-validator [feature] [url]`): valida con evidencia y veredicto por AC (✅ ❌ 👀 ⚠️), con reglas de independencia. Marca `[x]` solo lo verificado.
- Los AC sin marcar son normales: no hay hook que bloquee commits.
- Si el repo tiene `.claude/validation/VALIDATION.md`, el validador lo lee primero y prevalece sobre las reglas por defecto (`skills/spec-validator/references/validation-rules.md`).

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

Valida en una **sesión nueva** (no en la que escribió el código).
