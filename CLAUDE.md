# CLAUDE.md — Adaptador para Claude Code

> **GeoExplore** — punto de entrada para **Claude Code**. La fuente única de verdad es [`AGENTS.md`](AGENTS.md) y la memoria técnica en [`docs/project/`](docs/project/). Este archivo no duplica el conocimiento principal; solo indica dónde está.

## Lectura obligatoria antes de tocar código

1. [`AGENTS.md`](AGENTS.md)
2. [`docs/project/PROJECT_RULES.md`](docs/project/PROJECT_RULES.md)
3. [`docs/project/PROJECT_CONTEXT.md`](docs/project/PROJECT_CONTEXT.md)
4. [`docs/continuity/SESSION_LOG.md`](docs/continuity/SESSION_LOG.md)
5. [`docs/project/TASKS.md`](docs/project/TASKS.md)
6. [`docs/project/REQUIREMENTS.md`](docs/project/REQUIREMENTS.md) y [`docs/project/ARCHITECTURE.md`](docs/project/ARCHITECTURE.md)
7. [`skills/README.md`](skills/README.md) → elegir el Skill de la tarea

## Reglas no negociables

- **R1–R8** y la rúbrica de 30 pts (`Actividad_int_1/Actividad_Integradoradocx.docx`) son autoridad máxima. No inventar ni relajar requisitos.
- **Separación de repos:** el conocimiento vive en `DES_APLIC_MOVIL`; el código entregable vive en `geo_explore`.
- **Nunca declarar completado sin evidencia** verificada tras la última edición.
- **Al cerrar sesión**, actualizar [`docs/continuity/SESSION_LOG.md`](docs/continuity/SESSION_LOG.md) con la plantilla [`HANDOFF_TEMPLATE.md`](docs/continuity/HANDOFF_TEMPLATE.md).
- **Prohibido** generar con IA comentarios de revisión de PR de compañeros, y prohibido publicar (push/Release/Issue/PR) sin autorización.

## Ubicación de la aplicación

```text
/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore
```

## Ubicación del SDK Flutter

```text
/home/cideif/development/flutter          # SDK Flutter 3.50.2 (stable)
/home/cideif/development/flutter/bin/flutter
/home/cideif/development/android          # SDK Android
```

## Arranque rápido

```bash
export PATH="$PATH:/home/cideif/development/flutter/bin"
cd /home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE\ 6\ 2026/geo_explore
flutter analyze && flutter test
```
