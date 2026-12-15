---
name: spec-builder
description: Crea y actualiza incrementalmente los criterios de aceptación (un archivo por feature en docs/features/<feature>.md) cuando el usuario pide implementar una funcionalidad nueva, modificar una regla de negocio, añadir validaciones o cambiar el comportamiento de una feature existente.
---

Mantén actualizada la especificación viva de la feature en curso:

1. **Identificación**: nombre de la feature en `kebab-case`; trabaja solo sobre `docs/features/<feature>.md` (crea `docs/features/` si falta).
2. **Lectura previa**: si el archivo existe, léelo completo antes de editar para conservar criterios e IDs.
3. **Plantilla**: sigue `references/ac-template.md` (relativo a este skill), incluido el bloque **Alcance** (ruta, mercados/variantes, dispositivos).
4. **Fuente de verdad**: si la feature viene de un ticket (Jira, Linear, GitHub) y hay criterios allí, cópialos **al pie de la letra**, sin reformular ni suavizar. Si los deduces tú de la petición del usuario, márcalos con `derived` y cita la frase de origen.
5. **Metadatos por AC**: `layer` (`ac` / `regression` / `manual`) y `critical` solo para lo que no puede romperse (cálculos, precios, reglas por mercado).
6. **Criterios observables y autocontenidos**: cada *Entonces* nombra un valor, texto, parámetro de request o estado, con los números y textos incluidos. Nada de "rápido", "según el diseño" o "como en las notas técnicas" sin copiar el dato. Si falta información, escribe el AC igualmente con `needs-clarification` y di qué falta.
7. **Trazabilidad**:
   - IDs secuenciales e inmutables (`AC-01`, `AC-02`...). Nunca reutilices ni renumeres.
   - Si una regla cambia, actualiza el AC (no lo dupliques), añade una nota de revisión y devuélvelo a `[ ]` si estaba `[x]`.
   - Casos límite o errores descubiertos van a *Edge Cases y Validaciones*.
   - Actualiza `Última actualización`.
8. **Los AC sin marcar son normales**: no los marques `[x]` tú. Solo `spec-validator` marca, y solo con evidencia.
9. **Respuesta**: UNA línea con archivo e IDs afectados.
