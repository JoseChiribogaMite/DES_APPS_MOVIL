# AGENTS.md — Punto de Entrada Universal para Agentes de IA (GeoExplore)

> **Propósito:** Este archivo permite que cualquier agente de inteligencia artificial (Codex, Claude, Gemini/Antigravity, ChatGPT, GitHub Copilot, Cursor u otro) comprenda en menos de dos minutos qué es **GeoExplore**, cómo está organizado este repositorio de conocimiento y cómo trabajar de forma segura, verificable y continua sin depender de conversaciones previas.

---

## 1. Topología de Dos Repositorios (Crítico)

Este proyecto separa explícitamente la **base de conocimiento académico/técnico** del **código fuente entregable**:

| Repositorio | Ruta local | Rol | Qué debe contener |
|---|---|---|---|
| **Base de conocimiento y curso** (este repo) | `/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/DES_APLIC_MOVIL` | Memoria técnica, documentos académicos, Skills portables y continuidad entre sesiones | `Actividad_int_1/`, `UNIDAD_1/`, `UNIDAD_2/`, `AGENTS.md`, `docs/`, `skills/`, `adapters/` |
| **Aplicación Flutter entregable** | `/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore` | Proyecto Flutter público para calificación universitaria (`origin`: `https://github.com/JoseChiribogaMite/geo_explore.git`) | Únicamente el proyecto Flutter (`lib/`, `test/`, `android/`, `ios/`, `docs/screenshots/`, `pubspec.yaml`, `README.md`) |

> **Regla crítica:** Nunca subas `proceso.md`, `AGENTS.md`, `skills/` ni documentos internos de estudio al repositorio público `geo_explore`. Todo el conocimiento y los Skills viven aquí en `DES_APLIC_MOVIL`.

---

## 2. Orden Obligatorio de Lectura Antes de Tocar Código

Todo agente nuevo debe leer los siguientes archivos **antes** de planificar o modificar cualquier archivo en `DES_APLIC_MOVIL` o `geo_explore`:

1. [`docs/project/PROJECT_RULES.md`](docs/project/PROJECT_RULES.md) — Reglas obligatorias, jerarquía de fuentes e integridad académica.
2. [`docs/project/PROJECT_CONTEXT.md`](docs/project/PROJECT_CONTEXT.md) — Contexto, alcance, estado epistémico y fase actual.
3. [`docs/continuity/SESSION_LOG.md`](docs/continuity/SESSION_LOG.md) — Última sesión registrada, bloqueos y siguiente paso recomendado.
4. [`docs/project/TASKS.md`](docs/project/TASKS.md) — Estado actual de tareas completadas, pendientes y bloqueadas.
5. [`docs/project/REQUIREMENTS.md`](docs/project/REQUIREMENTS.md) y [`docs/project/ARCHITECTURE.md`](docs/project/ARCHITECTURE.md) — Requisitos R1–R8 y diseño técnico de `geo_explore`.
6. El **Skill específico** en [`skills/README.md`](skills/README.md) correspondiente a la tarea solicitada.

Si vas a modificar o validar entregables finales, consulta además:
- [`docs/project/ROADMAP.md`](docs/project/ROADMAP.md)
- [`docs/project/DECISIONS.md`](docs/project/DECISIONS.md)
- [`docs/project/QUALITY_STANDARDS.md`](docs/project/QUALITY_STANDARDS.md)
- [`docs/project/TESTING_STRATEGY.md`](docs/project/TESTING_STRATEGY.md)
- [`docs/project/ACADEMIC_DELIVERABLES.md`](docs/project/ACADEMIC_DELIVERABLES.md)

---

## 3. Autoridad y Jerarquía de Fuentes

En caso de contradicción entre documentos, prevalece estrictamente este orden:

1. **Documento oficial de la actividad:** [`Actividad_int_1/Actividad_Integradoradocx.docx`](Actividad_int_1/Actividad_Integradoradocx.docx) (requisitos R1–R8, rúbrica de 30 puntos, reglas de colaboración, Anexos A y B, declaración de IA).
2. **Guías derivadas del curso:** [`Actividad_int_1/readme_explicacion.md`](Actividad_int_1/readme_explicacion.md), [`Actividad_int_1/readme_app_actint1.md`](Actividad_int_1/readme_app_actint1.md) y material de [`UNIDAD_1/`](UNIDAD_1/) y [`UNIDAD_2/`](UNIDAD_2/).
3. **Plan operativo técnico:** [`Actividad_int_1/proceso.md`](Actividad_int_1/proceso.md) (incluye hallazgo sobre `apicountries.com`, plan de 16 commits y plantillas).
4. **Memoria técnica permanente:** `docs/project/*.md` (sintetiza y mantiene trazabilidad sin reemplazar las fuentes originales).

---

## 4. Flujo Operativo Estándar para Cualquier Agente

1. **Leer** los documentos del apartado 2 y verificar el estado real del directorio `geo_explore` si está accesible en el entorno.
2. **Distinguir hechos de supuestos:** Nunca reportar como verificado lo que solo figura en documentos previos o no se ejecutó en la sesión actual.
3. **Seleccionar el Skill** adecuado en [`skills/`](skills/README.md) y seguir su procedimiento operativo y criterios de aceptación.
4. **Ejecutar cambios acotados** respetando R1–R8, el límite de `< 250` líneas por pantalla, `flutter analyze` limpio y Conventional Commits cuando el usuario autorice commits.
5. **Validar con evidencia real** (`flutter analyze`, `flutter test`, `wc -l`, `curl`, pruebas manuales documentadas).
6. **Actualizar la continuidad** al cerrar la sesión en [`docs/continuity/SESSION_LOG.md`](docs/continuity/SESSION_LOG.md) usando [`docs/continuity/HANDOFF_TEMPLATE.md`](docs/continuity/HANDOFF_TEMPLATE.md), y actualizar [`docs/project/TASKS.md`](docs/project/TASKS.md) o [`docs/project/DECISIONS.md`](docs/project/DECISIONS.md) si hubo cambios reales.

---

## 5. Adaptadores por Plataforma (Sin Duplicación)

- **Agentes compatibles con `AGENTS.md` (Codex, OpenAI, herramientas estándar):** leen este archivo directamente.
- **Claude Code / Claude:** [`CLAUDE.md`](CLAUDE.md)
- **GitHub Copilot:** [`.github/copilot-instructions.md`](.github/copilot-instructions.md)
- **Cursor:** [`.cursor/rules/geoexplore.mdc`](.cursor/rules/geoexplore.mdc)
- **ChatGPT / Gemini Web / Otros agentes sin acceso directo a archivos:** [`adapters/README.md`](adapters/README.md)
