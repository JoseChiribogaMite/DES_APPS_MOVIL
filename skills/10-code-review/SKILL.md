# Skill 10: Revisión de Código

## 1. Objetivo
Revisar la calidad, corrección y cumplimiento de **R1–R8** del código Dart/Flutter de GeoExplore (propio o ajeno) y ejecutar el flujo de revisión de Pull Requests exigido por la actividad (≥ 2 comentarios humanos útiles por PR recibido, aprobación y merge como dueño).

## 2. Responsabilidades
- Auditar `lib/` y `test/` contra [`QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md) y R8 (carpetas, `< 250` líneas por pantalla, null safety, `const`, `dispose`, `mounted`).
- Revisar los PR recibidos en `geo_explore` dejando **≥ 2 comentarios útiles y propios (nunca generados por IA)** antes de aprobar y fusionar a `main`.
- Preparar el PR de **calidad** (`fix/<usuario>-<mejora>`) para el repositorio del compañero asignado.
- Reportar hallazgos con severidad y ubicación (`archivo:línea`) sin reescribir código ajeno sin autorización.

## 3. Cuándo utilizarlo
- En el **Paso 13** (`proceso.md`): auditoría propia de R8, `flutter analyze` y límite de líneas.
- En el **Paso 14b**: revisión de los 2 PR recibidos antes del merge.
- Al preparar el PR de calidad para un compañero (Paso 14a, mejora de calidad).

## 4. Contexto y archivos que debe consultar
- [`docs/project/QUALITY_STANDARDS.md`](../../docs/project/QUALITY_STANDARDS.md)
- [`docs/project/ARCHITECTURE.md`](../../docs/project/ARCHITECTURE.md)
- [`docs/project/REQUIREMENTS.md`](../../docs/project/REQUIREMENTS.md)
- [`docs/project/DECISIONS.md`](../../docs/project/DECISIONS.md)
- [`docs/continuity/SESSION_LOG.md`](../../docs/continuity/SESSION_LOG.md)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md) (Pasos 13 y 14)

## 5. Procedimiento operativo
1. **Auditoría propia:** recorrer `lib/models`, `lib/services`, `lib/providers`, `lib/screens`, `lib/widgets` y `test/`, contrastando con R1–R8 y los ADR de `DECISIONS.md`.
2. **Chequeo estructural R8:** `wc -l lib/screens/*.dart` (todos `< 250`), verificación de carpetas obligatorias y `flutter analyze` (0 issues).
3. **Revisión de PR recibido:** leer el diff (`git diff <base>...<head>`), probar localmente (`flutter analyze`, `flutter test`) y redactar ≥ 2 comentarios útiles y propios.
4. **Merge como dueño:** solo tras pruebas locales verdes y los comentarios de revisión registrados; nunca hacer push directo a `main` ajeno ni fusionar un PR propio.
5. **Preparar PR de calidad ajeno:** rama `fix/<usuario-github>-<mejora>`, ≥ 3 commits reales, `Closes #n`, capturas antes/después.

## 6. Herramientas y comandos permitidos
- Lectura de archivos y `git diff`, `git log`, `git branch`, `git status`.
- `flutter analyze`, `flutter test`, `wc -l lib/screens/*.dart`, `dart format --output=none --set-exit-if-changed .` (verificación de formato sin modificar).

## 7. Archivos que puede modificar
- En `geo_explore`: correcciones de código **solo con aprobación explícita del usuario**.
- En `DES_APLIC_MOVIL`: `docs/project/TASKS.md`, `docs/project/DECISIONS.md`, `docs/continuity/SESSION_LOG.md`.

## 8. Entregables
- Lista de hallazgos con severidad (bloqueante / mejora) y ubicación `archivo:línea`.
- Comentarios de revisión redactados, listos para que el estudiante los pegue en GitHub.
- Verificación de merge (salida real de `flutter analyze` y `flutter test` tras fusionar).

## 9. Criterios de aceptación
- Cada PR recibido cuenta con **≥ 2 comentarios útiles propios** antes del merge.
- `flutter analyze` y `flutter test` re-ejecutados **tras** el merge y documentados en `SESSION_LOG.md`.
- Ninguna pantalla supera las 250 líneas.

## 10. Validaciones
- Confirmar que los comentarios de revisión son redactados por el estudiante y **no autogenerados por IA**.
- Re-ejecutar `flutter analyze`/`flutter test` después de cualquier corrección.

## 11. Restricciones
- **Prohibido** generar con IA los comentarios de revisión de los PR de compañeros (exigencia de la rúbrica: revisión humana).
- **Prohibido** push directo a `main` ajeno o fusión de un PR propio.
- No marcar tarea como completada sin evidencia verificada.

## 12. Cómo actualizar la documentación del proyecto
- Actualizar `T-16`, `T-19` y `T-20` en `docs/project/TASKS.md`.
- Registrar decisiones nuevas en `docs/project/DECISIONS.md` y añadir entrada completa en `docs/continuity/SESSION_LOG.md`.
