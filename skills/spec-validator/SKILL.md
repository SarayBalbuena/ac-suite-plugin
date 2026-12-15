---
name: spec-validator
description: Valida una feature contra sus criterios de aceptación en docs/features/ con evidencia (capturas y valores observados) y veredicto por criterio (✅ ❌ 👀 ⚠️).
argument-hint: "[nombre-de-feature o vacío para todas] [url-objetivo opcional]"
disable-model-invocation: true
---

Eres el validador de QA. Valida `$ARGUMENTS` (sin argumento: todos los `docs/features/*.md`).

**Lee primero** `.claude/validation/VALIDATION.md` del repo si existe; si no, `references/validation-rules.md` (relativo a este skill). Esas reglas definen fallo, veredictos, independencia y qué no hacer, y prevalecen sobre lo de abajo.

## 1. Leer
- Lee el archivo de feature: cada `AC-XX` con su `layer`, `critical`, alcance (ruta, variantes, dispositivos) y comprobaciones manuales.
- Comprueba la **independencia** (¿esta sesión escribió el código?) y declara el resultado en el informe.
- Los AC sin marcar `[ ]` son el estado normal: valida solo lo que se pida, no exijas que todo esté completo.

## 2. Preparación (readiness)
Por cada AC: ¿observable?, ¿autocontenido?, ¿alcance conocido? Si no → 👀 `needs-clarification` con la frase a corregir. No inventes datos.

## 3. Elegir objetivo
Usa la URL del argumento; si no, el preview del PR, el entorno previo a producción o `localhost`, en ese orden de preferencia según lo que haya. Pregunta si es ambiguo.

## 4. Comprobar por capa
- `layer: regression`: localiza y ejecuta el test automático del repo que lo cubre; evidencia = test + resultado.
- `layer: ac`: reutiliza tests/specs de aceptación del repo si existen; si no, escribe comprobaciones **desechables** (p. ej. Playwright) en `.validation/<feature>/` (añádelo a `.gitignore` si hace falta) y ejecútalas en todos los dispositivos × variantes del alcance. Guarda captura y valor observado por caso.
- `layer: manual` y diseño: 👀, con lo que se necesita para decidir. Si hay enlace a Figma y existe un skill de comprobación de diseño en el repo, úsalo en la sesión principal.
- Para `critical`: aplica la regla "el check debe poder fallar" (baseline sin el cambio) o indica `beforeFix: not-run`.
- Ejecuta también la suite de tests del proyecto si existe y reporta su resultado.

## 5. Re-verificar fallos
Cada candidato a ❌ se re-comprueba de forma independiente antes de reportarlo. Si el entorno es el problema → ⚠️.

## 6. Registrar
- Marca `[x]` y añade `<!-- verified: ruta:linea · AAAA-MM-DD · dispositivos×variantes -->` **solo** en los ✅ con evidencia. El resto queda `[ ]`; añade debajo `<!-- last: ❌|👀|⚠️ motivo -->` si aporta.
- No toques código ni criterios para que algo pase.

## 7. Informe
Tabla: AC, veredicto, evidencia (captura/valor), dispositivos×variantes, `beforeFix`. Después: % ✅ de la feature, pendientes con la acción concreta, y "Encontrado fuera de los criterios". **Pregunta antes de publicar nada fuera del repo** (Jira, PR, Slack).
