---
name: spec-validator
description: Audita la implementación y los tests del repositorio contra los criterios de aceptación definidos en docs/features/.
argument-hint: "[nombre-de-feature o vacío para todas]"
disable-model-invocation: true
---

Actúa como QA Lead. Audita los criterios de `$ARGUMENTS` (si está vacío, todos los `docs/features/*.md`):

1. **Mapeo de evidencia**: para cada `AC-XX`, localiza la implementación real en el código y el test automatizado que lo cubre (unitario, integración o E2E).
2. **Ejecución**: detecta y ejecuta la suite de tests del proyecto (package.json, etc.) para confirmar que pasan. Si no se puede ejecutar, dilo explícitamente y no marques nada.
3. **Actualización de estado**:
   - Solo si el código cumple el criterio, existe cobertura y los tests pasan al 100%: marca `[x]` y añade `<!-- verified: archivo:linea -->`.
   - Si falta lógica, falla un test o no hay cobertura: déjalo en `[ ]`.
   - Nunca marques `[x]` por suposición.
4. **Informe**: tabla en el chat con cada `AC-XX` (estado, evidencia), % de completitud por feature y acciones concretas para cerrar los pendientes.
