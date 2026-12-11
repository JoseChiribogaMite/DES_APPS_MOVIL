# adapters/README.md — Estrategia de Adaptadores por Plataforma

> **Propósito:** Permitir que distintos agentes de IA arranquen el trabajo en GeoExplore **sin duplicar** el conocimiento principal. El conocimiento vive una sola vez en [`AGENTS.md`](../AGENTS.md), [`docs/project/`](../docs/project/), [`docs/continuity/`](../docs/continuity/) y [`skills/`](../skills/); los adaptadores son punteros ligeros específicos de cada plataforma.

## Principio de diseño

1. **Una sola fuente de verdad:** `AGENTS.md` + `docs/project/*.md` + `skills/*/SKILL.md` en Markdown puro.
2. **Adaptadores delgados:** cada plataforma recibe un archivo corto que solo dice *qué leer y qué reglas cumplir*, sin repetir requisitos ni procedimientos.
3. **Portabilidad total:** cualquier agente que pueda leer Markdown puede operar el proyecto; el adaptador solo facilita el arranque nativo.

## Matriz de adaptadores

| Plataforma | Archivo | Mecanismo de activación |
|---|---|---|
| Agentes compatibles con `AGENTS.md` (Codex, OpenAI, herramientas estándar) | [`../AGENTS.md`](../AGENTS.md) | Lectura automática del directorio de trabajo |
| Claude Code / Claude | [`../CLAUDE.md`](../CLAUDE.md) | Auto-cargado por Claude Code al abrir el repo |
| GitHub Copilot | [`../.github/copilot-instructions.md`](../.github/copilot-instructions.md) | Copilot lo lee como instrucciones del repositorio |
| Cursor | [`../.cursor/rules/geoexplore.mdc`](../.cursor/rules/geoexplore.mdc) | Regla `.mdc` auto-aplicada por Cursor |
| ChatGPT / Gemini Web / agentes sin acceso a archivos | este `README.md` (copiar el bloque inferior) | Pegar el "bloque de arranque" en el prompt |

## Bloque de arranque universal (para agentes sin acceso a archivos)

```
Trabaja en el proyecto GeoExplore (app Flutter exploradora de países).
Repos de conocimiento: DES_APLIC_MOVIL (docs/project/, skills/, docs/continuity/).
Repos de código entregable: /home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore.

Antes de modificar código, lee en orden: AGENTS.md, docs/project/PROJECT_RULES.md,
docs/project/PROJECT_CONTEXT.md, docs/continuity/SESSION_LOG.md,
docs/project/TASKS.md, docs/project/REQUIREMENTS.md, docs/project/ARCHITECTURE.md.

Reglas innegociables:
- R1–R8 y rúbrica de 30 pts (Actividad_int_1/Actividad_Integradoradocx.docx) son autoridad máxima.
- Stack fijo: Flutter+Dart, http, provider, shared_preferences.
- Null safety estricto (sin ! sobre JSON externo); pantallas < 250 líneas; flutter analyze = 0 issues.
- Nunca declarar una tarea completada sin evidencia verificada.
- No publicar (push/Release/Issue/PR) sin autorización.
- Al cerrar, actualizar docs/continuity/SESSION_LOG.md con la plantilla HANDOFF_TEMPLATE.md.
```

## Mantenimiento

- Al añadir una plataforma nueva, crear aquí su archivo puntero y añadir la fila correspondiente a la matriz.
- No mover conocimiento desde `docs/project/` o `skills/` hacia los adaptadores: los adaptadores solo referencian.
