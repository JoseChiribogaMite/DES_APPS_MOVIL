# Instrucciones para GitHub Copilot — GeoExplore

> Adaptador portable para **GitHub Copilot**. La fuente única de verdad es [`AGENTS.md`](../AGENTS.md) y la memoria técnica en [`docs/project/`](../docs/project/). No dupliques el conocimiento; apunta a él.

## Antes de generar o modificar código

Lee en este orden:
1. `AGENTS.md`
2. `docs/project/PROJECT_RULES.md`
3. `docs/project/PROJECT_CONTEXT.md`
4. `docs/continuity/SESSION_LOG.md`
5. `docs/project/TASKS.md`
6. `docs/project/REQUIREMENTS.md` y `docs/project/ARCHITECTURE.md`
7. `skills/README.md` (elegir el Skill aplicable)

## Reglas obligatorias

- Los requisitos **R1–R8** y la rúbrica de 30 pts del documento `Actividad_int_1/Actividad_Integradoradocx.docx` son autoridad máxima. No inventes requisitos ni cambies el alcance académico.
- **Stack fijo:** Flutter + Dart, `http`, `provider`, `shared_preferences`. No sustituyas tecnologías sin autorización (ver `docs/project/DECISIONS.md`).
- **Null Safety estricto:** prohibido `!` o casts inseguros sobre JSON externo; usar `??`, `?.`, `tryParse`.
- **Pantallas `< 250` líneas** (R8) y `flutter analyze` con 0 issues.
- **Separación de repos:** este repo (`DES_APLIC_MOVIL`) guarda conocimiento y Skills; el código Flutter vive en `../geo_explore`.
- **No** publiques cambios (push, Releases, Issues, PR) sin autorización del usuario.

## Ubicación de la app

```text
/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore
```
