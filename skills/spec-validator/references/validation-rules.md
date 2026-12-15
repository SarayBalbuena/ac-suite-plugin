# Reglas de validación (por defecto)

Si el repo tiene su propio `.claude/validation/VALIDATION.md` (u otro documento de reglas), **léelo primero y prevalece** sobre este.

## Qué es un fallo
Un criterio **falla** cuando la app, en una variante/mercado y ancho que cubre la feature, hace visiblemente algo distinto a lo que dice el criterio **y puedes demostrarlo**: captura + valor observado (`muestra "3.5"`, `la request llevó city=0`).
Fallos típicos: número o formato incorrecto, request con parámetros erróneos, diferencia por mercado/variante, layout roto en un ancho, estado perdido tras resize o re-render, y (en un bug) un arreglo que no arregla: el check debe fallar sin el fix.

## Veredictos
| Veredicto | Cuándo |
|---|---|
| ✅ pasa | Ejercitaste el criterio tal cual en cada dispositivo × variante del alcance y la evidencia lo confirma. |
| ❌ falla | Un fallo según lo anterior, **re-verificado de forma independiente** (nuevo intento, o agente/sesión distinta). |
| 👀 requiere persona | Diseño/gusto, gestos táctiles reales, algo fuera de la app (backend, CMS), criterio `needs-clarification`, o no pudiste reunir evidencia. |
| ⚠️ no comprobado | El entorno rompió la ejecución (API caída, rate limit, página en blanco, CORS por el arranque del navegador). Nunca se convierte en ❌. |

**Sin evidencia no hay veredicto**: un ✅ o ❌ sin captura y valor observado pasa a 👀.

## Preparado o no (readiness)
Un criterio está preparado si una persona podría comprobarlo sin preguntar a nadie: resultado observable y con todos los números/textos/tablas que referencia. Si no, es 👀 `needs-clarification`: indica qué frase corregir. **Nunca inventes el dato que falta.**

## Independencia: el autor no se califica a sí mismo
- **Sesión nueva.** Si esta sesión escribió o editó el código de la feature, no valides aquí: dilo al principio del informe ("validado por la sesión implementadora, no independiente") y no des ✅ en criterios `critical` (pasan a 👀).
- **Los criterios vienen de la spec/ticket, no del diff.** El diff solo dice *dónde* mirar (ruta, flag), nunca *qué debe pasar*.
- **Un check debe poder fallar.** Ejecútalo contra una versión sin el cambio (producción previa o un worktree en el merge-base): debe fallar allí y pasar en el objetivo. Si pasa en ambos, no detecta el cambio → 👀. Si no puedes, indica `beforeFix: not-run`.
- **Todo candidato a ❌ se re-verifica** antes de reportarlo.

## No hacer
- No reportes copy/estilo/opiniones de diseño como ❌; lístalo aparte como "Encontrado fuera de los criterios", breve y con evidencia.
- No cambies código, configuración ni los criterios para que algo pase.
- No repitas hallazgos ya reportados.
- No muevas tickets, cambies etiquetas ni asignes personas. Publicar comentarios solo si el usuario lo aprueba.
- No te quedes en "funciona en mi ancho": un criterio vale si vale en **todos** los dispositivos × variantes del alcance.
