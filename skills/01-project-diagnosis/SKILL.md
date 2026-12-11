# Skill 01: Análisis y Diagnóstico del Proyecto

## 1. Objetivo
Inspeccionar el estado real de ambos repositorios (`DES_APLIC_MOVIL` y `geo_explore`), verificar el toolchain de Flutter/Dart/Git y establecer una línea base fáctica antes de planificar o escribir código.

## 2. Responsabilidades
- Auditar archivos existentes, commits, ramas, estado `git status` y dependencias en ambos repositorios.
- Detectar discrepancias entre la documentación académica (`Actividad_Integradoradocx.docx`), el plan operativo (`proceso.md`) y el estado real del código.
- Clasificar los hallazgos en: confirmados en docs, verificados en código, decisiones existentes, propuestas nuevas y pendientes de confirmar.

## 3. Cuándo utilizarlo
- Al iniciar el trabajo en una sesión sin contexto previo.
- Antes de ejecutar el Paso 1 en `geo_explore` (para verificar el estado real del repo destino).
- Tras recibir cambios externos (ej. después de fusionar PR de compañeros) o detectar inconsistencias documentales.

## 4. Contexto y archivos que debe consultar
- [`AGENTS.md`](../../AGENTS.md)
- [`docs/project/PROJECT_CONTEXT.md`](../../docs/project/PROJECT_CONTEXT.md)
- [`docs/continuity/SESSION_LOG.md`](../continuity/SESSION_LOG.md) (`../../docs/continuity/SESSION_LOG.md`)
- [`Actividad_int_1/proceso.md`](../../Actividad_int_1/proceso.md)
- [`Actividad_int_1/Actividad_Integradoradocx.docx`](../../Actividad_int_1/Actividad_Integradoradocx.docx)
- Directorio destino `/home/cideif/Documentos/Proyect-Local/Uni_ejercicios/BIMESTRE 6 2026/geo_explore` (si es accesible en el entorno).

## 5. Procedimiento operativo
1. Verificar en `DES_APLIC_MOVIL`: `git status -s`, `git log -n 5 --oneline`, archivos modificados sin commit.
2. Verificar acceso a `geo_explore`: comprobar si existe, si tiene `.git`, commits actuales, `pubspec.yaml`, carpetas `lib/*`, `android/`, `test/`.
3. Verificar herramientas del sistema: `flutter --version`, `dart --version`, `git --version` (y `flutter doctor` si procede).
4. Contrastar el estado real encontrado contra `PROJECT_CONTEXT.md` y `TASKS.md`.
5. Identificar brechas, discrepancias (ej. `README_Postman_GeoExplore.md` vs `proceso.md`) y bloqueos de entorno o información faltante del equipo.
6. Emitir un diagnóstico estructurado sin modificar código de la app.

## 6. Herramientas y comandos permitidos
- Lectura de archivos y listados (`ls`, `find`, `wc -l`, `cat`).
- Solo lectura Git (`git status`, `git log`, `git branch`, `git remote -v`, `git diff`).
- Diagnóstico de SDK (`flutter --version`, `dart --version`, `flutter doctor`).

## 7. Archivos que puede modificar
- Ningún archivo de código fuente ni documentos académicos de referencia.
- Solo documentación viva en `DES_APLIC_MOVIL`: `docs/project/PROJECT_CONTEXT.md`, `docs/project/TASKS.md`, `docs/continuity/SESSION_LOG.md`.

## 8. Entregables
- Reporte diagnóstico con estado real de `DES_APLIC_MOVIL`, `geo_explore` y toolchain.
- Clasificación epistémica de hechos, decisiones y pendientes.
- Actualización del estado actual en `PROJECT_CONTEXT.md` y `SESSION_LOG.md`.

## 9. Criterios de aceptación
- Todo archivo o comando citado fue observado directamente en la sesión.
- Si `geo_explore` o `flutter` no están accesibles, queda reportado explícitamente como no verificado.
- Queda identificada sin ambigüedad la fase actual y el siguiente paso.

## 10. Validaciones
- Confirmar que no se alteró `Actividad_int_1/`, `UNIDAD_1/` ni `UNIDAD_2/`.
- Confirmar coherencia entre el diagnóstico y `TASKS.md`.

## 11. Restricciones
- Prohibido inferir o inventar salidas de comandos no ejecutados.
- Prohibido ejecutar `flutter create` o instalar paquetes durante un diagnóstico puro sin autorización.

## 12. Cómo actualizar la documentación del proyecto
- Registrar hallazgos verificados y brechas en `docs/project/PROJECT_CONTEXT.md`.
- Actualizar tareas bloqueadas o desbloqueadas en `docs/project/TASKS.md`.
- Añadir entrada completa en `docs/continuity/SESSION_LOG.md`.
