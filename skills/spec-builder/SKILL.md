---
name: spec-builder
description: Crea y actualiza incrementalmente los criterios de aceptación (un archivo por feature en docs/features/<feature>.md) cuando el usuario pide implementar una nueva funcionalidad, modificar una regla de negocio, añadir validaciones o cambiar el comportamiento de una feature existente.
---

Mantén actualizada la especificación viva de la feature en curso:

1. **Identificación**: determina el nombre de la feature en `kebab-case` y trabaja solo sobre `docs/features/<feature>.md` (crea `docs/features/` si no existe).
2. **Lectura previa**: si el archivo existe, léelo completo antes de editar para conservar criterios e IDs.
3. **Plantilla**: sigue estrictamente `references/ac-template.md` (relativo a este skill).
4. **Trazabilidad**:
   - IDs secuenciales e inmutables (`AC-01`, `AC-02`, ...). Nunca reutilices ni renumeres.
   - Si una regla cambia, actualiza el AC afectado (no lo dupliques) y añade una nota breve de revisión; si el AC estaba `[x]`, devuélvelo a `[ ]`.
   - Casos límite o errores descubiertos van en *Edge Cases y Validaciones*.
   - Actualiza `Última actualización` con la fecha actual.
5. **Criterios verificables**: evita ambigüedades ("rápido", "fácil de usar"); usa nombres de entidades, endpoints y componentes reales del repo.
6. **Respuesta**: confirma en UNA sola línea el archivo y los IDs afectados.
